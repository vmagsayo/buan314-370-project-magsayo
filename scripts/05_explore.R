# 05_explore.R
# Prompt 6.2: computes the summary table that answers each sub-question in
# documentation/eda_plan.md and saves it to output/tables as
# table_NN_<short name>.csv, where NN is the sub-question number.
# Numbers only: no charts, no interpretation. Every median, mean and
# percentage has its row count beside it. Groups with fewer than 30 rows are
# flagged. Column headings use the variable labels from the codebook.
#
# Reads data/processed only; changes nothing.
# Run from the project folder:  Rscript scripts/05_explore.R

suppressMessages({
  library(readr)
  library(dplyr)
})

data_file <- file.path("data", "processed", "sdge_residential_nem_pv_clean.csv")
out_dir   <- file.path("output", "tables")
dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)

d <- read_csv(data_file, show_col_types = FALSE, progress = FALSE,
              col_types = cols(application_id = col_character(), third_party_owned = col_character(),
                               service_zip = col_character(), app_received_date = col_date(),
                               .default = col_double()))

# ---- Variable labels from the codebook ----------------------------------------
cb <- readLines(file.path("documentation", "codebook.md"), warn = FALSE)
cb <- cb[grepl("^\\| [a-z_]+ \\|", cb)]
lab <- setNames(trimws(sapply(strsplit(cb, "\\|"), `[`, 3)), trimws(sapply(strsplit(cb, "\\|"), `[`, 2)))
L <- function(v) unname(lab[[v]])

flag_col <- "Fewer than 30 rows"
flag <- function(n) ifelse(n < 30, "FLAG", "")
q <- function(x, p) unname(quantile(x, p, na.rm = TRUE, type = 7))   # same as Excel PERCENTILE.INC
r2 <- function(x) round(x, 2)

spread <- function(x, label) {
  x <- x[!is.na(x)]
  out <- data.frame(length(x), r2(min(x)), r2(q(x, .25)), r2(median(x)), r2(mean(x)), r2(q(x, .75)), r2(max(x)))
  names(out) <- c("Rows (n)", paste(label, c("- minimum", "- 25th percentile", "- median", "- mean",
                                             "- 75th percentile", "- maximum")))
  out
}

save <- function(tab, num, name, title) {
  file <- file.path(out_dir, sprintf("table_%02d_%s.csv", num, name))
  write_csv(tab, file, na = "")
  cat(sprintf("\n=== Table %d: %s ===\nSaved: %s\n", num, title, file))
  print(as.data.frame(tab), row.names = FALSE, right = FALSE)
  invisible(file)
}

co <- d %>% filter(tpo == 0)                 # customer-owned rows
co_cost <- co %>% filter(!is.na(total_system_cost))
period_lab <- function(a) ifelse(a == 1, "1 = after 2023-04-14", "0 = on or before 2023-04-14")
A <- L("after_cutoff"); TPO <- L("tpo")

options(width = 250)

# ---- 1. Spread of total system cost, customer-owned ------------------------------
t1 <- cbind(data.frame(Group = "Customer-owned (tpo = 0) with a cost"),
            spread(co$total_system_cost, L("total_system_cost")))
save(t1, 1, "total_system_cost_spread", "Spread of total system cost, customer-owned")

# ---- 2. Spread of cost per watt AC, customer-owned, with extremes -------------------
x <- co$cost_per_watt_ac[!is.na(co$cost_per_watt_ac)]
t2 <- cbind(data.frame(Group = "Customer-owned (tpo = 0) with a cost"), spread(x, L("cost_per_watt_ac")))
t2[["Rows below $1.50 per watt (n)"]] <- sum(x < 1.5)
t2[["Share below $1.50 per watt (%)"]] <- r2(100 * mean(x < 1.5))
t2[["Rows above $15 per watt (n)"]] <- sum(x > 15)
t2[["Share above $15 per watt (%)"]] <- r2(100 * mean(x > 15))
save(t2, 2, "cost_per_watt_ac_spread", "Spread of cost per watt AC, customer-owned")

# ---- 3. Spread of system size --------------------------------------------------------
t3 <- rbind(cbind(data.frame(Group = "All rows"), spread(d$system_size_ac_kw, L("system_size_ac_kw"))),
            cbind(data.frame(Group = "Customer-owned (tpo = 0)"), spread(co$system_size_ac_kw, L("system_size_ac_kw"))))
save(t3, 3, "system_size_spread", "Spread of system size")

# ---- 4. Overall third-party share --------------------------------------------------------
t4 <- data.frame(c("Third-party owned (tpo = 1)", "Customer-owned (tpo = 0)"),
                 c(sum(d$tpo == 1), sum(d$tpo == 0)), nrow(d),
                 r2(100 * c(mean(d$tpo == 1), mean(d$tpo == 0))))
names(t4) <- c(TPO, "Rows (n)", "All rows (n)", "Share of all rows (%)")
save(t4, 4, "third_party_share", "Overall third-party share")

# ---- 5 and 6. Cost and cost per watt by period, customer-owned --------------------------
by_period <- function(v) {
  g <- co %>% filter(!is.na(.data[[v]])) %>% group_by(after_cutoff) %>%
    summarise(n = n(), p25 = r2(q(.data[[v]], .25)), med = r2(median(.data[[v]])),
              p75 = r2(q(.data[[v]], .75)), .groups = "drop") %>% arrange(after_cutoff)
  out <- data.frame(period_lab(g$after_cutoff), g$n, g$p25, g$med, g$p75, flag(g$n))
  diff <- data.frame("Difference (after minus before)", NA, NA, r2(g$med[2] - g$med[1]), NA, "")
  names(out) <- names(diff) <- c(A, "Rows (n)", paste(L(v), c("- 25th percentile", "- median", "- 75th percentile")), flag_col)
  rbind(out, diff)
}
save(by_period("total_system_cost"), 5, "total_system_cost_by_period", "Total system cost by period, customer-owned")
save(by_period("cost_per_watt_ac"), 6, "cost_per_watt_ac_by_period", "Cost per watt AC by period, customer-owned")

# ---- 7. Third-party share by period ---------------------------------------------------------
g <- d %>% group_by(after_cutoff) %>% summarise(n = n(), k = sum(tpo == 1), .groups = "drop") %>% arrange(after_cutoff)
t7 <- data.frame(period_lab(g$after_cutoff), g$n, g$k, r2(100 * g$k / g$n), flag(g$n))
d7 <- data.frame("Difference (after minus before), percentage points", NA, NA, r2(100 * (g$k[2] / g$n[2] - g$k[1] / g$n[1])), "")
names(t7) <- names(d7) <- c(A, "Rows (n)", paste(TPO, "- rows with 1 (n)"), paste(TPO, "- share with 1 (%)"), flag_col)
save(rbind(t7, d7), 7, "third_party_share_by_period", "Third-party share by period")

# ---- 8. Monthly median cost per watt AC, customer-owned --------------------------------------
t8 <- co %>% filter(!is.na(cost_per_watt_ac)) %>% group_by(received_year, received_month) %>%
  summarise(n = n(), med = r2(median(cost_per_watt_ac)), .groups = "drop") %>%
  mutate(f = flag(n)) %>% arrange(received_year, received_month)
names(t8) <- c(L("received_year"), L("received_month"), "Rows (n)", paste(L("cost_per_watt_ac"), "- median"), flag_col)
save(t8, 8, "cost_per_watt_ac_by_month", "Monthly median cost per watt AC, customer-owned")

# ---- 9. Monthly third-party share and application count ---------------------------------------
t9 <- d %>% group_by(received_year, received_month) %>%
  summarise(n = n(), k = sum(tpo == 1), .groups = "drop") %>%
  mutate(share = r2(100 * k / n), f = flag(n)) %>% arrange(received_year, received_month)
names(t9) <- c(L("received_year"), L("received_month"), "Applications (n)", paste(TPO, "- rows with 1 (n)"),
               paste(TPO, "- share with 1 (%)"), flag_col)
save(t9, 9, "third_party_share_by_month", "Monthly third-party share and application count")

# ---- 10. System size by ownership and period ----------------------------------------------------
t10 <- d %>% group_by(tpo, after_cutoff) %>%
  summarise(n = n(), p25 = r2(q(system_size_ac_kw, .25)), med = r2(median(system_size_ac_kw)),
            p75 = r2(q(system_size_ac_kw, .75)), .groups = "drop") %>%
  mutate(after_cutoff = period_lab(after_cutoff), f = flag(n)) %>% arrange(tpo, after_cutoff)
names(t10) <- c(TPO, A, "Rows (n)", paste(L("system_size_ac_kw"), c("- 25th percentile", "- median", "- 75th percentile")), flag_col)
save(t10, 10, "system_size_by_ownership_period", "System size by ownership and period")

# ---- 11. Cost by 2 kW size band and period, customer-owned -----------------------------------------
t11 <- co_cost %>%
  mutate(band_lo = pmin(floor(system_size_ac_kw / 2) * 2, 48),
         band = sprintf("%d to %s", band_lo, ifelse(band_lo == 48, "50 (incl.)", paste0("under ", band_lo + 2)))) %>%
  group_by(band_lo, band, after_cutoff) %>%
  summarise(n = n(), med = r2(median(total_system_cost)), .groups = "drop") %>%
  tidyr::complete(tidyr::nesting(band_lo, band), after_cutoff = c(0, 1), fill = list(n = 0L)) %>%   # list empty groups with 0 rows
  mutate(after_cutoff = period_lab(after_cutoff), f = flag(n)) %>% arrange(band_lo, after_cutoff) %>% select(-band_lo)
names(t11) <- c(paste(L("system_size_ac_kw"), "- band"), A, "Rows (n)", paste(L("total_system_cost"), "- median"), flag_col)
save(t11, 11, "total_system_cost_by_size_band_period", "Total system cost by size band and period, customer-owned")

# ---- 12. By ZIP and period: third-party share and median cost per watt ---------------------------------
z <- d %>% group_by(service_zip, after_cutoff) %>%
  summarise(n = n(), k = sum(tpo == 1),
            n_cpw = sum(tpo == 0 & !is.na(cost_per_watt_ac)),
            med_cpw = if (sum(tpo == 0 & !is.na(cost_per_watt_ac)) > 0)
                        median(cost_per_watt_ac[tpo == 0 & !is.na(cost_per_watt_ac)]) else NA_real_,
            .groups = "drop")
wide <- function(a) z %>% filter(after_cutoff == a) %>% select(-after_cutoff)
t12 <- full_join(wide(0), wide(1), by = "service_zip", suffix = c("_b", "_a")) %>%
  mutate(across(c(n_b, k_b, n_a, k_a, n_cpw_b, n_cpw_a), ~ coalesce(.x, 0L)),
         share_b = r2(100 * k_b / n_b), share_a = r2(100 * k_a / n_a),
         share_change = r2(share_a - share_b),
         med_cpw_b = r2(med_cpw_b), med_cpw_a = r2(med_cpw_a), cpw_change = r2(med_cpw_a - med_cpw_b),
         f = ifelse(n_b < 30 | n_a < 30 | n_cpw_b < 30 | n_cpw_a < 30, "FLAG", "")) %>%
  arrange(service_zip) %>%
  select(service_zip, n_b, k_b, share_b, n_a, k_a, share_a, share_change,
         n_cpw_b, med_cpw_b, n_cpw_a, med_cpw_a, cpw_change, f)
names(t12) <- c(L("service_zip"),
  "Before: rows (n)", paste("Before:", TPO, "- rows with 1 (n)"), paste("Before:", TPO, "- share (%)"),
  "After: rows (n)",  paste("After:", TPO, "- rows with 1 (n)"),  paste("After:", TPO, "- share (%)"),
  "Change in third-party share (percentage points)",
  "Before: customer-owned rows with a cost (n)", paste("Before:", L("cost_per_watt_ac"), "- median"),
  "After: customer-owned rows with a cost (n)",  paste("After:", L("cost_per_watt_ac"), "- median"),
  "Change in median cost per watt AC", paste(flag_col, "(any of the four counts)"))
save(t12, 12, "by_zip_and_period", "Third-party share and median cost per watt AC by ZIP and period")

cat("\nBefore = received on or before 2023-04-14 (after_cutoff = 0); after = received after 2023-04-14 (after_cutoff = 1).\n")

# ---- Prompt 6.4: correlation matrix of the numeric variables ------------------------
# Included: every numeric variable in the processed data, with tpo and after_cutoff
# as stored (0/1). Left out: application_id and service_zip (identifier and code
# columns), received_year and received_month (calendar fields that duplicate the
# date), and app_received_date (a date, not a number).
# Pearson correlation, pairwise: each pair uses every row where both values are
# present. total_system_cost and cost_per_watt_ac exist only on customer-owned rows
# (tpo = 0), so their correlation with tpo cannot be computed (tpo is constant there).
suppressMessages(library(ggplot2))
fig_dir <- file.path("output", "figures")
dir.create(fig_dir, showWarnings = FALSE, recursive = TRUE)

num_vars <- c("total_system_cost", "cost_per_watt_ac", "system_size_ac_kw", "tpo", "after_cutoff")
m <- as.matrix(d[, num_vars])
pair_n <- crossprod(!is.na(m))                              # rows used for each pair
r <- suppressWarnings(cor(m, use = "pairwise.complete.obs"))
r[pair_n < 3 | is.na(r)] <- NA

labs <- sapply(num_vars, L)
t13 <- data.frame(Variable = labs, round(r, 3), check.names = FALSE); names(t13)[-1] <- labs
save(t13, 13, "correlation_matrix", "Correlation matrix (Pearson, pairwise)")
t13n <- data.frame(Variable = labs, pair_n, check.names = FALSE); names(t13n)[-1] <- labs
write_csv(t13n, file.path(out_dir, "table_13_correlation_matrix_rows_used.csv"))
cat("Rows used per pair saved: output/tables/table_13_correlation_matrix_rows_used.csv\n")
print(t13n, row.names = FALSE)

# Pairs with |r| >= 0.2, strongest first
pr <- which(upper.tri(r), arr.ind = TRUE)
pairs <- data.frame(`Variable 1` = labs[pr[, 1]], `Variable 2` = labs[pr[, 2]],
                    r = round(r[pr], 3), `Rows used (n)` = pair_n[pr], check.names = FALSE)
t14 <- pairs %>% filter(!is.na(r), abs(r) >= 0.2) %>% arrange(desc(abs(r)))
save(t14, 14, "correlation_pairs_abs_0_2", "Pairs with correlation of 0.2 or more in absolute value")
cat("Pairs not computable:", sum(is.na(r[pr])), "\n")

# Heat map: codebook labels, colour scale centred on zero, value in each cell
wrap <- function(x) sapply(x, function(s) paste(strwrap(s, 28), collapse = "\n"))
hm <- expand.grid(i = seq_along(num_vars), j = seq_along(num_vars))
hm$r <- r[cbind(hm$i, hm$j)]; hm$n <- pair_n[cbind(hm$i, hm$j)]
hm$x <- factor(wrap(labs)[hm$j], levels = wrap(labs))
hm$y <- factor(wrap(labs)[hm$i], levels = rev(wrap(labs)))
hm$txt <- ifelse(is.na(hm$r), "not\ncomputable", sprintf("%.2f\nn = %s", hm$r, format(hm$n, big.mark = ",")))
p <- ggplot(hm, aes(x, y, fill = r)) +
  geom_tile(colour = "white", linewidth = 0.8) +
  geom_text(aes(label = txt), size = 3.2) +
  scale_fill_gradient2(low = "#2166ac", mid = "white", high = "#b2182b", midpoint = 0,
                       limits = c(-1, 1), na.value = "grey85", name = "Pearson r") +
  labs(title = "Correlation matrix of numeric variables",
       subtitle = "Pearson r, pairwise complete rows; n = rows used for each pair",
       caption = "Source: CA DG Stats, SDG&E residential NEM PV applications, Sep 2021 - Jul 2026 (processed, 127,548 rows)",
       x = NULL, y = NULL) +
  theme_minimal(base_size = 10) +
  theme(axis.text.x = element_text(angle = 30, hjust = 1), panel.grid = element_blank())
ggsave(file.path(fig_dir, "fig_13_correlation_heatmap.png"), p, width = 9, height = 7.5, dpi = 200, bg = "white")
cat("Saved: output/figures/fig_13_correlation_heatmap.png\n")
