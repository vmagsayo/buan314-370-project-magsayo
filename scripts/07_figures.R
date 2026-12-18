# 07_figures.R
# Prompt 7.2: the six project figures, saved to output/figures as PNG and PDF,
# 6.5 inches wide. Draws from the processed data only (and from the saved check 6a
# and table 12/13 outputs, which were themselves computed from the processed data).
# Titles quote the analyst's own "What I found" wording in documentation/eda_plan.md.
# For each figure the script prints the summary table behind it and its mappings.
# Run from the project folder:  Rscript scripts/07_figures.R

suppressMessages({ library(readr); library(dplyr); library(ggplot2) })
source(file.path("scripts", "fig_style.R"))
dir.create(file.path("output", "figures"), showWarnings = FALSE, recursive = TRUE)
options(width = 200)

d <- read_csv(file.path("data", "processed", "sdge_residential_nem_pv_clean.csv"), show_col_types = FALSE,
              progress = FALSE, col_types = cols(application_id = col_character(), third_party_owned = col_character(),
              service_zip = col_character(), app_received_date = col_date(), .default = col_double()))
cb <- readLines(file.path("documentation", "codebook.md"), warn = FALSE); cb <- cb[grepl("^\\| [a-z_]+ \\|", cb)]
lab <- setNames(trimws(sapply(strsplit(cb, "\\|"), `[`, 3)), trimws(sapply(strsplit(cb, "\\|"), `[`, 2)))
d <- d %>% mutate(period = period_label(after_cutoff), owner = owner_label(tpo),
                  month = as.Date(sprintf("%d-%02d-01", received_year, received_month)))

report <- function(num, title, tab, maps) {
  cat(sprintf("\n=============== Figure %d ===============\nTitle: %s\nSummary table behind the figure:\n", num, title))
  print(as.data.frame(tab), row.names = FALSE, right = FALSE)
  cat("Mappings:\n"); print(maps, row.names = FALSE, right = FALSE)
}
cutoff_line <- geom_vline(xintercept = cutoff_date, colour = project_colors[["neutral"]], linetype = "dashed", linewidth = 0.6)
cutoff_text <- annotate("text", x = cutoff_date, y = Inf, label = " Apr 14, 2023", hjust = 0, vjust = 1.5, size = 3.6, colour = project_colors[["neutral"]])

# ---- Fig 1: monthly application count -------------------------------------------------
t1 <- d %>% count(month, period, name = "applications") %>% arrange(month, period)
title1 <- "Applications jumped to 18,028 in March 2023 before falling to 140 in May"
p1 <- ggplot(t1, aes(month + 14, applications, fill = period)) +
  geom_col(width = 27) + cutoff_line + cutoff_text +
  scale_fill_manual(values = period_colors) +
  scale_y_continuous(labels = scales::comma, expand = expansion(mult = c(0, 0.05))) +
  scale_x_date(date_breaks = "1 year", date_labels = "%Y") +
  labs(title = title1, x = lab[["app_received_date"]], y = "Applications (n)",
       caption = caption_rows(nrow(d), "April 2023 bar is split at the cutoff.")) + theme_project()
save_fig(p1, 1, "monthly_applications", 4.6)
report(1, title1, t1 %>% mutate(month = format(month, "%Y-%m")),
  data.frame(Channel = c("x", "y", "fill", "dashed line"),
             Variable = c("month of app_received_date", "count of applications", "period (after_cutoff)", "cutoff 2023-04-14"),
             Type = c("date (monthly, continuous)", "count (numeric)", "categorical, 2 levels", "fixed reference")))

# ---- Fig 2: monthly third-party share -------------------------------------------------
t2 <- d %>% group_by(month, period) %>% summarise(rows = n(), third_party_rows = sum(tpo), mid_date = min(app_received_date) + (max(app_received_date) - min(app_received_date)) / 2, .groups = "drop") %>%
  mutate(share_pct = round(100 * third_party_rows / rows, 2), flag = ifelse(rows < 30, "FLAG", "")) %>% arrange(month, period)
title2 <- "Leasing peaked around 59% in mid-2024, dropped to about 25% in late 2025, and recovered to 45–48% in 2026"
p2 <- ggplot(t2, aes(mid_date, share_pct, colour = period, shape = period)) +
  cutoff_line + cutoff_text + geom_line(linewidth = 0.8) + geom_point(size = 1.8) +
  scale_colour_manual(values = period_colors) + scale_shape_manual(values = c(16, 17)) +
  scale_y_continuous(limits = c(0, 65), breaks = seq(0, 60, 10)) +
  scale_x_date(date_breaks = "1 year", date_labels = "%Y") +
  labs(title = paste(strwrap(title2, 62), collapse = "\n"), x = lab[["app_received_date"]],
       y = "Third-party owned, share of\napplications (%)",
       caption = caption_rows(nrow(d), "April 2023 is plotted as two points, one on each side of the cutoff.")) + theme_project()
save_fig(p2, 2, "monthly_third_party_share", 4.6)
report(2, title2, t2 %>% mutate(month = format(month, "%Y-%m")) %>% select(-mid_date),
  data.frame(Channel = c("x", "y", "colour", "shape", "dashed line"),
             Variable = c("middle date of each month (split at the cutoff in April 2023)", "share with tpo = 1 (%)", "period (after_cutoff)", "period (after_cutoff)", "cutoff 2023-04-14"),
             Type = c("date (continuous)", "percentage (numeric)", "categorical, 2 levels", "categorical, 2 levels", "fixed reference")))

# ---- Fig 3: median cost per watt by size band, before vs after --------------------------
c6a <- read_csv(file.path("output", "tables", "check_6a_cost_per_watt_by_size_band_period.csv"), show_col_types = FALSE)
keep <- c6a %>% filter(is.na(`Fewer than 30 rows (either period)`))
t3 <- bind_rows(
  keep %>% transmute(band = `System size in kilowatts AC - band`, period = factor(period_levels[1], period_levels), rows = `Before: rows (n)`, median_cost_per_watt = `Before: median cost per watt AC`),
  keep %>% transmute(band = `System size in kilowatts AC - band`, period = factor(period_levels[2], period_levels), rows = `After: rows (n)`, median_cost_per_watt = `After: median cost per watt AC`)) %>%
  mutate(band = factor(band, levels = keep$`System size in kilowatts AC - band`)) %>% arrange(band, period)
title3 <- "Median cost per watt was higher after the cutoff in all 12 size bands."
p3 <- ggplot(t3, aes(band, median_cost_per_watt, colour = period, shape = period)) +
  geom_point(size = 3, position = position_dodge(width = 0.5)) +
  scale_colour_manual(values = period_colors) + scale_shape_manual(values = c(16, 17)) +
  scale_y_continuous(limits = c(0, NA), labels = scales::dollar) +
  labs(title = title3, subtitle = "Median by 2 kW size band, customer-owned systems",
       x = "System size in kilowatts AC (2 kW bands)", y = "Total system cost per watt AC,\nmedian (US dollars per watt AC)",
       caption = caption_rows(sum(t3$rows), paste0("Only the ", nrow(keep), " bands with at least 30 rows in both periods; overall medians $4.40 (n = 70,767) and $5.62 (n = 19,710)."))) +
  theme_project() + theme(axis.text.x = element_text(angle = 40, hjust = 1))
save_fig(p3, 3, "cost_per_watt_by_size_band", 5)
report(3, title3, t3, data.frame(Channel = c("x", "y", "colour", "shape"),
  Variable = c("2 kW band of system_size_ac_kw", "median cost_per_watt_ac", "period (after_cutoff)", "period (after_cutoff)"),
  Type = c("ordered categorical, 12 levels", "US dollars per watt AC (numeric)", "categorical, 2 levels", "categorical, 2 levels")))

# ---- Fig 4: system size by ownership and period --------------------------------------
t4 <- d %>% group_by(owner, period) %>% summarise(rows = n(), p25 = quantile(system_size_ac_kw, .25), median = median(system_size_ac_kw),
        p75 = quantile(system_size_ac_kw, .75), above_20_kw = sum(system_size_ac_kw > 20), .groups = "drop") %>% mutate(across(p25:p75, ~ round(.x, 2)))
title4 <- "Owned systems got smaller afterward while leased systems stayed relatively consistent"
p4 <- ggplot(d, aes(owner, system_size_ac_kw, fill = period)) +
  geom_boxplot(outlier.size = 0.4, outlier.alpha = 0.25, width = 0.65, colour = "grey20", position = position_dodge(width = 0.75)) +
  coord_cartesian(ylim = c(0, 20)) + scale_fill_manual(values = period_colors) +
  labs(title = paste(strwrap(title4, 60), collapse = "\n"), x = "Ownership", y = "System size in kilowatts AC (kW AC)",
       caption = caption_rows(nrow(d), paste0("Axis cut at 20 kW AC; ", format(sum(t4$above_20_kw), big.mark = ","),
                 " rows above 20 kW are included in the boxes but not drawn. Boxes: 25th, 50th, 75th percentiles; whiskers reach the furthest row within 1.5 x box height of the box; dots are rows beyond that."))) +
  theme_project()
save_fig(p4, 4, "system_size_by_ownership_period", 5)
report(4, title4, t4, data.frame(Channel = c("x", "y", "fill"),
  Variable = c("ownership (tpo), labelled Ownership", "system_size_ac_kw", "period (after_cutoff)"),
  Type = c("categorical, 2 levels", "kW AC (numeric, continuous)", "categorical, 2 levels")))

# ---- Fig 5: change in third-party share by ZIP ------------------------------------
t12 <- read_csv(file.path("output", "tables", "table_12_by_zip_and_period.csv"), show_col_types = FALSE, col_types = cols(.default = col_character()))
t5 <- t12 %>% filter(is.na(.data[[names(t12)[14]]])) %>%
  transmute(zip = .data[[names(t12)[1]]], rows_before = as.integer(.data[[names(t12)[2]]]), rows_after = as.integer(.data[[names(t12)[5]]]),
            share_before = as.numeric(.data[[names(t12)[4]]]), share_after = as.numeric(.data[[names(t12)[7]]]),
            change_pp = as.numeric(.data[[names(t12)[8]]])) %>% arrange(change_pp) %>% mutate(zip = factor(zip, levels = zip))
stopifnot(nrow(t5) == 89)
title5 <- "Leasing increased in every one of the 89 ZIP codes with enough data (smallest rise 3.6 percentage points)"
p5 <- ggplot(t5, aes(change_pp, zip)) +
  geom_segment(aes(x = 0, xend = change_pp, yend = zip), colour = "grey80", linewidth = 0.4) +
  geom_point(colour = project_colors[["owner_third"]], size = 1.8) +
  geom_vline(xintercept = 0, colour = "grey40") +
  labs(title = paste(strwrap(title5, 60), collapse = "\n"), x = "Change in third-party share, after minus\nbefore Apr 14, 2023 (percentage points)",
       y = lab[["service_zip"]], caption = paste(strwrap(caption_rows(sum(t5$rows_before + t5$rows_after),
       "Only ZIPs with at least 30 rows in each period and at least 30 customer-owned rows with a cost in each period (89 of 115)."), 110), collapse = "\n")) +
  theme_project() + theme(axis.text.y = element_text(size = 6.5), panel.grid.major.y = element_blank())
save_fig(p5, 5, "third_party_share_change_by_zip", 10)
report(5, title5, t5, data.frame(Channel = c("x", "y", "colour"),
  Variable = c("change in share with tpo = 1 (after minus before)", "service_zip, ranked by change", "fixed: third-party owned colour"),
  Type = c("percentage points (numeric)", "categorical, 89 levels", "none (single colour)")))

# ---- Fig 6: correlation heat map --------------------------------------------------
num_vars <- c("total_system_cost", "cost_per_watt_ac", "system_size_ac_kw", "tpo", "after_cutoff")
m <- as.matrix(d[, num_vars]); pair_n <- crossprod(!is.na(m))
r <- suppressWarnings(cor(m, use = "pairwise.complete.obs")); r[is.na(r)] <- NA
labs6 <- sapply(num_vars, function(v) paste(strwrap(lab[[v]], 15), collapse = "\n"))
t6 <- expand.grid(i = seq_along(num_vars), j = seq_along(num_vars)) %>%
  mutate(var_row = num_vars[i], var_col = num_vars[j], r = round(r[cbind(i, j)], 3), rows_used = pair_n[cbind(i, j)],
         x = factor(labs6[j], levels = labs6), y = factor(labs6[i], levels = rev(labs6)),
         txt = ifelse(is.na(r), "not\ncomputable", sprintf("%.2f\nn = %s", r, trimws(format(rows_used, big.mark = ",")))))
title6 <- "System size had the strongest correlation with total cost, while third-party ownership was positively correlated with the post-cutoff period."
p6 <- ggplot(t6, aes(x, y, fill = r)) + geom_tile(colour = "white", linewidth = 1) + geom_text(aes(label = txt), size = 3) +
  scale_fill_gradient2(low = project_colors[["div_low"]], mid = project_colors[["div_mid"]], high = project_colors[["div_high"]],
                       midpoint = 0, limits = c(-1, 1), na.value = "grey88", name = "Pearson r") +
  labs(title = title6, subtitle = "Pearson r, pairwise complete rows; n = rows used for each pair", x = NULL, y = NULL,
       caption = paste(strwrap(caption_rows(nrow(d), "Pairs with a cost column use the 90,477 customer-owned rows with a cost; cost vs tpo is not computable because cost exists only where tpo = 0."), 110), collapse = "\n")) +
  theme_project(base_size = 12) + theme(axis.text.x = element_text(size = 8.5, vjust = 1), axis.text.y = element_text(size = 8.5),
                                         panel.grid = element_blank(), legend.position = "right", legend.title = element_text())
save_fig(p6, 6, "correlation_heatmap", 7)
report(6, title6, t6 %>% filter(i < j) %>% select(var_row, var_col, r, rows_used), data.frame(Channel = c("x", "y", "fill", "text"),
  Variable = c("variable (codebook label)", "variable (codebook label)", "Pearson r", "r and rows used"),
  Type = c("categorical, 5 levels", "categorical, 5 levels", "numeric, -1 to 1, diverging scale centred on 0", "label")))
