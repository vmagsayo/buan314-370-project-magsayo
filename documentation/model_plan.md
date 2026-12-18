# Model plan (Part 8)

Models are ordinary least squares only, fitted on all rows of the processed data (no train/test split, no automatic variable selection), per CLAUDE.md. Script: scripts/08_models.R.

| Model | Outcome | Predictors | Rows |
|---|---|---|---|
| 1 | total_system_cost (US dollars) | system_size_ac_kw, after_cutoff, ZIP dummies | customer-owned rows with a cost (tpo = 0) |
| 2 (linear probability model) | tpo (1 = third-party owned) | system_size_ac_kw, after_cutoff, ZIP dummies | all rows; no cost or cost-derived column |

ZIPs with fewer than 30 rows in a model's data are grouped as "Other" for that model only; the processed data file is not changed.

## Pre-model expectations, written before fitting

1. I expect total cost to increase by roughly $4,000–$5,000 for every additional kW of system size.
2. Holding system size constant, I expect total cost to be higher after the cutoff.
3. I expect larger systems to be less likely to be third-party owned since leased systems were generally smaller.
4. Holding system size constant, I expect the probability of third-party ownership to increase by around 20–25 percentage points after the cutoff.
5. Use just the after-cutoff indicator because the leasing trend fluctuates over time, and a straight monthly trend could misrepresent that pattern.
6. Include ZIP dummies in both models to account for geographic differences in pricing and ownership preferences and stay consistent with my predictive problem statement.

## Estimates next to expectations (fitted 2026-12-18 by scripts/08_models.R)

Numbers only. SE = conventional OLS standard error; robust = heteroskedasticity-robust (HC1). Full tables: output/tables/model_1_total_system_cost_coefficients.csv, model_2_tpo_lpm_coefficients.csv, model_fit_stats.csv, model_expectations_vs_estimates.csv.

| # | Expectation | Estimate |
|---|---|---|
| 1 | roughly $4,000–$5,000 per additional kW | Model 1, system size: $4,280.01 per kW AC (SE 12.90; robust 45.28); n = 90,477 |
| 2 | total cost higher after the cutoff, size held constant | Model 1, after_cutoff: $6,668.00 (SE 97.00; robust 112.07); n = 90,477 |
| 3 | larger systems less likely to be third-party owned | Model 2, system size: −1.162 percentage points per kW AC (SE 0.038; robust 0.036); n = 127,548 |
| 4 | third-party probability up around 20–25 percentage points after the cutoff, size held constant | Model 2, after_cutoff: 21.45 percentage points (SE 0.259; robust 0.284); n = 127,548 |
| 5 | after-cutoff indicator only, no monthly trend | Specification used in both models |
| 6 | ZIP dummies in both models | Model 1: 102 ZIP groups (reference 91901; 14 ZIPs with 164 rows in Other). Model 2: 105 ZIP groups (reference 91901; 11 ZIPs with 153 rows in Other) |

## What I conclude

A. Holding ZIP code and period constant, each additional kW is associated with about $4,280 in higher total cost, which falls within my expected range of $4,000–$5,000. A sales rep could use this as a rough pricing benchmark.

B. Systems received after the cutoff had an estimated cost $6,668 higher than systems of the same size and ZIP code received before the cutoff, although this does not establish that NEM 3.0 caused the increase.

C. Holding size and ZIP constant, third-party ownership was 21.5 percentage points more likely after the cutoff, suggesting that sales reps should give leasing and PPA options more attention.

D. Both models are more useful for big-picture sales planning than individual customer decisions because the cost model has an RMSE of $11,953 and the leasing model correctly identifies only 17% of third-party-owned systems.
