# 06_checks.R
# Runs the checks chosen after the Prompt 6.3 alternative explanations (6a, 6c, 7c, 7a).
# Report only: numbers, no interpretation. Each result is saved to output/tables as
# check_<id>_<short name>.csv. Changes no data.
# Reads data/processed. Checks 7c and 7a also read the raw SDG&E file, read-only:
# 7c needs the 942 blank-ownership rows dropped in step 6, and 7a needs Installer Name,
# which is not kept in the processed file.
# Run from the project folder:  Rscript scripts/06_checks.R

suppressMessages({ library(readr); library(dplyr) })
out_dir <- file.path("output", "tables")
d <- read_csv(file.path("data", "processed", "sdge_residential_nem_pv_clean.csv"), show_col_types = FALSE,
              progress = FALSE, col_types = cols(application_id = col_character(), third_party_owned = col_character(),
              service_zip = col_character(), app_received_date = col_date(), .default = col_double()))
r2 <- function(x) round(x, 2)
flag <- function(n) ifelse(n < 30, "FLAG", "")
per <- function(a) ifelse(a == 1, "after", "before")
show <- function(tab, file, title) {
  write_csv(tab, file.path(out_dir, file), na = "")
  cat(sprintf("\n=== %s ===\nSaved: output/tables/%s\n", title, file)); print(as.data.frame(tab), row.names = FALSE, right = FALSE)
}
options(width = 250)
co <- d %>% filter(tpo == 0, !is.na(cost_per_watt_ac))
before_all <- median(co$cost_per_watt_ac[co$after_cutoff == 0]); after_all <- median(co$cost_per_watt_ac[co$after_cutoff == 1])

# ---- 6a: median cost per watt AC by 2 kW size band and period ------------------
c6a <- co %>% mutate(band_lo = pmin(floor(system_size_ac_kw / 2) * 2, 48)) %>%
  group_by(band_lo, after_cutoff) %>% summarise(n = n(), med = median(cost_per_watt_ac), .groups = "drop") %>%
  tidyr::pivot_wider(names_from = after_cutoff, values_from = c(n, med)) %>%
  mutate(across(c(n_0, n_1), ~ coalesce(as.integer(.x), 0L)),
         band = sprintf("%d to %s", band_lo, ifelse(band_lo == 48, "50 (incl.)", paste0("under ", band_lo + 2))),
         gap = r2(med_1 - med_0), gap_minus_overall = r2(gap - r2(after_all - before_all)),
         f = ifelse(n_0 < 30 | n_1 < 30, "FLAG", "")) %>% arrange(band_lo) %>%
  transmute(`System size in kilowatts AC - band` = band, `Before: rows (n)` = n_0, `Before: median cost per watt AC` = r2(med_0),
            `After: rows (n)` = n_1, `After: median cost per watt AC` = r2(med_1), `Gap (after minus before)` = gap,
            `Gap minus overall gap of 1.22` = gap_minus_overall, `Fewer than 30 rows (either period)` = f)
show(c6a, "check_6a_cost_per_watt_by_size_band_period.csv", "Check 6a: median cost per watt AC (customer-owned) by 2 kW size band and period")
ok <- c6a$`Fewer than 30 rows (either period)` == ""
cat(sprintf("Bands with 30+ rows in both periods: %d of %d; their gaps range %.2f to %.2f; rows in those bands: %s\n",
    sum(ok), nrow(c6a), min(c6a$`Gap (after minus before)`[ok]), max(c6a$`Gap (after minus before)`[ok]),
    format(sum(c6a$`Before: rows (n)`[ok] + c6a$`After: rows (n)`[ok]), big.mark = ",")))

# ---- 6c: before median without March-April 2023 -----------------------------------
rush <- co$received_year == 2023 & co$received_month %in% c(3, 4) & co$after_cutoff == 0   # Mar 1 - Apr 14, 2023 (before period only)
c6c <- data.frame(Group = c("Before, all months", "Before, excluding March and April 2023", "March 1 - April 14, 2023 only", "After, all months"),
  `Rows (n)` = c(sum(co$after_cutoff == 0), sum(co$after_cutoff == 0 & !rush), sum(rush), sum(co$after_cutoff == 1)),
  `Total system cost per watt AC (customer-owned systems) - median` = r2(c(before_all, median(co$cost_per_watt_ac[co$after_cutoff == 0 & !rush]),
     median(co$cost_per_watt_ac[rush]), after_all)), check.names = FALSE)
c6c$`After median minus this median` <- r2(after_all - c6c[[3]]); c6c$`After median minus this median`[4] <- NA
show(c6c, "check_6c_cost_per_watt_before_without_rush.csv", "Check 6c: before-period median cost per watt AC excluding March-April 2023")
cat("Note: the March-April 2023 rows are March 1 - April 14 only (April 15-30 belong to the after period).\n")
stopifnot(c6c[[2]][1] == c6c[[2]][2] + c6c[[2]][3])

# ---- Raw file, read-only (7c and 7a) ---------------------------------------------------
raw_file <- list.files(file.path("data", "raw"), pattern = "^SDGE_.*\\.csv$", full.names = TRUE)
raw <- suppressWarnings(read_csv(raw_file, na = "", show_col_types = FALSE, progress = FALSE,
  col_select = c(`Application Id`, `Customer Sector`, `Technology Type`, Utility, `App Received Date`,
                 `System Size AC`, `Third Party Owned`, `Installer Name`),
  col_types = cols(.default = col_character(), `System Size AC` = col_double(), `App Received Date` = col_date(format = "%Y-%m-%d"))))

# ---- 7c: before share without March-April 2023; after share with blank rows as unknown -----
rush_all <- d$received_year == 2023 & d$received_month %in% c(3, 4) & d$after_cutoff == 0   # Mar 1 - Apr 14, 2023 (before period only)
blank <- raw %>% filter(`Customer Sector` == "Residential", `Technology Type` == "Photovoltaic", Utility == "SDGE",
                        !is.na(`App Received Date`), `App Received Date` >= as.Date("2021-09-01"),
                        `App Received Date` <= as.Date("2026-07-31"), !(`System Size AC` > 50), is.na(`Third Party Owned`))
stopifnot(nrow(blank) == 942)
nb_after <- sum(blank$`App Received Date` > as.Date("2023-04-14")); nb_before <- nrow(blank) - nb_after
sh <- function(k, n) r2(100 * k / n)
a <- d$after_cutoff == 1; b <- d$after_cutoff == 0
c7c <- data.frame(Group = c("Before, all months", "Before, excluding March and April 2023", "March 1 - April 14, 2023 only", "After, all months",
                            "After, with step-6 blank-ownership rows added as unknown"),
  `Rows (n)` = c(sum(b), sum(b & !rush_all), sum(rush_all), sum(a), sum(a) + nb_after),
  `Third-party rows (n)` = c(sum(d$tpo[b]), sum(d$tpo[b & !rush_all]), sum(d$tpo[rush_all]), sum(d$tpo[a]), sum(d$tpo[a])),
  `Customer-owned rows (n)` = c(sum(1 - d$tpo[b]), sum(1 - d$tpo[b & !rush_all]), sum(1 - d$tpo[rush_all]), sum(1 - d$tpo[a]), sum(1 - d$tpo[a])),
  `Unknown ownership rows (n)` = c(0, 0, 0, 0, nb_after), check.names = FALSE)
c7c$`Third-party share (%)` <- sh(c7c$`Third-party rows (n)`, c7c$`Rows (n)`)
c7c$`Customer-owned share (%)` <- sh(c7c$`Customer-owned rows (n)`, c7c$`Rows (n)`)
c7c$`Unknown share (%)` <- sh(c7c$`Unknown ownership rows (n)`, c7c$`Rows (n)`)
show(c7c, "check_7c_third_party_share_before_without_rush.csv", "Check 7c: third-party share excluding March-April 2023, and with blank rows as unknown")
stopifnot(c7c[[2]][1] == c7c[[2]][2] + c7c[[2]][3], c7c[[3]][1] == c7c[[3]][2] + c7c[[3]][3])
cat(sprintf("Step-6 blank-ownership rows: %d in all; %d after the cutoff, %d on or before.\n", nrow(blank), nb_after, nb_before))

# ---- 7a: 10 largest installers, share before/after, within vs between decomposition -------
inst <- raw %>% select(application_id = `Application Id`, installer = `Installer Name`) %>%
  mutate(installer = toupper(trimws(installer)))
j <- d %>% select(application_id, tpo, after_cutoff) %>% left_join(inst, by = "application_id")
stopifnot(nrow(j) == nrow(d))
cat(sprintf("\nInstaller name blank on %s of %s processed rows; names compared after upper-casing and trimming spaces.\n",
            format(sum(is.na(j$installer)), big.mark = ","), format(nrow(j), big.mark = ",")))
top <- j %>% filter(!is.na(installer)) %>% count(installer, sort = TRUE) %>% slice_head(n = 10) %>% pull(installer)
j <- j %>% mutate(group = ifelse(installer %in% top, installer, "ALL OTHER INSTALLERS (incl. blank name)"))
g <- j %>% group_by(group, after_cutoff) %>% summarise(n = n(), k = sum(tpo), .groups = "drop") %>%
  tidyr::pivot_wider(names_from = after_cutoff, values_from = c(n, k), values_fill = 0) %>%
  mutate(w0 = n_0 / sum(n_0), w1 = n_1 / sum(n_1), s0 = ifelse(n_0 > 0, k_0 / n_0, NA), s1 = ifelse(n_1 > 0, k_1 / n_1, NA)) %>%
  mutate(ord = match(group, c(top, "ALL OTHER INSTALLERS (incl. blank name)"))) %>% arrange(ord)
c7a <- g %>% transmute(Installer = group, `Before: rows (n)` = n_0, `Before: third-party rows (n)` = k_0, `Before: third-party share (%)` = r2(100 * s0),
  `Before: share of all applications (%)` = r2(100 * w0), `After: rows (n)` = n_1, `After: third-party rows (n)` = k_1,
  `After: third-party share (%)` = r2(100 * s1), `After: share of all applications (%)` = r2(100 * w1),
  `Change in third-party share (percentage points)` = r2(100 * (s1 - s0)), `Fewer than 30 rows (either period)` = ifelse(n_0 < 30 | n_1 < 30, "FLAG", ""))
show(c7a, "check_7a_third_party_share_by_installer.csv", "Check 7a: third-party share for the 10 largest installers (by total rows), before and after")
# Shift-share: total change = within + between + interaction, over the 11 groups above
within <- sum(g$w0 * (g$s1 - g$s0)); between <- sum((g$w1 - g$w0) * g$s0); inter <- sum((g$w1 - g$w0) * (g$s1 - g$s0))
total <- sum(g$w1 * g$s1) - sum(g$w0 * g$s0)
c7a2 <- data.frame(Part = c("Within installers: each group's share changes, market shares held at before-period values",
                            "Between installers: market shares change, each group's share held at before-period value",
                            "Interaction: both change together", "Total change in third-party share"),
  `Percentage points` = r2(100 * c(within, between, inter, total)),
  `Percent of total change` = r2(100 * c(within, between, inter, total) / total), check.names = FALSE)
show(c7a2, "check_7a_within_between_decomposition.csv", "Check 7a: decomposition of the overall rise (11 groups: 10 largest installers + all other)")
cat(sprintf("Rows: before %s, after %s.\n", format(sum(g$n_0), big.mark = ","), format(sum(g$n_1), big.mark = ",")))
