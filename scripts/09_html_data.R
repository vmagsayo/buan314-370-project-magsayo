# 09_html_data.R
# Builds the aggregated summary tables for the interactive report and writes them,
# as JSON, into docs/index.html between the marked lines (figures 1-9, model tables and
# the explorer; figure 1 uses the monthly counts in fig2_monthly_share). Also copies the project
# colors (docs/project_colors.css) into the page between their own markers.
# It also writes the source line under the explorer (between its own markers).
# Everything else in docs/index.html is written by hand.
#
# Data rule (documentation/html_plan.md): aggregated tables only, no row-level data
# (no application IDs, dates or single-row values); any cell built from fewer than
# 30 rows is not written at all; cost and $/W medians are left out when fewer than
# 30 customer-owned rows with a cost are behind them.
# Output is deterministic (no timestamps), so rerunning gives an identical file.
# Run from the project folder:  Rscript scripts/09_html_data.R

suppressMessages({ library(readr); library(dplyr); library(jsonlite) })
html_file <- file.path("docs", "index.html")
min_n <- 30

d <- read_csv(file.path("data", "processed", "sdge_residential_nem_pv_clean.csv"), show_col_types = FALSE,
              progress = FALSE, col_types = cols(application_id = col_character(), third_party_owned = col_character(),
              service_zip = col_character(), app_received_date = col_date(), .default = col_double()))
cutoff <- as.Date("2023-04-14")

# ---- fig2_monthly_share: monthly third-party share, April 2023 split at the cutoff ------------
fig2 <- d %>% mutate(month = sprintf("%d-%02d", received_year, received_month)) %>%
  group_by(month, period = after_cutoff) %>%
  summarise(rows = n(), third_party_rows = sum(tpo), .groups = "drop") %>%
  mutate(share_pct = round(100 * third_party_rows / rows, 2)) %>% arrange(month, period)
stopifnot(nrow(fig2) == 60, all(fig2$rows >= min_n))

# ---- fig3_cpw_band: median $/W by 2 kW band (check 6a, bands with 30+ rows in both periods) ----
c6a <- read_csv(file.path("output", "tables", "check_6a_cost_per_watt_by_size_band_period.csv"), show_col_types = FALSE)
fig3 <- c6a %>% filter(is.na(`Fewer than 30 rows (either period)`)) %>%
  transmute(band = `System size in kilowatts AC - band`, before_rows = `Before: rows (n)`, before_median = `Before: median cost per watt AC`,
            after_rows = `After: rows (n)`, after_median = `After: median cost per watt AC`, gap = `Gap (after minus before)`)
stopifnot(nrow(fig3) == 12, all(fig3$before_rows >= min_n), all(fig3$after_rows >= min_n))

# ---- fig5_zip_change: third-party share by ZIP and period (table 12, unflagged ZIPs) ------------
t12 <- read_csv(file.path("output", "tables", "table_12_by_zip_and_period.csv"), show_col_types = FALSE,
                col_types = cols(.default = col_character()))
fig5 <- t12 %>% filter(is.na(.data[[names(t12)[14]]])) %>%
  transmute(zip = .data[[names(t12)[1]]], before_rows = as.integer(.data[[names(t12)[2]]]), before_share = as.numeric(.data[[names(t12)[4]]]),
            after_rows = as.integer(.data[[names(t12)[5]]]), after_share = as.numeric(.data[[names(t12)[7]]]),
            change_pp = as.numeric(.data[[names(t12)[8]]]))
stopifnot(nrow(fig5) == 89, all(fig5$before_rows >= min_n), all(fig5$after_rows >= min_n))

# ---- explorer_cells -----------------------------------------------------------------------------
# One row per ZIP (115 + All) x size band (13 + All) x ownership (2 + All) x whole-year range (21)
# x period (2), kept only when the cell has at least 30 rows.
# Codes used in the file: zip "All" or the ZIP; band -1 = All, 0-12 = bands "0 to under 2" ...
# "22 to under 24", "24 and over"; owner -1 = All, 0 = customer-owned, 1 = third-party owned;
# period 0 = on or before 2023-04-14, 1 = after.
d <- d %>% mutate(band = as.integer(pmin(floor(system_size_ac_kw / 2), 12)),
                  has_cost = tpo == 0 & !is.na(total_system_cost))
years <- sort(unique(d$received_year))
ranges <- subset(expand.grid(y0 = years, y1 = years), y0 <= y1)
stopifnot(nrow(ranges) == 21)
med_if <- function(x, ok) if (sum(ok) >= min_n) median(x[ok]) else NA_real_
cells <- list()
for (i in seq_len(nrow(ranges))) {
  dy <- d %>% filter(received_year >= ranges$y0[i], received_year <= ranges$y1[i])
  for (all_zip in c(TRUE, FALSE)) for (all_band in c(TRUE, FALSE)) for (all_own in c(TRUE, FALSE)) {
    g <- dy %>% mutate(zip = if (all_zip) "All" else service_zip, b = if (all_band) -1L else band,
                       own = if (all_own) -1L else as.integer(tpo)) %>%
      group_by(zip, b, own, period = as.integer(after_cutoff)) %>%
      filter(n() >= min_n) %>%
      summarise(rows = n(), third_party_rows = as.integer(sum(tpo)), cost_rows = as.integer(sum(has_cost)),
                median_cost = med_if(total_system_cost, has_cost), median_cpw = med_if(cost_per_watt_ac, has_cost),
                median_size = median(system_size_ac_kw), .groups = "drop")
    cells[[length(cells) + 1]] <- g %>% mutate(y0 = as.integer(ranges$y0[i]), y1 = as.integer(ranges$y1[i]))
  }
}
explorer <- bind_rows(cells) %>%
  transmute(zip, band = b, owner = own, y0, y1, period, rows, third_party_rows,
            share_pct = round(100 * third_party_rows / rows, 2), cost_rows,
            median_cost = round(median_cost, 1), median_cpw = round(median_cpw, 2), median_size = round(median_size, 2)) %>%
  arrange(zip != "All", zip, band, owner, y0, y1, period)
stopifnot(all(explorer$rows >= min_n), all(is.na(explorer$median_cost[explorer$cost_rows < min_n])),
          all(is.na(explorer$median_cpw[explorer$cost_rows < min_n])))

# ---- fig4_size_box: system size box statistics by ownership and period (Figure 4) ---------------
# Whisker ends are the 1.5 x box-height limits (lower limit not below 0), not the furthest row
# inside them, so no single application's size is written; rows beyond the limits are counted.
fig4 <- d %>% group_by(owner = as.integer(tpo), period = as.integer(after_cutoff)) %>%
  summarise(rows = n(), p25 = quantile(system_size_ac_kw, .25), median = median(system_size_ac_kw),
            p75 = quantile(system_size_ac_kw, .75), .groups = "drop") %>%
  mutate(whisker_lo = pmax(0, p25 - 1.5 * (p75 - p25)), whisker_hi = p75 + 1.5 * (p75 - p25))
beyond <- d %>% inner_join(fig4 %>% select(owner, period, whisker_lo, whisker_hi), by = c(tpo = "owner", after_cutoff = "period")) %>%
  group_by(owner = as.integer(tpo), period = as.integer(after_cutoff)) %>%
  summarise(rows_beyond = sum(system_size_ac_kw < whisker_lo | system_size_ac_kw > whisker_hi),
            rows_above_20 = sum(system_size_ac_kw > 20), .groups = "drop")
fig4 <- fig4 %>% left_join(beyond, by = c("owner", "period")) %>% mutate(across(p25:whisker_hi, ~ round(.x, 3)))
stopifnot(nrow(fig4) == 4, all(fig4$rows >= min_n))

# ---- fig6_corr: correlation matrix with rows used (table 13's variables, Figure 6) -----------------
cb <- readLines(file.path("documentation", "codebook.md"), warn = FALSE); cb <- cb[grepl("^\\| [a-z_]+ \\|", cb)]
lab <- setNames(trimws(sapply(strsplit(cb, "\\|"), `[`, 3)), trimws(sapply(strsplit(cb, "\\|"), `[`, 2)))
num_vars <- c("total_system_cost", "cost_per_watt_ac", "system_size_ac_kw", "tpo", "after_cutoff")
mm <- as.matrix(d[, num_vars]); pair_n <- crossprod(!is.na(mm))
rr <- suppressWarnings(cor(mm, use = "pairwise.complete.obs"))
fig6 <- expand.grid(i = seq_along(num_vars), j = seq_along(num_vars)) %>%
  transmute(var_row = num_vars[i], var_col = num_vars[j], label_row = unname(lab[num_vars[i]]), label_col = unname(lab[num_vars[j]]),
            r = round(rr[cbind(i, j)], 3), rows_used = as.integer(pair_n[cbind(i, j)]))
stopifnot(nrow(fig6) == 25, !anyNA(fig6$label_row))

# ---- Model figures and model tables (from scripts/08_models.R outputs; bins already 30+ rows) -------
rt <- function(f) read_csv(file.path("output", "tables", f), show_col_types = FALSE, progress = FALSE)
fig7 <- rt("model_fig07_bins.csv"); fig8 <- rt("model_fig08_bins.csv")
fig9 <- rt("model_fig09_bins.csv") %>% transmute(owner = as.integer(owner == "Third-party owned"), bin, rows)
stopifnot(all(fig7$rows >= min_n), all(fig8$rows >= min_n), all(fig9$rows >= min_n))
mfit <- rt("model_fit_stats.csv")
coef_top <- function(f, model) rt(f) %>% filter(term %in% c("(Intercept)", "system_size_ac_kw", "after_cutoff")) %>%
  transmute(model = model, term, estimate, se, se_robust_hc1)
mcoef <- bind_rows(coef_top("model_1_total_system_cost_coefficients.csv", 1L), coef_top("model_2_tpo_lpm_coefficients.csv", 2L))
meq <- rt("model_equations.csv")
mscen <- rt("model_scenarios.csv") %>%   # the range flags keep yes/no and the row count; smallest and largest sizes are single rows
  mutate(across(ends_with("outside data range?"), ~ gsub(", sizes [^)]*", "", .x)))
mclass <- rt("model_2_classification_0_5.csv")
mrange <- rt("model_2_fitted_range.csv")
mmean <- rt("model_check_mean_probability.csv")

# ---- Write into docs/index.html -------------------------------------------------------------------
as_block <- function(id, df) {
  rows <- vapply(seq_len(nrow(df)), function(r) as.character(toJSON(unname(as.list(df[r, , drop = FALSE])), auto_unbox = TRUE, digits = NA, na = "null")), "")
  paste0('<script type="application/json" id="', id, '">{"columns":', toJSON(names(df)), ',"rows":[\n', paste(rows, collapse = ",\n"), "\n]}</script>")
}
data_block <- c("<!-- BEGIN DATA 09_html_data.R -->",
  "<!-- Written by scripts/09_html_data.R: aggregated tables only; cells with fewer than 30 rows are not included. -->",
  as_block("fig2_monthly_share", fig2), as_block("fig3_cpw_band", fig3), as_block("fig5_zip_change", fig5),
  as_block("fig4_size_box", fig4), as_block("fig6_corr", fig6),
  as_block("fig7_bins", fig7), as_block("fig8_bins", fig8), as_block("fig9_bins", fig9),
  as_block("model_fit", mfit), as_block("model_coef", mcoef), as_block("model_equations", meq),
  as_block("model_scenarios", mscen), as_block("model_classification", mclass), as_block("model_fitted_range", mrange),
  as_block("model_mean", mmean),
  as_block("explorer_cells", explorer), "<!-- END DATA -->")
css <- readLines(file.path("docs", "project_colors.css"), warn = FALSE)
color_block <- c("/* BEGIN COLORS 09_html_data.R (copied from docs/project_colors.css) */", css[grepl("^:root|^  --|^}", css)], "/* END COLORS */")

h <- readLines(html_file, warn = FALSE, encoding = "UTF-8")
replace_between <- function(h, start_pat, end_pat, block) {
  s <- grep(start_pat, h, fixed = TRUE); e <- grep(end_pat, h, fixed = TRUE)
  stopifnot(length(s) == 1, length(e) == 1, s < e)
  c(h[seq_len(s - 1)], block, h[-seq_len(e)])
}
h <- replace_between(h, "<!-- BEGIN DATA 09_html_data.R -->", "<!-- END DATA -->", data_block)
h <- replace_between(h, "/* BEGIN COLORS 09_html_data.R", "/* END COLORS */", color_block)

# Source line under the explorer, the same text as the figure captions (the page's SOURCE constant).
# First run: inserted just before the explorer section closes; later runs: rewritten between its markers.
src <- regmatches(h, regexpr('const SOURCE = "[^"]+"', h))
stopifnot(length(src) == 1)
src <- sub('^const SOURCE = "(.*)"$', "\\1", src)
src_block <- c("  <!-- BEGIN EXPLORER SOURCE 09_html_data.R -->",
  paste0('  <p class="sub" style="font-size:0.85rem">', gsub("&", "&amp;", src, fixed = TRUE), "</p>"),
  "  <!-- END EXPLORER SOURCE -->")
if (any(grepl("<!-- BEGIN EXPLORER SOURCE 09_html_data.R -->", h, fixed = TRUE))) {
  h <- replace_between(h, "<!-- BEGIN EXPLORER SOURCE 09_html_data.R -->", "<!-- END EXPLORER SOURCE -->", src_block)
} else {
  s0 <- grep('<section id="explorer"', h, fixed = TRUE); stopifnot(length(s0) == 1)
  e0 <- s0 + which(h[(s0 + 1):length(h)] == "</section>")[1]
  h <- c(h[seq_len(e0 - 1)], src_block, h[e0:length(h)])
}
con <- file(html_file, open = "wb"); writeLines(enc2utf8(h), con, useBytes = TRUE); close(con)

cat(sprintf("fig2_monthly_share: %d rows x %d columns\n", nrow(fig2), ncol(fig2)))
cat(sprintf("fig3_cpw_band: %d rows x %d columns\n", nrow(fig3), ncol(fig3)))
cat(sprintf("fig5_zip_change: %d rows x %d columns\n", nrow(fig5), ncol(fig5)))
for (nm in c("fig4", "fig6", "fig7", "fig8", "fig9")) cat(sprintf("%s: %d rows\n", nm, nrow(get(nm))))
cat(sprintf("explorer_cells: %s rows x %d columns (cells with fewer than %d rows left out)\n",
            format(nrow(explorer), big.mark = ","), ncol(explorer), min_n))
cat(sprintf("Saved: %s (%s bytes)\n", html_file, format(file.size(html_file), big.mark = ",")))
