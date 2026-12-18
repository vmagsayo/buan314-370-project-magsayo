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
| 4 | third-party probability up around 20–25 percentage points after the cutoff, size held constant | Model 2, after_cutoff: 21.46 percentage points (SE 0.259; robust 0.284); n = 127,548 |
| 5 | after-cutoff indicator only, no monthly trend | Specification used in both models |
| 6 | ZIP dummies in both models | Model 1: 102 ZIP groups (reference 91901; 14 ZIPs with 164 rows in Other). Model 2: 105 ZIP groups (reference 91901; 11 ZIPs with 153 rows in Other) |

## What I conclude

A. Holding ZIP code and period constant, each additional kW is associated with about $4,280 in higher total cost, which falls within my expected range of $4,000–$5,000. A sales rep could use this as a rough pricing benchmark.

B. Systems received after the cutoff had an estimated cost $6,668 higher than systems of the same size and ZIP code received before the cutoff, although this does not establish that NEM 3.0 caused the increase.

C. Holding size and ZIP constant, third-party ownership was 21.5 percentage points more likely after the cutoff, suggesting that sales reps should give leasing and PPA options more attention.

D. Both models are more useful for big-picture sales planning than individual customer decisions because the cost model has an RMSE of $11,953 and the leasing model correctly identifies only 17% of third-party-owned systems.

## Scenarios

Predictions from scripts/08_models.R, saved in output/tables/model_scenarios.csv (Model 1 n = 90,477; Model 2 n = 127,548).

| Customer | Size | Period | ZIP | Predicted total cost | 95% prediction interval | Implied $/W AC (interval) | Predicted probability third-party owned |
|---|---|---|---|---|---|---|---|
| 1 | 5 kW | After | 92128 | $30,976 | $7,529 to $54,424 | $6.20 ($1.51 to $10.88) | 0.3903 |
| 2 | 3 kW | Before | 92104 | $14,847 | −$8,608 to $38,301 | $4.95 (−$2.87 to $12.77) | 0.1149 |
| 3 | 10 kW | After | 92067 | $59,434 | $35,975 to $82,893 | $5.94 ($3.60 to $8.29) | 0.2334 |

E. Customer 1 has a predicted third-party ownership probability of 39% compared to 23% for Customer 3, so a sales rep could give leasing more attention with Customer 1 and emphasize purchase options with Customer 3 while still presenting both options.

F. With 95% prediction intervals extending roughly $23,500 above and below each estimate, the cost model is better suited for rough pricing benchmarks than actual customer quotes, which should account for site-specific installation costs.

## Model limitations

Factual notes compiled by Claude Code.

- Customer 2's 95% prediction interval lower bound is negative (−$8,608).
- The prediction intervals assume equal error variance, but the robust SE on size is about 3.5× the usual SE (45.28 vs 12.90), so the error spread is not equal across system sizes.
- The LPM has 1,455 fitted values below 0 (1.14%; minimum −0.4398).
- At a 0.5 threshold the LPM's accuracy is 75.02% (95,683 of 127,548), against 73.40% (93,625 of 127,548) for always predicting customer-owned.

## Fitted equations, checks and model figures

Factual notes compiled by Claude Code from scripts/08_models.R (no interpretation).

**Fitted equations** (output/tables/model_equations.csv):

- Model 1 (OLS) (n = 90,477): Predicted total system cost (US dollars) = 1,769.48 + 4,280.01 x System size (kW AC) + 6,668.00 x Received after April 14, 2023 (1 = yes) + ZIP code effect (ZIP 91901 = 0; 101 other ZIP groups, see the coefficient table). ZIP effects: output/tables/model_1_total_system_cost_coefficients.csv.
- Model 2 (linear probability model) (n = 127,548): Predicted probability third-party owned = 0.2306 - 0.0116 x System size (kW AC) + 0.2146 x Received after April 14, 2023 (1 = yes) + ZIP code effect (ZIP 91901 = 0; 104 other ZIP groups, see the coefficient table). ZIP effects: output/tables/model_2_tpo_lpm_coefficients.csv.

**Worked prediction by hand** (first row of each model's data; output/tables/model_check_worked_prediction.csv):

| Model | Size (kW AC) | After cutoff | ZIP | Intercept | Size term | After-cutoff term | ZIP term | By hand | From script | Actual |
|---|---|---|---|---|---|---|---|---|---|---|
| Model 1 | 9.555 | 0 | 91935 | 1769.48 | 40895.53 | 0 | 1273.02 | 43938.03 | 43938.03 | 56980 |
| Model 2 | 9.555 | 0 | 91935 | 0.2306 | -0.1111 | 0 | 0.0419 | 0.1614 | 0.1614 | 0 |

**Mean predicted probability vs share** (output/tables/model_check_mean_probability.csv): mean Model 2 prediction 0.265963 vs share of third-party rows 0.265963 (33,923 of 127,548); difference -1.93e-14.

**Scenario range flags** (output/tables/model_scenarios.csv):

- Customer 1: Model 1 no (ZIP and period: 560 rows, sizes 0.65-29.91 kW AC); Model 2 no (ZIP and period: 1127 rows, sizes 0.33-29.91 kW AC).
- Customer 2: Model 1 no (ZIP and period: 670 rows, sizes 0.90-42.70 kW AC); Model 2 no (ZIP and period: 759 rows, sizes 0.90-42.70 kW AC).
- Customer 3: Model 1 no (ZIP and period: 188 rows, sizes 1.40-45.45 kW AC); Model 2 no (ZIP and period: 213 rows, sizes 0.87-45.45 kW AC).

**Model figures** (output/figures): fig_07_model1_predicted_vs_actual, fig_08_model1_errors_vs_predicted, fig_09_model2_probability_by_actual. Figures 7–8 show 2-D bins of $2,000 × $2,000 and Figure 9 bins 0.02 wide; bins with fewer than 30 rows are not drawn (the HTML data rule). Titles are descriptive, not findings.
