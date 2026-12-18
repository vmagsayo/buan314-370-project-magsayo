# 09_html_data.R
# Builds the aggregated summary tables for the interactive report and writes them,
# as JSON, into docs/index.html between the marked lines. Also copies the project
# colors (docs/project_colors.css) into the page between their own markers.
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

# ---- Write into docs/index.html -------------------------------------------------------------------
as_block <- function(id, df) {
  rows <- vapply(seq_len(nrow(df)), function(r) as.character(toJSON(unname(as.list(df[r, , drop = FALSE])), auto_unbox = TRUE, digits = NA, na = "null")), "")
  paste0('<script type="application/json" id="', id, '">{"columns":', toJSON(names(df)), ',"rows":[\n', paste(rows, collapse = ",\n"), "\n]}</script>")
}
data_block <- c("<!-- BEGIN DATA 09_html_data.R -->",
  "<!-- Written by scripts/09_html_data.R: aggregated tables only; cells with fewer than 30 rows are not included. -->",
  as_block("fig2_monthly_share", fig2), as_block("fig3_cpw_band", fig3), as_block("fig5_zip_change", fig5),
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
con <- file(html_file, open = "wb"); writeLines(enc2utf8(h), con, useBytes = TRUE); close(con)

cat(sprintf("fig2_monthly_share: %d rows x %d columns\n", nrow(fig2), ncol(fig2)))
cat(sprintf("fig3_cpw_band: %d rows x %d columns\n", nrow(fig3), ncol(fig3)))
cat(sprintf("fig5_zip_change: %d rows x %d columns\n", nrow(fig5), ncol(fig5)))
cat(sprintf("explorer_cells: %s rows x %d columns (cells with fewer than %d rows left out)\n",
            format(nrow(explorer), big.mark = ","), ncol(explorer), min_n))
cat(sprintf("Saved: %s (%s bytes)\n", html_file, format(file.size(html_file), big.mark = ",")))
