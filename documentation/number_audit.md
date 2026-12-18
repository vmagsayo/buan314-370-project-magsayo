# Number audit for report/main.tex

Written by scripts/10_number_audit.R on 2026-12-18 11:40 EST. Every number in the body of report/main.tex is listed with the saved output(s) that contain it.

**Rule.** A number matches when a value in a source file, rounded to the decimals shown, equals it (proportions are also compared as percents). Whole numbers that match only after rounding to the nearest 10, 100 or 1,000 are marked "rounded". A match shows the value exists in a saved output; it does not prove it is the value the sentence refers to, so approximate wording in the analyst's sentences is flagged with a note instead. Anything else is FLAGGED. Sources: all CSVs in output/tables, plus wrangling_log.md, codebook.md, cleaning_plan.md, data_provenance.md and raw_files_manifest.csv.

## Summary

| Status | Count |
|---|---|
| FLAGGED (derived) | 18 |
| match | 325 |
| **Total checked** | **343** |

Flagged: 18. Each flagged number is listed below with an explanation where it is derived from saved outputs.

## Flagged numbers

| Line | Number | Note |
|---|---|---|
| 35 | 28 | Derived: (5.62 - 4.40) / 4.40 = 27.7%, from table_06 medians; the analyst's sentence rounds to 28%. |
| 104 | 17,000 | Sentence in main.tex (Exploratory findings, item 1): 'The median system cost was $25,333, with the middle half ranging from $17,000 to $36,000, which matched my expectations.' Source document: documentation/eda_plan.md, What I found, sub-question 1 (analyst's wording). Derived from: output/tables/table_01_total_system_cost_spread.csv, 25th percentile of customer-owned total system cost = $17,213 (n = 90,477); the sentence rounds it to $17,000. |
| 109 | 28 | Derived: (5.62 - 4.40) / 4.40 = 27.7%, from table_06 medians; the analyst's sentence rounds to 28%. |
| 111 | 6.00 | Sentence in main.tex (Exploratory findings, item 8): 'I expected a gradual increase in cost per watt, but it rose from around $4.40 to $6.00 within four months of the cutoff, although early application counts were low.' Source document: documentation/eda_plan.md, What I found, sub-question 8 (analyst's wording). Derived from: output/tables/table_08_cost_per_watt_ac_by_month.csv, monthly median cost per watt AC for customer-owned systems = $5.99 in August 2023 (n = 326), the fourth full month after the cutoff; $4.40 is the before-period median (table_06_cost_per_watt_ac_by_period.csv, n = 70,767). The sentence rounds 5.99 to $6.00. |
| 112 | 3,000 | Analyst's 'around 3,000 per month': monthly applications before 2023 ranged 2,046 to 3,665 (table_09). |
| 132 | 90,190 | Derived: sum of before and after rows in the 12 bands with 30+ rows in both periods (check_6a_cost_per_watt_by_size_band_period.csv); also printed by 06_checks.R. |
| 142 | 125,522 | Derived: sum of before and after rows for the 89 unflagged ZIPs (table_12_by_zip_and_period.csv). |
| 209 | 112.07 | Robust SE is 112.0654 (recomputed); model_1 coefficients CSV stores it to 6 significant figures (112.065). Note: model_expectations_vs_estimates.csv shows 112.06 because 08_models.R rounds twice. |
| 233 | 95,683 | Derived: 89,924 + 5,759 correctly classified rows (model_2_classification_0_5.csv); printed by 08_models.R. |
| 233 | 75.02 | Derived: 95,683 / 127,548 = 75.02% (model_2_classification_0_5.csv); printed by 08_models.R. |
| 272 | 17 | Derived: 5,759 / 33,923 = 16.98% of third-party rows predicted third-party (model_2_classification_0_5.csv); rounds to 17%. |
| 274 | 23,500 | Derived: Model 1 95% prediction-interval half-widths are 23,448, 23,454 and 23,459 (model_scenarios.csv); the analyst's sentence says roughly $23,500. |
| 280 | 28 | Derived: (5.62 - 4.40) / 4.40 = 27.7%, from table_06 medians; the analyst's sentence rounds to 28%. |
| 296 | 3.5 | Derived: 45.28 / 12.90 = 3.51 (robust vs usual SE on size, model_1 coefficients). |
| 297 | -0.4398 | Minimum Model 2 fitted value, printed by scripts/08_models.R ('Fitted range: -0.4398 to 0.8676') but not saved in a table. |
| 298 | 75.02 | Derived: 95,683 / 127,548 = 75.02% (model_2_classification_0_5.csv); printed by 08_models.R. |
| 298 | 95,683 | Derived: 89,924 + 5,759 correctly classified rows (model_2_classification_0_5.csv); printed by 08_models.R. |
| 298 | 73.40 | Derived: 93,625 / 127,548 = 73.40% (customer-owned share; counts in model_2_classification_0_5.csv and table_04). |

## All numbers

| Line | Number | Status | Found in | Note |
|---|---|---|---|---|
| 33 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 33 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 33 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 35 | 28 | FLAGGED (derived) | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more | Derived: (5.62 - 4.40) / 4.40 = 27.7%, from table_06 medians; the analyst's sentence rounds to 28%. |
| 35 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 35 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv; table_12_by_zip_and_period.csv |  |
| 35 | 19.9 | match | check_7c_third_party_share_before_without_rush.csv; model_2_tpo_lpm_coefficients.csv; table_07_third_party_share_by_period.csv |  |
| 35 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv; table_12_by_zip_and_period.csv |  |
| 42 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 42 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 42 | 2021 | match | check_7a_third_party_share_by_installer.csv; table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; +4 more |  |
| 42 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 42 | 50 | match | check_6a_cost_per_watt_by_size_band_period.csv; table_03_system_size_spread.csv; table_09_third_party_share_by_month.csv; +5 more |  |
| 44 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +25 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 44 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 44 | 2021 | match | check_7a_third_party_share_by_installer.csv; table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; +4 more |  |
| 44 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 44 | 50 | match | check_6a_cost_per_watt_by_size_band_period.csv; table_03_system_size_spread.csv; table_09_third_party_share_by_month.csv; +5 more |  |
| 46 | 2021 | match | check_7a_third_party_share_by_installer.csv; table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; +4 more |  |
| 46 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 46 | 50 | match | check_6a_cost_per_watt_by_size_band_period.csv; table_03_system_size_spread.csv; table_09_third_party_share_by_month.csv; +5 more |  |
| 51 | 31 | match | check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; table_09_third_party_share_by_month.csv; +2 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 51 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 51 | 414,578 | match | wrangling_log.md; cleaning_plan.md; data_provenance.md |  |
| 51 | 122 | match | check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv; table_12_by_zip_and_period.csv; +3 more |  |
| 53 | 2016 | match | data_provenance.md |  |
| 58 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 58 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 58 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 58 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 58 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 58 | 11 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +10 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 58 | 90,477 | match | model_fit_stats.csv; model_scenarios.csv; table_01_total_system_cost_spread.csv; +6 more |  |
| 58 | 17 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +9 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 68 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 68 | 414,578 | match | wrangling_log.md; cleaning_plan.md; data_provenance.md |  |
| 69 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 69 | 2021 | match | check_7a_third_party_share_by_installer.csv; table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; +4 more |  |
| 69 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 69 | 128,669 | match | wrangling_log.md; cleaning_plan.md |  |
| 70 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 70 | 100 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +25 more |  |
| 70 | 74 | match | table_12_by_zip_and_period.csv; wrangling_log.md; codebook.md; +2 more |  |
| 70 | 128,669 | match | wrangling_log.md; cleaning_plan.md |  |
| 71 | 4 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 71 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 71 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 71 | 53 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; table_09_third_party_share_by_month.csv; +4 more |  |
| 71 | 128,669 | match | wrangling_log.md; cleaning_plan.md |  |
| 72 | 5 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +15 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 72 | 50 | match | check_6a_cost_per_watt_by_size_band_period.csv; table_03_system_size_spread.csv; table_09_third_party_share_by_month.csv; +5 more |  |
| 72 | 128,490 | match | wrangling_log.md |  |
| 73 | 6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 73 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 74 | 18 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 74 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 75 | 19 | match | model_2_tpo_lpm_coefficients.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 75 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 75 | 15 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; table_02_cost_per_watt_ac_spread.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 75 | 1,862 | match | wrangling_log.md; codebook.md; cleaning_plan.md |  |
| 75 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 75 | 959 | match | model_1_total_system_cost_coefficients.csv; wrangling_log.md; codebook.md; +1 more |  |
| 75 | 15 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; table_02_cost_per_watt_ac_spread.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 75 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 83 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 83 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 87 | 5 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +15 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 87 | 6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 87 | 7 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +12 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 91 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 91 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 91 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 91 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 95 | 24,000 | match | table_05_total_system_cost_by_period.csv |  |
| 95 | 70,767 | match | check_6c_cost_per_watt_before_without_rush.csv; table_05_total_system_cost_by_period.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 95 | 30,000 | match | model_1_total_system_cost_coefficients.csv; table_05_total_system_cost_by_period.csv |  |
| 95 | 19,710 | match | check_6c_cost_per_watt_before_without_rush.csv; table_05_total_system_cost_by_period.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 96 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 96 | 70,767 | match | check_6c_cost_per_watt_before_without_rush.csv; table_05_total_system_cost_by_period.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 96 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv; table_12_by_zip_and_period.csv |  |
| 96 | 19,710 | match | check_6c_cost_per_watt_before_without_rush.csv; table_05_total_system_cost_by_period.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 97 | 19.89 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv |  |
| 97 | 91,056 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv; codebook.md; +1 more |  |
| 97 | 43.32 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv |  |
| 97 | 36,492 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv; codebook.md; +1 more |  |
| 104 | 25,333 | match | table_01_total_system_cost_spread.csv |  |
| 104 | 17,000 | FLAGGED (derived) | table_05_total_system_cost_by_period.csv | Sentence in main.tex (Exploratory findings, item 1): 'The median system cost was $25,333, with the middle half ranging from $17,000 to $36,000, which matched my expectations.' Source document: documentation/eda_plan.md, What I found, sub-question 1 (analyst's wording). Derived from: output/tables/table_01_total_system_cost_spread.csv, 25th percentile of customer-owned total system cost = $17,213 (n = 90,477); the sentence rounds it to $17,000. |
| 104 | 36,000 | match | check_7a_third_party_share_by_installer.csv; table_01_total_system_cost_spread.csv |  |
| 105 | 4.61 | match | table_02_cost_per_watt_ac_spread.csv; table_08_cost_per_watt_ac_by_month.csv; table_12_by_zip_and_period.csv; +1 more |  |
| 105 | 3.77 | match | model_1_total_system_cost_coefficients.csv; table_02_cost_per_watt_ac_spread.csv; codebook.md |  |
| 105 | 5.82 | match | model_2_tpo_lpm_coefficients.csv; table_02_cost_per_watt_ac_spread.csv; table_12_by_zip_and_period.csv; +1 more |  |
| 106 | 5.04 | match | table_03_system_size_spread.csv |  |
| 106 | 3.6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +5 more |  |
| 106 | 7.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; table_03_system_size_spread.csv; +8 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 107 | 26.6 | match | table_04_third_party_share.csv; table_12_by_zip_and_period.csv |  |
| 108 | 24,000 | match | table_05_total_system_cost_by_period.csv |  |
| 108 | 30,000 | match | model_1_total_system_cost_coefficients.csv; table_05_total_system_cost_by_period.csv |  |
| 108 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 108 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 109 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 109 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv; table_12_by_zip_and_period.csv |  |
| 109 | 28 | FLAGGED (derived) | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more | Derived: (5.62 - 4.40) / 4.40 = 27.7%, from table_06 medians; the analyst's sentence rounds to 28%. |
| 110 | 19.9 | match | check_7c_third_party_share_before_without_rush.csv; model_2_tpo_lpm_coefficients.csv; table_07_third_party_share_by_period.csv |  |
| 110 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv; table_12_by_zip_and_period.csv |  |
| 110 | 23.4 | match | check_7a_third_party_share_by_installer.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +2 more |  |
| 111 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 111 | 6.00 | FLAGGED (derived) | check_6a_cost_per_watt_by_size_band_period.csv; model_expectations_vs_estimates.csv; table_08_cost_per_watt_ac_by_month.csv; +8 more | Sentence in main.tex (Exploratory findings, item 8): 'I expected a gradual increase in cost per watt, but it rose from around $4.40 to $6.00 within four months of the cutoff, although early application counts were low.' Source document: documentation/eda_plan.md, What I found, sub-question 8 (analyst's wording). Derived from: output/tables/table_08_cost_per_watt_ac_by_month.csv, monthly median cost per watt AC for customer-owned systems = $5.99 in August 2023 (n = 326), the fourth full month after the cutoff; $4.40 is the before-period median (table_06_cost_per_watt_ac_by_period.csv, n = 70,767). The sentence rounds 5.99 to $6.00. |
| 112 | 3,000 | FLAGGED (derived) | check_6a_cost_per_watt_by_size_band_period.csv; table_11_total_system_cost_by_size_band_period.csv; data_provenance.md; +1 more | Analyst's 'around 3,000 per month': monthly applications before 2023 ranged 2,046 to 3,665 (table_09). |
| 112 | 18,028 | match | table_09_third_party_share_by_month.csv |  |
| 112 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 112 | 140 | match | table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv |  |
| 112 | 59 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +3 more |  |
| 112 | 2024 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; cleaning_plan.md |  |
| 112 | 25 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_expectations_vs_estimates.csv; +6 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 112 | 2025 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; cleaning_plan.md |  |
| 112 | 45 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; table_09_third_party_share_by_month.csv; +3 more |  |
| 112 | 48 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +5 more |  |
| 112 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 113 | 4.4 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; model_2_tpo_lpm_coefficients.csv; +4 more |  |
| 113 | 5.4 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more |  |
| 113 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 114 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 114 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 114 | 4 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 114 | 6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 114 | 21,888 | match | table_11_total_system_cost_by_size_band_period.csv |  |
| 114 | 30,325 | match | table_11_total_system_cost_by_size_band_period.csv |  |
| 115 | 89 | match | table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv |  |
| 115 | 3.6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +5 more |  |
| 115 | 92128 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 115 | 37 | match | model_1_total_system_cost_coefficients.csv; table_12_by_zip_and_period.csv; codebook.md |  |
| 115 | 7 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +12 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 115 | 92067 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 122 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 127 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 132 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 132 | 12 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +12 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 132 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 132 | 90,190 | FLAGGED (derived) |  | Derived: sum of before and after rows in the 12 bands with 30+ rows in both periods (check_6a_cost_per_watt_by_size_band_period.csv); also printed by 06_checks.R. |
| 137 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 142 | 89 | match | table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv |  |
| 142 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 142 | 125,522 | FLAGGED (derived) |  | Derived: sum of before and after rows for the 89 unflagged ZIPs (table_12_by_zip_and_period.csv). |
| 147 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 147 | 90,477 | match | model_fit_stats.csv; model_scenarios.csv; table_01_total_system_cost_spread.csv; +6 more |  |
| 152 | 6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 152 | 7 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +12 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 152 | 12 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +12 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 152 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 152 | 0.59 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 152 | 1.70 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_2_tpo_lpm_coefficients.csv; table_12_by_zip_and_period.csv |  |
| 152 | 23.43 | match | check_7a_within_between_decomposition.csv; table_07_third_party_share_by_period.csv |  |
| 152 | 10 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7a_within_between_decomposition.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 152 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 152 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 152 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 156 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 156 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 156 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 156 | 942 | match | check_7c_third_party_share_before_without_rush.csv; codebook.md; cleaning_plan.md |  |
| 162 | 70,767 | match | check_6c_cost_per_watt_before_without_rush.csv; table_05_total_system_cost_by_period.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 162 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 162 | 91,056 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv; codebook.md; +1 more |  |
| 162 | 19.89 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv |  |
| 163 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 163 | 45,641 | match | check_6c_cost_per_watt_before_without_rush.csv |  |
| 163 | 4.42 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_08_cost_per_watt_ac_by_month.csv; +1 more |  |
| 163 | 59,423 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 163 | 21.63 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 164 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 164 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 164 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 164 | 25,126 | match | check_6c_cost_per_watt_before_without_rush.csv |  |
| 164 | 4.37 | match | check_6c_cost_per_watt_before_without_rush.csv; table_08_cost_per_watt_ac_by_month.csv; table_12_by_zip_and_period.csv |  |
| 164 | 31,633 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 164 | 16.63 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 165 | 19,710 | match | check_6c_cost_per_watt_before_without_rush.csv; table_05_total_system_cost_by_period.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 165 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv; table_12_by_zip_and_period.csv |  |
| 165 | 36,492 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv; codebook.md; +1 more |  |
| 165 | 43.32 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv |  |
| 166 | 942 | match | check_7c_third_party_share_before_without_rush.csv; codebook.md; cleaning_plan.md |  |
| 166 | 37,434 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 166 | 42.23 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 173 | 11 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +10 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 173 | 91,056 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv; codebook.md; +1 more |  |
| 173 | 36,492 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv; codebook.md; +1 more |  |
| 179 | 12.22 | match | check_7a_within_between_decomposition.csv |  |
| 179 | 52.17 | match | check_7a_within_between_decomposition.csv |  |
| 180 | 10.36 | match | check_7a_within_between_decomposition.csv |  |
| 180 | 44.20 | match | check_7a_within_between_decomposition.csv |  |
| 181 | 0.85 | match | check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 181 | 3.64 | match | check_7a_within_between_decomposition.csv; table_12_by_zip_and_period.csv |  |
| 182 | 23.43 | match | check_7a_within_between_decomposition.csv; table_07_third_party_share_by_period.csv |  |
| 182 | 100.00 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +25 more |  |
| 189 | 12 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +12 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 189 | 0.59 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 189 | 1.70 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_2_tpo_lpm_coefficients.csv; table_12_by_zip_and_period.csv |  |
| 190 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 190 | 4.42 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_08_cost_per_watt_ac_by_month.csv; +1 more |  |
| 191 | 21.6 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 191 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv; table_12_by_zip_and_period.csv |  |
| 191 | 42.2 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 192 | 52 | match | check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 192 | 44 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; table_09_third_party_share_by_month.csv; +3 more |  |
| 198 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 198 | 90,477 | match | model_fit_stats.csv; model_scenarios.csv; table_01_total_system_cost_spread.csv; +6 more |  |
| 198 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 198 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 198 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 198 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 198 | 164 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; model_fit_stats.csv; +1 more |  |
| 198 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 198 | 11 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +10 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 198 | 153 | match | model_2_tpo_lpm_coefficients.csv; model_expectations_vs_estimates.csv; model_fit_stats.csv; +1 more |  |
| 198 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 198 | 91901 | match | model_expectations_vs_estimates.csv; model_fit_stats.csv; table_12_by_zip_and_period.csv; +1 more |  |
| 202 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 202 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 202 | 0.01 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; cleaning_plan.md |  |
| 202 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 208 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 208 | 4,280.01 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv |  |
| 208 | 12.90 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; table_12_by_zip_and_period.csv |  |
| 208 | 45.28 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv |  |
| 209 | 6,668.00 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv |  |
| 209 | 97.00 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; +1 more |  |
| 209 | 112.07 | FLAGGED (derived) | model_expectations_vs_estimates.csv | Robust SE is 112.0654 (recomputed); model_1 coefficients CSV stores it to 6 significant figures (112.065). Note: model_expectations_vs_estimates.csv shows 112.06 because 08_models.R rounds twice. |
| 210 | 1,769.48 | match | model_1_total_system_cost_coefficients.csv |  |
| 210 | 497.41 | match | model_1_total_system_cost_coefficients.csv |  |
| 210 | 714.03 | match | model_1_total_system_cost_coefficients.csv |  |
| 212 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 212 | -0.01162 | match | model_2_tpo_lpm_coefficients.csv |  |
| 212 | 0.00038 | match | model_2_tpo_lpm_coefficients.csv |  |
| 212 | 0.00036 | match | model_2_tpo_lpm_coefficients.csv |  |
| 213 | 0.21455 | match | model_2_tpo_lpm_coefficients.csv |  |
| 213 | 0.00259 | match | model_2_tpo_lpm_coefficients.csv |  |
| 213 | 0.00284 | match | model_2_tpo_lpm_coefficients.csv |  |
| 214 | 0.23059 | match | model_2_tpo_lpm_coefficients.csv |  |
| 214 | 0.01504 | match | model_2_tpo_lpm_coefficients.csv |  |
| 214 | 0.01403 | match | model_2_tpo_lpm_coefficients.csv |  |
| 227 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 227 | 90,477 | match | model_fit_stats.csv; model_scenarios.csv; table_01_total_system_cost_spread.csv; +6 more |  |
| 227 | 104 | match | model_fit_stats.csv |  |
| 227 | 0.5914 | match | model_fit_stats.csv |  |
| 227 | 0.5909 | match | model_fit_stats.csv |  |
| 227 | 11,952.9 | match | model_fit_stats.csv |  |
| 228 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 228 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 228 | 107 | match | model_1_total_system_cost_coefficients.csv; model_fit_stats.csv; table_12_by_zip_and_period.csv |  |
| 228 | 0.1227 | match | model_fit_stats.csv |  |
| 228 | 0.1220 | match | model_fit_stats.csv |  |
| 228 | 0.4139 | match | model_fit_stats.csv |  |
| 233 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 233 | 0.5 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +3 more |  |
| 233 | 95,683 | FLAGGED (derived) |  | Derived: 89,924 + 5,759 correctly classified rows (model_2_classification_0_5.csv); printed by 08_models.R. |
| 233 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 233 | 75.02 | FLAGGED (derived) |  | Derived: 95,683 / 127,548 = 75.02% (model_2_classification_0_5.csv); printed by 08_models.R. |
| 233 | 5,759 | match | model_2_classification_0_5.csv |  |
| 233 | 33,923 | match | model_2_classification_0_5.csv; table_04_third_party_share.csv; codebook.md |  |
| 233 | 1,455 | match | model_2_fitted_range.csv |  |
| 233 | 1.14 | match | model_1_total_system_cost_coefficients.csv; model_2_fitted_range.csv |  |
| 233 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +25 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 233 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 237 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 237 | 0.5 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +3 more |  |
| 237 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 243 | 89,924 | match | model_2_classification_0_5.csv |  |
| 243 | 3,701 | match | model_2_classification_0_5.csv |  |
| 243 | 93,625 | match | model_2_classification_0_5.csv; table_03_system_size_spread.csv; table_04_third_party_share.csv; +1 more |  |
| 244 | 28,164 | match | model_2_classification_0_5.csv |  |
| 244 | 5,759 | match | model_2_classification_0_5.csv |  |
| 244 | 33,923 | match | model_2_classification_0_5.csv; table_04_third_party_share.csv; codebook.md |  |
| 245 | 118,088 | match | model_2_classification_0_5.csv |  |
| 245 | 9,460 | match | model_2_classification_0_5.csv |  |
| 245 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 254 | 95 | match | model_2_tpo_lpm_coefficients.csv; table_12_by_zip_and_period.csv |  |
| 254 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 258 | 95 | match | model_2_tpo_lpm_coefficients.csv; table_12_by_zip_and_period.csv |  |
| 260 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 260 | 5 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +15 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 260 | 92128 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 260 | 30,976 | match | model_scenarios.csv |  |
| 260 | 7,529 | match | model_scenarios.csv |  |
| 260 | 54,424 | match | model_scenarios.csv |  |
| 260 | 6.20 | match | model_scenarios.csv; table_08_cost_per_watt_ac_by_month.csv |  |
| 260 | 0.3903 | match | model_scenarios.csv |  |
| 261 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 261 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 261 | 92104 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 261 | 14,847 | match | model_scenarios.csv |  |
| 261 | -8,608 | match | model_scenarios.csv |  |
| 261 | 38,301 | match | model_scenarios.csv |  |
| 261 | 4.95 | match | model_scenarios.csv |  |
| 261 | 0.1149 | match | model_scenarios.csv |  |
| 262 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 262 | 10 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7a_within_between_decomposition.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 262 | 92067 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 262 | 59,434 | match | model_scenarios.csv |  |
| 262 | 35,975 | match | model_scenarios.csv |  |
| 262 | 82,893 | match | model_scenarios.csv |  |
| 262 | 5.94 | match | model_scenarios.csv |  |
| 262 | 0.2334 | match | model_scenarios.csv |  |
| 269 | 4,280 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv |  |
| 269 | 4,000 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_expectations_vs_estimates.csv; table_11_total_system_cost_by_size_band_period.csv; +3 more |  |
| 269 | 5,000 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_expectations_vs_estimates.csv; table_03_system_size_spread.csv; +5 more |  |
| 270 | 6,668 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv |  |
| 270 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 271 | 21.5 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_expectations_vs_estimates.csv |  |
| 272 | 11,953 | match | model_fit_stats.csv |  |
| 272 | 17 | FLAGGED (derived) | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +9 more | Derived: 5,759 / 33,923 = 16.98% of third-party rows predicted third-party (model_2_classification_0_5.csv); rounds to 17%. |
| 273 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 273 | 39 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_scenarios.csv; table_09_third_party_share_by_month.csv; +2 more |  |
| 273 | 23 | match | check_7a_third_party_share_by_installer.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 273 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 273 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 273 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 274 | 95 | match | model_2_tpo_lpm_coefficients.csv; table_12_by_zip_and_period.csv |  |
| 274 | 23,500 | FLAGGED (derived) | table_12_by_zip_and_period.csv | Derived: Model 1 95% prediction-interval half-widths are 23,448, 23,454 and 23,459 (model_scenarios.csv); the analyst's sentence says roughly $23,500. |
| 280 | 28 | FLAGGED (derived) | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more | Derived: (5.62 - 4.40) / 4.40 = 27.7%, from table_06 medians; the analyst's sentence rounds to 28%. |
| 280 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 280 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv; table_12_by_zip_and_period.csv |  |
| 280 | 19.9 | match | check_7c_third_party_share_before_without_rush.csv; model_2_tpo_lpm_coefficients.csv; table_07_third_party_share_by_period.csv |  |
| 280 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv; table_12_by_zip_and_period.csv |  |
| 282 | 52 | match | check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 282 | 44 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; table_09_third_party_share_by_month.csv; +3 more |  |
| 291 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 295 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 295 | 95 | match | model_2_tpo_lpm_coefficients.csv; table_12_by_zip_and_period.csv |  |
| 295 | -8,608 | match | model_scenarios.csv |  |
| 296 | 3.5 | FLAGGED (derived) | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +1 more | Derived: 45.28 / 12.90 = 3.51 (robust vs usual SE on size, model_1 coefficients). |
| 296 | 45.28 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv |  |
| 296 | 12.90 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; table_12_by_zip_and_period.csv |  |
| 297 | 1,455 | match | model_2_fitted_range.csv |  |
| 297 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +25 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 297 | 1.14 | match | model_1_total_system_cost_coefficients.csv; model_2_fitted_range.csv |  |
| 297 | -0.4398 | FLAGGED (derived) |  | Minimum Model 2 fitted value, printed by scripts/08_models.R ('Fitted range: -0.4398 to 0.8676') but not saved in a table. |
| 298 | 0.5 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +3 more |  |
| 298 | 75.02 | FLAGGED (derived) |  | Derived: 95,683 / 127,548 = 75.02% (model_2_classification_0_5.csv); printed by 08_models.R. |
| 298 | 95,683 | FLAGGED (derived) |  | Derived: 89,924 + 5,759 correctly classified rows (model_2_classification_0_5.csv); printed by 08_models.R. |
| 298 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 298 | 73.40 | FLAGGED (derived) | table_04_third_party_share.csv | Derived: 93,625 / 127,548 = 73.40% (customer-owned share; counts in model_2_classification_0_5.csv and table_04). |
| 298 | 93,625 | match | model_2_classification_0_5.csv; table_03_system_size_spread.csv; table_04_third_party_share.csv; +1 more |  |
| 298 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
