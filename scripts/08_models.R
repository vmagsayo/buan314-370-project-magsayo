# 08_models.R
# Part 8: the two ordinary least squares models in documentation/model_plan.md,
# fitted on all rows of the processed data (no split, no automatic selection).
#   Model 1: total_system_cost ~ system_size_ac_kw + after_cutoff + ZIP dummies
#            (customer-owned rows with a cost)
#   Model 2: tpo ~ system_size_ac_kw + after_cutoff + ZIP dummies
#            (linear probability model, all rows, no cost columns)
# ZIPs with fewer than 30 rows in a model's data are grouped as "Other" for that
# model only. The reference ZIP is the first ZIP in numeric order (R's default).
# Numbers only; no interpretation. Changes no data.
# Run from the project folder:  Rscript scripts/08_models.R

suppressMessages({ library(readr); library(dplyr) })
out_dir <- file.path("output", "tables")
d <- read_csv(file.path("data", "processed", "sdge_residential_nem_pv_clean.csv"), show_col_types = FALSE,
              progress = FALSE, col_types = cols(application_id = col_character(), third_party_owned = col_character(),
              service_zip = col_character(), app_received_date = col_date(), .default = col_double()))
options(width = 200)

zip_group <- function(z) {
  n <- table(z); small <- names(n)[n < 30]
  f <- ifelse(z %in% small, "Other", z)
  lev <- c(sort(setdiff(unique(f), "Other")), if ("Other" %in% f) "Other")
  list(f = factor(f, levels = lev), small = small, rows = sum(z %in% small))
}

fit_model <- function(dat, outcome, label, file_stub) {
  zg <- zip_group(dat$service_zip); dat$zip <- zg$f
  m <- lm(reformulate(c("system_size_ac_kw", "after_cutoff", "zip"), outcome), data = dat)
  X <- model.matrix(m); e <- resid(m); n <- nrow(X); k <- ncol(X)
  XtXi <- solve(crossprod(X))
  hc1 <- setNames(sqrt(diag(XtXi %*% crossprod(X * e) %*% XtXi) * n / (n - k)), colnames(X))   # heteroskedasticity-robust (HC1)
  s <- summary(m)$coefficients
  coefs <- data.frame(term = rownames(s), estimate = s[, 1], se = s[, 2], se_robust_hc1 = hc1[rownames(s)],
                      t = s[, 3], p = s[, 4], row.names = NULL)
  coefs$term <- sub("^zip", "ZIP ", coefs$term)
  top <- c("system_size_ac_kw", "after_cutoff", "(Intercept)")
  coefs <- rbind(coefs[match(top, coefs$term), ], coefs[!coefs$term %in% top, ])
  zn <- table(dat$zip)
  coefs$rows_in_zip <- ifelse(grepl("^ZIP ", coefs$term), as.integer(zn[sub("^ZIP ", "", coefs$term)]), NA)
  coefs_raw <- coefs   # unrounded, used for the expectations table so values are rounded only once
  coefs <- coefs %>% mutate(across(c(estimate, se, se_robust_hc1, t), ~ signif(.x, 6)), p = signif(p, 4))
  write_csv(coefs, file.path(out_dir, paste0(file_stub, "_coefficients.csv")), na = "")
  fit <- data.frame(model = label, outcome = outcome, rows_n = n, coefficients = k,
                    zip_groups = nlevels(dat$zip), reference_zip = levels(dat$zip)[1],
                    zips_in_other = length(zg$small), rows_in_other = zg$rows,
                    r_squared = round(summary(m)$r.squared, 4), adj_r_squared = round(summary(m)$adj.r.squared, 4),
                    rmse = signif(sqrt(mean(e^2)), 6))
  cat(sprintf("\n=== %s ===\n", label)); print(fit, row.names = FALSE)
  cat("ZIPs grouped as Other:", if (length(zg$small)) paste(zg$small, collapse = ", ") else "none", "\n")
  print(head(coefs, 3), row.names = FALSE)
  cat("Saved:", file.path(out_dir, paste0(file_stub, "_coefficients.csv")), "\n")
  list(m = m, fit = fit, coefs = coefs, coefs_raw = coefs_raw, dat = dat)
}

# ---- Model 1 -----------------------------------------------------------------------
d1 <- d %>% filter(tpo == 0, !is.na(total_system_cost))
stopifnot(nrow(d1) == 90477)
m1 <- fit_model(d1, "total_system_cost", "Model 1: total system cost (OLS)", "model_1_total_system_cost")

# ---- Model 2 (no cost or cost-derived columns) -------------------------------------
d2 <- d %>% select(tpo, system_size_ac_kw, after_cutoff, service_zip)
stopifnot(nrow(d2) == 127548)
m2 <- fit_model(d2, "tpo", "Model 2: third-party owned (linear probability model)", "model_2_tpo_lpm")

fit_stats <- rbind(m1$fit, m2$fit)
write_csv(fit_stats, file.path(out_dir, "model_fit_stats.csv"))
cat("\nSaved: output/tables/model_fit_stats.csv\n")

# ---- Model 2: classification at 0.5 and predictions outside 0-1 ----------------------
p2 <- fitted(m2$m); y <- m2$dat$tpo; pred <- as.integer(p2 >= 0.5)
cm <- data.frame(`Actual` = c("Customer-owned (tpo = 0)", "Third-party owned (tpo = 1)", "Total"),
  `Predicted 0 (fitted < 0.5)` = c(sum(y == 0 & pred == 0), sum(y == 1 & pred == 0), sum(pred == 0)),
  `Predicted 1 (fitted >= 0.5)` = c(sum(y == 0 & pred == 1), sum(y == 1 & pred == 1), sum(pred == 1)),
  check.names = FALSE)
cm$Total <- cm[[2]] + cm[[3]]
write_csv(cm, file.path(out_dir, "model_2_classification_0_5.csv"))
cat("\n=== Model 2: 2 x 2 table at a 0.5 threshold ===\n"); print(cm, row.names = FALSE)
cat(sprintf("Correctly classified: %s of %s (%.2f%%)\n", format(sum(pred == y), big.mark = ","), format(length(y), big.mark = ","), 100 * mean(pred == y)))
rng <- data.frame(`Fitted value` = c("below 0", "0 to 1", "above 1"),
  `Rows (n)` = c(sum(p2 < 0), sum(p2 >= 0 & p2 <= 1), sum(p2 > 1)), check.names = FALSE)
rng$`Share (%)` <- round(100 * rng$`Rows (n)` / length(p2), 2)
write_csv(rng, file.path(out_dir, "model_2_fitted_range.csv"))
cat("\n=== Model 2: fitted values outside 0-1 ===\n"); print(rng, row.names = FALSE)
cat(sprintf("Fitted range: %.4f to %.4f\n", min(p2), max(p2)))

# ---- Expectations next to estimates (no interpretation) -------------------------------
g <- function(r, t) r$coefs_raw[r$coefs_raw$term == t, ]
fmt <- function(x, digits = 2) formatC(x, format = "f", digits = digits, big.mark = ",")
e1s <- g(m1, "system_size_ac_kw"); e1a <- g(m1, "after_cutoff"); e2s <- g(m2, "system_size_ac_kw"); e2a <- g(m2, "after_cutoff")
cmp <- data.frame(
  `#` = 1:6,
  `Pre-model expectation (verbatim)` = c(
    "I expect total cost to increase by roughly $4,000–$5,000 for every additional kW of system size.",
    "Holding system size constant, I expect total cost to be higher after the cutoff.",
    "I expect larger systems to be less likely to be third-party owned since leased systems were generally smaller.",
    "Holding system size constant, I expect the probability of third-party ownership to increase by around 20–25 percentage points after the cutoff.",
    "Use just the after-cutoff indicator because the leasing trend fluctuates over time, and a straight monthly trend could misrepresent that pattern.",
    "Include ZIP dummies in both models to account for geographic differences in pricing and ownership preferences and stay consistent with my predictive problem statement."),
  `Estimate (SE; robust SE)` = c(
    sprintf("Model 1, system size: $%s per kW AC (SE %s; robust %s)", fmt(e1s$estimate), fmt(e1s$se), fmt(e1s$se_robust_hc1)),
    sprintf("Model 1, after_cutoff: $%s (SE %s; robust %s)", fmt(e1a$estimate), fmt(e1a$se), fmt(e1a$se_robust_hc1)),
    sprintf("Model 2, system size: %s percentage points per kW AC (SE %s; robust %s)", fmt(100 * e2s$estimate, 3), fmt(100 * e2s$se, 3), fmt(100 * e2s$se_robust_hc1, 3)),
    sprintf("Model 2, after_cutoff: %s percentage points (SE %s; robust %s)", fmt(100 * e2a$estimate), fmt(100 * e2a$se, 3), fmt(100 * e2a$se_robust_hc1, 3)),
    "Specification choice: both models use after_cutoff (0/1) and no month trend.",
    sprintf("Specification choice: Model 1 has %d ZIP groups (reference %s; %d ZIPs, %d rows in Other); Model 2 has %d ZIP groups (reference %s; %d ZIPs, %d rows in Other).",
            m1$fit$zip_groups, m1$fit$reference_zip, m1$fit$zips_in_other, m1$fit$rows_in_other,
            m2$fit$zip_groups, m2$fit$reference_zip, m2$fit$zips_in_other, m2$fit$rows_in_other)),
  check.names = FALSE)
write_csv(cmp, file.path(out_dir, "model_expectations_vs_estimates.csv"))
cat("\nSaved: output/tables/model_expectations_vs_estimates.csv, model_2_classification_0_5.csv, model_2_fitted_range.csv\n")

# ---- Scenarios (Part 8.5) -------------------------------------------------------------
# Each scenario ZIP must be its own group in both models (not "Other", not missing);
# otherwise the script stops and reports the ZIP's row counts. No ZIP is substituted.
sc <- data.frame(customer = 1:3, system_size_ac_kw = c(5, 3, 10), after_cutoff = c(1, 0, 1),
                 service_zip = c("92128", "92104", "92067"))
for (z in sc$service_zip) {
  ok1 <- z %in% levels(m1$dat$zip); ok2 <- z %in% levels(m2$dat$zip)
  cat(sprintf("Scenario ZIP %s: Model 1 rows %d (own group: %s); Model 2 rows %d (own group: %s)\n", z,
              sum(d1$service_zip == z), ok1, sum(d2$service_zip == z), ok2))
  if (!ok1 || !ok2) stop("ZIP ", z, " is not its own group in both models; no substitute used.")
}
nd1 <- transform(sc, zip = factor(service_zip, levels = levels(m1$dat$zip)))
nd2 <- transform(sc, zip = factor(service_zip, levels = levels(m2$dat$zip)))
pi1 <- predict(m1$m, newdata = nd1, interval = "prediction", level = 0.95)
p2s <- predict(m2$m, newdata = nd2)
scen <- data.frame(
  Customer = sc$customer, `System size (kW AC)` = sc$system_size_ac_kw,
  Period = ifelse(sc$after_cutoff == 1, "After Apr 14, 2023", "On or before Apr 14, 2023"),
  `ZIP code` = sc$service_zip,
  `Model 1: predicted total system cost ($)` = round(pi1[, "fit"], 0),
  `Model 1: 95% prediction interval, lower ($)` = round(pi1[, "lwr"], 0),
  `Model 1: 95% prediction interval, upper ($)` = round(pi1[, "upr"], 0),
  `Implied cost per watt AC ($/W)` = round(pi1[, "fit"] / (sc$system_size_ac_kw * 1000), 2),
  `Implied $/W, interval lower` = round(pi1[, "lwr"] / (sc$system_size_ac_kw * 1000), 2),
  `Implied $/W, interval upper` = round(pi1[, "upr"] / (sc$system_size_ac_kw * 1000), 2),
  `Model 2: predicted probability third-party owned` = round(p2s, 4),
  `Model 1 rows (n)` = nrow(d1), `Model 2 rows (n)` = nrow(d2), check.names = FALSE)
write_csv(scen, file.path(out_dir, "model_scenarios.csv"))
cat("\n=== Scenarios ===\n"); print(scen, row.names = FALSE)
cat("Saved: output/tables/model_scenarios.csv\n")

# ---- Out-of-range flag for the scenarios (Prompt 8.4) ----------------------------------
# A scenario reaches beyond the data if its size is outside the sizes seen in that
# model's data, or outside the sizes seen for its ZIP in its period.
flag_range <- function(dat, s) {
  all_r <- range(dat$system_size_ac_kw)
  zp <- dat$system_size_ac_kw[dat$service_zip == s$service_zip & dat$after_cutoff == s$after_cutoff]
  out <- c(if (s$system_size_ac_kw < all_r[1] || s$system_size_ac_kw > all_r[2]) sprintf("size outside %.2f-%.2f kW AC overall", all_r[1], all_r[2]),
           if (!length(zp)) "no rows for this ZIP and period"
           else if (s$system_size_ac_kw < min(zp) || s$system_size_ac_kw > max(zp)) sprintf("size outside %.2f-%.2f kW AC for this ZIP and period (n = %d)", min(zp), max(zp), length(zp)))
  if (length(out)) paste("yes:", paste(out, collapse = "; ")) else sprintf("no (ZIP and period: %d rows, sizes %.2f-%.2f kW AC)", length(zp), min(zp), max(zp))
}
scen$`Model 1: outside data range?` <- sapply(seq_len(nrow(sc)), function(i) flag_range(d1, sc[i, ]))
scen$`Model 2: outside data range?` <- sapply(seq_len(nrow(sc)), function(i) flag_range(d2, sc[i, ]))
write_csv(scen, file.path(out_dir, "model_scenarios.csv"))
cat("\n=== Scenario range flags ===\n"); print(scen[, c("Customer", "Model 1: outside data range?", "Model 2: outside data range?")], row.names = FALSE)

# ---- Fitted equations ---------------------------------------------------------------
eq_num <- function(x, d) formatC(abs(x), format = "f", digits = d, big.mark = ",")
eq_sign <- function(x) if (x < 0) "-" else "+"
make_eq <- function(r, lhs, d) {
  b0 <- g(r, "(Intercept)")$estimate; b1 <- g(r, "system_size_ac_kw")$estimate; b2 <- g(r, "after_cutoff")$estimate
  sprintf("%s = %s %s %s x System size (kW AC) %s %s x Received after April 14, 2023 (1 = yes) + ZIP code effect (ZIP %s = 0; %d other ZIP groups, see the coefficient table)",
          lhs, eq_num(b0, d), eq_sign(b1), eq_num(b1, d), eq_sign(b2), eq_num(b2, d), r$fit$reference_zip, r$fit$zip_groups - 1)
}
eqs <- data.frame(Model = c("Model 1 (OLS)", "Model 2 (linear probability model)"),
  `Fitted equation` = c(make_eq(m1, "Predicted total system cost (US dollars)", 2), make_eq(m2, "Predicted probability third-party owned", 4)),
  `ZIP effects saved in` = c("output/tables/model_1_total_system_cost_coefficients.csv", "output/tables/model_2_tpo_lpm_coefficients.csv"),
  `Rows (n)` = c(m1$fit$rows_n, m2$fit$rows_n), check.names = FALSE)
write_csv(eqs, file.path(out_dir, "model_equations.csv"))
cat("\n=== Fitted equations ===\n"); cat(eqs$`Fitted equation`, sep = "\n")

# ---- Checks: worked prediction for one row, and mean prediction vs share (8.2-8.3) --------
# The row checked is the first row of each model's data (processed-file order).
worked <- function(r, digits, label) {
  x <- r$dat[1, ]; z <- as.character(x$zip)
  b <- setNames(r$coefs_raw$estimate, r$coefs_raw$term)
  bz <- if (z == levels(r$dat$zip)[1]) 0 else b[[paste("ZIP", z)]]
  parts <- c(b[["(Intercept)"]], b[["system_size_ac_kw"]] * x$system_size_ac_kw, b[["after_cutoff"]] * x$after_cutoff, bz)
  data.frame(Model = label, `System size (kW AC)` = x$system_size_ac_kw, `After cutoff (1 = yes)` = x$after_cutoff, `ZIP group` = z,
    `Intercept` = round(parts[1], digits), `Size term (slope x size)` = round(parts[2], digits),
    `After-cutoff term` = round(parts[3], digits), `ZIP term` = round(parts[4], digits),
    `Prediction by hand (sum)` = round(sum(parts), digits), `Prediction from the script` = round(unname(fitted(r$m)[1]), digits),
    `Actual value` = x[[if (grepl("^Model 1", label)) "total_system_cost" else "tpo"]], check.names = FALSE)
}
chk <- rbind(worked(m1, 2, "Model 1"), worked(m2, 4, "Model 2"))
stopifnot(all(abs(chk$`Prediction by hand (sum)` - chk$`Prediction from the script`) < 1e-6 * pmax(1, abs(chk$`Prediction from the script`))))
write_csv(chk, file.path(out_dir, "model_check_worked_prediction.csv"))
mp <- data.frame(Check = "Model 2: mean predicted probability vs share of third-party rows",
  `Mean predicted probability` = round(mean(p2), 6), `Share of rows with tpo = 1` = round(mean(y), 6),
  `Third-party rows (n)` = sum(y), `Rows (n)` = length(y), `Difference` = signif(mean(p2) - mean(y), 3), check.names = FALSE)
write_csv(mp, file.path(out_dir, "model_check_mean_probability.csv"))
cat("\n=== Worked prediction (first row of each model's data) ===\n"); print(chk, row.names = FALSE)
cat("\n=== Mean predicted probability vs share ===\n"); print(mp, row.names = FALSE)

# ---- Model figures (Part 8 table) ------------------------------------------------------
# Figures 7-8 use 2-D bins (counts of rows per cell) because 90,477 points overlap; bins
# with fewer than 30 rows are not drawn, matching the HTML data rule. Figure 9 is a
# histogram of Model 2's fitted values for the actual customer-owned and third-party rows.
source(file.path("scripts", "fig_style.R"))
f1 <- data.frame(pred = fitted(m1$m), actual = m1$dat$total_system_cost); f1$err <- f1$actual - f1$pred
bin2 <- function(x, y, wx, wy) {
  b <- data.frame(bx = floor(x / wx) * wx + wx / 2, by = floor(y / wy) * wy + wy / 2) %>% count(bx, by, name = "rows")
  b
}
b7 <- bin2(f1$pred, f1$actual, 2000, 2000); b8 <- bin2(f1$pred, f1$err, 2000, 2000)
shown7 <- b7 %>% filter(rows >= 30); shown8 <- b8 %>% filter(rows >= 30)
# Saved tables keep only bins with 30+ rows (no near-single-row values in committed outputs)
write_csv(shown7, file.path(out_dir, "model_fig07_bins.csv")); write_csv(shown8, file.path(out_dir, "model_fig08_bins.csv"))
lims <- c(0, 70000)
bin_scale <- scale_fill_gradient(low = "#D9D9D9", high = project_colors[["neutral"]], trans = "log10", labels = scales::comma, name = "Rows per bin")
p7 <- ggplot(shown7, aes(bx, by, fill = rows)) + geom_tile(width = 2000, height = 2000) +
  geom_abline(slope = 1, intercept = 0, colour = project_colors[["period_after"]], linewidth = 0.8) +
  bin_scale + coord_equal(xlim = lims, ylim = lims) +
  scale_x_continuous(labels = scales::dollar) + scale_y_continuous(labels = scales::dollar) +
  labs(title = sprintf("Model 1: predicted vs. actual total system cost (R-squared %.3f, RMSE $%s)", m1$fit$r_squared, format(round(m1$fit$rmse), big.mark = ",")),
       x = "Predicted total system cost (US dollars)", y = "Total system cost reported by the applicant (US dollars)",
       caption = caption_rows(sum(shown7$rows), sprintf("Customer-owned rows with a cost; $2,000 x $2,000 bins with at least 30 rows (%s of %s rows); axes cut at $70,000. Orange line: predicted = actual.",
                 format(sum(shown7$rows), big.mark = ","), format(nrow(f1), big.mark = ",")))) +
  theme_project() + theme(legend.position = "right", legend.title = element_text(size = rel(0.75)))
save_fig(p7, 7, "model1_predicted_vs_actual", 6.2)
p8 <- ggplot(shown8, aes(bx, by, fill = rows)) + geom_tile(width = 2000, height = 2000) +
  geom_hline(yintercept = 0, colour = project_colors[["period_after"]], linewidth = 0.8) +
  bin_scale + coord_cartesian(xlim = lims, ylim = c(-50000, 50000)) +
  scale_x_continuous(labels = scales::dollar) + scale_y_continuous(labels = scales::dollar) +
  labs(title = "Model 1: prediction errors (actual minus predicted) against predicted total system cost",
       x = "Predicted total system cost (US dollars)", y = "Prediction error, actual minus predicted (US dollars)",
       caption = caption_rows(sum(shown8$rows), sprintf("Customer-owned rows with a cost; $2,000 x $2,000 bins with at least 30 rows (%s of %s rows); axes cut at $70,000 and +/-$50,000. Orange line: error = 0.",
                 format(sum(shown8$rows), big.mark = ","), format(nrow(f1), big.mark = ",")))) +
  theme_project() + theme(legend.position = "right", legend.title = element_text(size = rel(0.75)))
save_fig(p8, 8, "model1_errors_vs_predicted", 5)
f9 <- data.frame(p = p2, owner = owner_label(y)) %>% mutate(bin = floor(p / 0.02) * 0.02 + 0.01) %>% count(owner, bin, name = "rows")
f9_hidden <- sum(f9$rows[f9$rows < 30]); f9 <- f9 %>% filter(rows >= 30)   # bins under 30 rows not drawn or saved
write_csv(f9, file.path(out_dir, "model_fig09_bins.csv"))
p9 <- ggplot(f9, aes(bin, rows, fill = owner)) + geom_col(width = 0.02) +
  geom_vline(xintercept = 0, colour = project_colors[["neutral"]], linewidth = 0.5) +
  geom_vline(xintercept = 0.5, colour = project_colors[["neutral"]], linetype = "dashed", linewidth = 0.5) +
  facet_wrap(~owner, ncol = 1, scales = "free_y") + scale_fill_manual(values = owner_colors, guide = "none") +
  scale_y_continuous(labels = scales::comma) +
  labs(title = "Model 2: predicted probability of third-party ownership, by actual ownership",
       x = "Predicted probability third-party owned (Model 2, linear probability model)", y = "Rows (n)",
       caption = caption_rows(sum(f9$rows), sprintf("Bins 0.02 wide; bins with fewer than 30 rows not drawn (%s rows). Dashed line: 0.5 threshold. %s rows (%.2f%%) have a predicted value below 0; none is above 1. Customer-owned n = %s; third-party owned n = %s.",
                 format(f9_hidden, big.mark = ","), format(sum(p2 < 0), big.mark = ","), 100 * mean(p2 < 0), format(sum(y == 0), big.mark = ","), format(sum(y == 1), big.mark = ",")))) +
  theme_project()
save_fig(p9, 9, "model2_probability_by_actual", 5.4)

# ---- Derived numbers quoted in the report (sources for documentation/number_audit.md) ------
# Each number the report states that is not stored as-is in a saved table is computed here
# from saved tables, with its formula and source, so the number audit can cite it.
# "Report shows" is the report's wording; "Computed" is the exact value.
tb <- function(f) read.csv(file.path(out_dir, f), check.names = FALSE)
t01 <- tb("table_01_total_system_cost_spread.csv"); t06 <- tb("table_06_cost_per_watt_ac_by_period.csv")
t08 <- tb("table_08_cost_per_watt_ac_by_month.csv"); t09 <- tb("table_09_third_party_share_by_month.csv")
c6a <- tb("check_6a_cost_per_watt_by_size_band_period.csv"); t12 <- tb("table_12_by_zip_and_period.csv")
cls <- tb("model_2_classification_0_5.csv"); co1 <- tb("model_1_total_system_cost_coefficients.csv")
m06 <- t06[[4]]; aug <- t08[t08[[1]] == 2023 & t08[[2]] == 8, ]; pre <- t09[t09[[1]] < 2023, ]
k6a <- c6a[is.na(c6a[[8]]) | c6a[[8]] == "", ]; k12 <- t12[is.na(t12[[14]]) | t12[[14]] == "", ]
hw <- (scen$`Model 1: 95% prediction interval, upper ($)` - scen$`Model 1: 95% prediction interval, lower ($)`) / 2
sz <- co1[co1$term == "system_size_ac_kw", ]
correct <- cls[1, 2] + cls[2, 3]
drv <- data.frame(
  `Report shows` = c("28%", "$17,000", "$6.00", "around 3,000 per month", "90,190", "125,522", "112.07",
                     "95,683", "75.02%", "17%", "roughly $23,500", "about 3.5x", "-0.4398", "73.40%"),
  Computed = c(round(100 * (m06[2] - m06[1]) / m06[1], 2), t01[1, 4], aug[[4]], round(mean(pre[[3]]), 0),
               sum(k6a[[2]] + k6a[[4]]), sum(k12[[2]] + k12[[5]]), round(g(m1, "after_cutoff")$se_robust_hc1, 4),
               correct, round(100 * correct / cls[3, 4], 2), round(100 * cls[2, 3] / cls[2, 4], 2),
               round(mean(hw), 0), round(sz$se_robust_hc1 / sz$se, 2), round(min(p2), 4), round(100 * cls[1, 4] / cls[3, 4], 2)),
  Formula = c("(after median - before median) / before median x 100, cost per watt AC",
              "25th percentile of customer-owned total system cost",
              "median cost per watt AC, August 2023 (fourth full month after the cutoff)",
              sprintf("mean monthly applications, Sep 2021 to Dec 2022 (16 months; range %s to %s)", format(min(pre[[3]]), big.mark = ","), format(max(pre[[3]]), big.mark = ",")),
              "before rows + after rows in the 12 size bands with 30+ rows in both periods",
              "before rows + after rows in the 89 ZIP codes without a fewer-than-30 flag",
              "Model 1 after_cutoff robust (HC1) standard error, unrounded",
              "correctly classified rows at 0.5: customer-owned predicted 0 + third-party predicted 1",
              "correctly classified rows / all rows x 100",
              "third-party rows predicted third-party / all third-party rows x 100",
              sprintf("mean half-width of the three scenario 95%% prediction intervals (%s)", paste(format(round(hw), big.mark = ","), collapse = ", ")),
              "Model 1 size coefficient: robust SE / usual SE",
              "minimum Model 2 fitted value",
              "customer-owned rows / all rows x 100 (accuracy of always predicting customer-owned)"),
  Source = c("table_06_cost_per_watt_ac_by_period.csv", "table_01_total_system_cost_spread.csv", "table_08_cost_per_watt_ac_by_month.csv",
             "table_09_third_party_share_by_month.csv", "check_6a_cost_per_watt_by_size_band_period.csv", "table_12_by_zip_and_period.csv",
             "scripts/08_models.R (model fit)", "model_2_classification_0_5.csv", "model_2_classification_0_5.csv", "model_2_classification_0_5.csv",
             "model_scenarios.csv", "model_1_total_system_cost_coefficients.csv", "scripts/08_models.R (model fit)", "model_2_classification_0_5.csv"),
  `Rows (n)` = c(sum(t06[[2]]), t01[1, 2], aug[[3]], sum(pre[[3]]), sum(k6a[[2]] + k6a[[4]]), sum(k12[[2]] + k12[[5]]), nrow(d1),
                 cls[3, 4], cls[3, 4], cls[2, 4], nrow(d1), nrow(d1), nrow(d2), cls[3, 4]),
  check.names = FALSE)
drv <- rbind(drv, data.frame(`Report shows` = c("1.2 percentage point decrease", "about 59% of the variation"),
  Computed = c(round(-100 * g(m2, "system_size_ac_kw")$estimate, 2), round(100 * m1$fit$r_squared, 2)),
  Formula = c("-100 x Model 2 size coefficient (percentage points per kW AC)", "100 x Model 1 R-squared"),
  Source = c("model_2_tpo_lpm_coefficients.csv", "model_fit_stats.csv"), `Rows (n)` = c(nrow(d2), nrow(d1)), check.names = FALSE))
drv <- rbind(drv, data.frame(`Report shows` = c("82,002 of 90,477 rows shown", "127,363 of 127,548 rows shown"),
  Computed = c(sum(shown7$rows), sum(f9$rows)),
  Formula = c("rows in the Figure 7 bins with at least 30 rows", "rows in the Figure 9 bins with at least 30 rows"),
  Source = c("model_fig07_bins.csv", "model_fig09_bins.csv"), `Rows (n)` = c(nrow(d1), nrow(d2)), check.names = FALSE))
write_csv(drv, file.path(out_dir, "report_derived_numbers.csv"))
cat("\n=== Derived numbers quoted in the report ===\n"); print(drv[, 1:2], row.names = FALSE)
