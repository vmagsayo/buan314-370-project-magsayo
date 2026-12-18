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
