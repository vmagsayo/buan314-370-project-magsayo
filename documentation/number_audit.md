# Number audit for report/main.tex

Written by scripts/10_number_audit.R on 2026-12-18 11:21 EST. Every number in the body of report/main.tex is listed with the saved output(s) that contain it.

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
| 33 | 28 | Derived: (5.62 - 4.40) / 4.40 = 27.7%, from table_06 medians; the analyst's sentence rounds to 28%. |
| 102 | 17,000 | Sentence in main.tex (Exploratory findings, item 1): 'The median system cost was $25,333, with the middle half ranging from $17,000 to $36,000, which matched my expectations.' Source document: documentation/eda_plan.md, What I found, sub-question 1 (analyst's wording). Derived from: output/tables/table_01_total_system_cost_spread.csv, 25th percentile of customer-owned total system cost = $17,213 (n = 90,477); the sentence rounds it to $17,000. |
| 107 | 28 | Derived: (5.62 - 4.40) / 4.40 = 27.7%, from table_06 medians; the analyst's sentence rounds to 28%. |
| 109 | 6.00 | Sentence in main.tex (Exploratory findings, item 8): 'I expected a gradual increase in cost per watt, but it rose from around $4.40 to $6.00 within four months of the cutoff, although early application counts were low.' Source document: documentation/eda_plan.md, What I found, sub-question 8 (analyst's wording). Derived from: output/tables/table_08_cost_per_watt_ac_by_month.csv, monthly median cost per watt AC for customer-owned systems = $5.99 in August 2023 (n = 326), the fourth full month after the cutoff; $4.40 is the before-period median (table_06_cost_per_watt_ac_by_period.csv, n = 70,767). The sentence rounds 5.99 to $6.00. |
| 110 | 3,000 | Analyst's 'around 3,000 per month': monthly applications before 2023 ranged 2,046 to 3,665 (table_09). |
| 130 | 90,190 | Derived: sum of before and after rows in the 12 bands with 30+ rows in both periods (check_6a_cost_per_watt_by_size_band_period.csv); also printed by 06_checks.R. |
| 140 | 125,522 | Derived: sum of before and after rows for the 89 unflagged ZIPs (table_12_by_zip_and_period.csv). |
| 207 | 112.07 | Robust SE is 112.0654 (recomputed); model_1 coefficients CSV stores it to 6 significant figures (112.065). Note: model_expectations_vs_estimates.csv shows 112.06 because 08_models.R rounds twice. |
| 231 | 95,683 | Derived: 89,924 + 5,759 correctly classified rows (model_2_classification_0_5.csv); printed by 08_models.R. |
| 231 | 75.02 | Derived: 95,683 / 127,548 = 75.02% (model_2_classification_0_5.csv); printed by 08_models.R. |
| 270 | 17 | Derived: 5,759 / 33,923 = 16.98% of third-party rows predicted third-party (model_2_classification_0_5.csv); rounds to 17%. |
| 272 | 23,500 | Derived: Model 1 95% prediction-interval half-widths are 23,448, 23,454 and 23,459 (model_scenarios.csv); the analyst's sentence says roughly $23,500. |
| 278 | 28 | Derived: (5.62 - 4.40) / 4.40 = 27.7%, from table_06 medians; the analyst's sentence rounds to 28%. |
| 294 | 3.5 | Derived: 45.28 / 12.90 = 3.51 (robust vs usual SE on size, model_1 coefficients). |
| 295 | -0.4398 | Minimum Model 2 fitted value, printed by scripts/08_models.R ('Fitted range: -0.4398 to 0.8676') but not saved in a table. |
| 296 | 75.02 | Derived: 95,683 / 127,548 = 75.02% (model_2_classification_0_5.csv); printed by 08_models.R. |
| 296 | 95,683 | Derived: 89,924 + 5,759 correctly classified rows (model_2_classification_0_5.csv); printed by 08_models.R. |
| 296 | 73.40 | Derived: 93,625 / 127,548 = 73.40% (customer-owned share; counts in model_2_classification_0_5.csv and table_04). |

## All numbers

| Line | Number | Status | Found in | Note |
|---|---|---|---|---|
| 31 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 31 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 31 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 33 | 28 | FLAGGED (derived) | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more | Derived: (5.62 - 4.40) / 4.40 = 27.7%, from table_06 medians; the analyst's sentence rounds to 28%. |
| 33 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 33 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv; table_12_by_zip_and_period.csv |  |
| 33 | 19.9 | match | check_7c_third_party_share_before_without_rush.csv; model_2_tpo_lpm_coefficients.csv; table_07_third_party_share_by_period.csv |  |
| 33 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv; table_12_by_zip_and_period.csv |  |
| 40 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 40 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 40 | 2021 | match | check_7a_third_party_share_by_installer.csv; table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; +4 more |  |
| 40 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 40 | 50 | match | check_6a_cost_per_watt_by_size_band_period.csv; table_03_system_size_spread.csv; table_09_third_party_share_by_month.csv; +5 more |  |
| 42 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +25 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 42 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 42 | 2021 | match | check_7a_third_party_share_by_installer.csv; table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; +4 more |  |
| 42 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 42 | 50 | match | check_6a_cost_per_watt_by_size_band_period.csv; table_03_system_size_spread.csv; table_09_third_party_share_by_month.csv; +5 more |  |
| 44 | 2021 | match | check_7a_third_party_share_by_installer.csv; table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; +4 more |  |
| 44 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 44 | 50 | match | check_6a_cost_per_watt_by_size_band_period.csv; table_03_system_size_spread.csv; table_09_third_party_share_by_month.csv; +5 more |  |
| 49 | 31 | match | check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; table_09_third_party_share_by_month.csv; +2 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 49 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 49 | 414,578 | match | wrangling_log.md; cleaning_plan.md; data_provenance.md |  |
| 49 | 122 | match | check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv; table_12_by_zip_and_period.csv; +3 more |  |
| 51 | 2016 | match | data_provenance.md |  |
| 56 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 56 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 56 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 56 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 56 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 56 | 11 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +10 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 56 | 90,477 | match | model_fit_stats.csv; model_scenarios.csv; table_01_total_system_cost_spread.csv; +6 more |  |
| 56 | 17 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +9 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 66 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 66 | 414,578 | match | wrangling_log.md; cleaning_plan.md; data_provenance.md |  |
| 67 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 67 | 2021 | match | check_7a_third_party_share_by_installer.csv; table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; +4 more |  |
| 67 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 67 | 128,669 | match | wrangling_log.md; cleaning_plan.md |  |
| 68 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 68 | 100 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +25 more |  |
| 68 | 74 | match | table_12_by_zip_and_period.csv; wrangling_log.md; codebook.md; +2 more |  |
| 68 | 128,669 | match | wrangling_log.md; cleaning_plan.md |  |
| 69 | 4 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 69 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 69 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 69 | 53 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; table_09_third_party_share_by_month.csv; +4 more |  |
| 69 | 128,669 | match | wrangling_log.md; cleaning_plan.md |  |
| 70 | 5 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +15 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 70 | 50 | match | check_6a_cost_per_watt_by_size_band_period.csv; table_03_system_size_spread.csv; table_09_third_party_share_by_month.csv; +5 more |  |
| 70 | 128,490 | match | wrangling_log.md |  |
| 71 | 6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 71 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 72 | 18 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 72 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 73 | 19 | match | model_2_tpo_lpm_coefficients.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 73 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 73 | 15 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; table_02_cost_per_watt_ac_spread.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 73 | 1,862 | match | wrangling_log.md; codebook.md; cleaning_plan.md |  |
| 73 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 73 | 959 | match | model_1_total_system_cost_coefficients.csv; wrangling_log.md; codebook.md; +1 more |  |
| 73 | 15 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; table_02_cost_per_watt_ac_spread.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 73 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 81 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 81 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 85 | 5 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +15 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 85 | 6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 85 | 7 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +12 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 89 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 89 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 89 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 89 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 93 | 24,000 | match | table_05_total_system_cost_by_period.csv |  |
| 93 | 70,767 | match | check_6c_cost_per_watt_before_without_rush.csv; table_05_total_system_cost_by_period.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 93 | 30,000 | match | model_1_total_system_cost_coefficients.csv; table_05_total_system_cost_by_period.csv |  |
| 93 | 19,710 | match | check_6c_cost_per_watt_before_without_rush.csv; table_05_total_system_cost_by_period.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 94 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 94 | 70,767 | match | check_6c_cost_per_watt_before_without_rush.csv; table_05_total_system_cost_by_period.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 94 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv; table_12_by_zip_and_period.csv |  |
| 94 | 19,710 | match | check_6c_cost_per_watt_before_without_rush.csv; table_05_total_system_cost_by_period.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 95 | 19.89 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv |  |
| 95 | 91,056 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv; codebook.md; +1 more |  |
| 95 | 43.32 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv |  |
| 95 | 36,492 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv; codebook.md; +1 more |  |
| 102 | 25,333 | match | table_01_total_system_cost_spread.csv |  |
| 102 | 17,000 | FLAGGED (derived) | table_05_total_system_cost_by_period.csv | Sentence in main.tex (Exploratory findings, item 1): 'The median system cost was $25,333, with the middle half ranging from $17,000 to $36,000, which matched my expectations.' Source document: documentation/eda_plan.md, What I found, sub-question 1 (analyst's wording). Derived from: output/tables/table_01_total_system_cost_spread.csv, 25th percentile of customer-owned total system cost = $17,213 (n = 90,477); the sentence rounds it to $17,000. |
| 102 | 36,000 | match | check_7a_third_party_share_by_installer.csv; table_01_total_system_cost_spread.csv |  |
| 103 | 4.61 | match | table_02_cost_per_watt_ac_spread.csv; table_08_cost_per_watt_ac_by_month.csv; table_12_by_zip_and_period.csv; +1 more |  |
| 103 | 3.77 | match | model_1_total_system_cost_coefficients.csv; table_02_cost_per_watt_ac_spread.csv; codebook.md |  |
| 103 | 5.82 | match | model_2_tpo_lpm_coefficients.csv; table_02_cost_per_watt_ac_spread.csv; table_12_by_zip_and_period.csv; +1 more |  |
| 104 | 5.04 | match | table_03_system_size_spread.csv |  |
| 104 | 3.6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +5 more |  |
| 104 | 7.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; table_03_system_size_spread.csv; +8 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 105 | 26.6 | match | table_04_third_party_share.csv; table_12_by_zip_and_period.csv |  |
| 106 | 24,000 | match | table_05_total_system_cost_by_period.csv |  |
| 106 | 30,000 | match | model_1_total_system_cost_coefficients.csv; table_05_total_system_cost_by_period.csv |  |
| 106 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 106 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 107 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 107 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv; table_12_by_zip_and_period.csv |  |
| 107 | 28 | FLAGGED (derived) | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more | Derived: (5.62 - 4.40) / 4.40 = 27.7%, from table_06 medians; the analyst's sentence rounds to 28%. |
| 108 | 19.9 | match | check_7c_third_party_share_before_without_rush.csv; model_2_tpo_lpm_coefficients.csv; table_07_third_party_share_by_period.csv |  |
| 108 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv; table_12_by_zip_and_period.csv |  |
| 108 | 23.4 | match | check_7a_third_party_share_by_installer.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +2 more |  |
| 109 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 109 | 6.00 | FLAGGED (derived) | check_6a_cost_per_watt_by_size_band_period.csv; model_expectations_vs_estimates.csv; table_08_cost_per_watt_ac_by_month.csv; +8 more | Sentence in main.tex (Exploratory findings, item 8): 'I expected a gradual increase in cost per watt, but it rose from around $4.40 to $6.00 within four months of the cutoff, although early application counts were low.' Source document: documentation/eda_plan.md, What I found, sub-question 8 (analyst's wording). Derived from: output/tables/table_08_cost_per_watt_ac_by_month.csv, monthly median cost per watt AC for customer-owned systems = $5.99 in August 2023 (n = 326), the fourth full month after the cutoff; $4.40 is the before-period median (table_06_cost_per_watt_ac_by_period.csv, n = 70,767). The sentence rounds 5.99 to $6.00. |
| 110 | 3,000 | FLAGGED (derived) | check_6a_cost_per_watt_by_size_band_period.csv; table_11_total_system_cost_by_size_band_period.csv; data_provenance.md; +1 more | Analyst's 'around 3,000 per month': monthly applications before 2023 ranged 2,046 to 3,665 (table_09). |
| 110 | 18,028 | match | table_09_third_party_share_by_month.csv |  |
| 110 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 110 | 140 | match | table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv |  |
| 110 | 59 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +3 more |  |
| 110 | 2024 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; cleaning_plan.md |  |
| 110 | 25 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_expectations_vs_estimates.csv; +6 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 110 | 2025 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; cleaning_plan.md |  |
| 110 | 45 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; table_09_third_party_share_by_month.csv; +3 more |  |
| 110 | 48 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +5 more |  |
| 110 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 111 | 4.4 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; model_2_tpo_lpm_coefficients.csv; +4 more |  |
| 111 | 5.4 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more |  |
| 111 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 112 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 112 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 112 | 4 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 112 | 6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 112 | 21,888 | match | table_11_total_system_cost_by_size_band_period.csv |  |
| 112 | 30,325 | match | table_11_total_system_cost_by_size_band_period.csv |  |
| 113 | 89 | match | table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv |  |
| 113 | 3.6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +5 more |  |
| 113 | 92128 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 113 | 37 | match | model_1_total_system_cost_coefficients.csv; table_12_by_zip_and_period.csv; codebook.md |  |
| 113 | 7 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +12 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 113 | 92067 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 120 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 125 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 130 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 130 | 12 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +12 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 130 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 130 | 90,190 | FLAGGED (derived) |  | Derived: sum of before and after rows in the 12 bands with 30+ rows in both periods (check_6a_cost_per_watt_by_size_band_period.csv); also printed by 06_checks.R. |
| 135 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 140 | 89 | match | table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv |  |
| 140 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 140 | 125,522 | FLAGGED (derived) |  | Derived: sum of before and after rows for the 89 unflagged ZIPs (table_12_by_zip_and_period.csv). |
| 145 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 145 | 90,477 | match | model_fit_stats.csv; model_scenarios.csv; table_01_total_system_cost_spread.csv; +6 more |  |
| 150 | 6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 150 | 7 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +12 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 150 | 12 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +12 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 150 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 150 | 0.59 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 150 | 1.70 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_2_tpo_lpm_coefficients.csv; table_12_by_zip_and_period.csv |  |
| 150 | 23.43 | match | check_7a_within_between_decomposition.csv; table_07_third_party_share_by_period.csv |  |
| 150 | 10 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7a_within_between_decomposition.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 150 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 150 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 150 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 154 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 154 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 154 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 154 | 942 | match | check_7c_third_party_share_before_without_rush.csv; codebook.md; cleaning_plan.md |  |
| 160 | 70,767 | match | check_6c_cost_per_watt_before_without_rush.csv; table_05_total_system_cost_by_period.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 160 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 160 | 91,056 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv; codebook.md; +1 more |  |
| 160 | 19.89 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv |  |
| 161 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 161 | 45,641 | match | check_6c_cost_per_watt_before_without_rush.csv |  |
| 161 | 4.42 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_08_cost_per_watt_ac_by_month.csv; +1 more |  |
| 161 | 59,423 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 161 | 21.63 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 162 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 162 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 162 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_scenarios.csv; +13 more |  |
| 162 | 25,126 | match | check_6c_cost_per_watt_before_without_rush.csv |  |
| 162 | 4.37 | match | check_6c_cost_per_watt_before_without_rush.csv; table_08_cost_per_watt_ac_by_month.csv; table_12_by_zip_and_period.csv |  |
| 162 | 31,633 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 162 | 16.63 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 163 | 19,710 | match | check_6c_cost_per_watt_before_without_rush.csv; table_05_total_system_cost_by_period.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 163 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv; table_12_by_zip_and_period.csv |  |
| 163 | 36,492 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv; codebook.md; +1 more |  |
| 163 | 43.32 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv |  |
| 164 | 942 | match | check_7c_third_party_share_before_without_rush.csv; codebook.md; cleaning_plan.md |  |
| 164 | 37,434 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 164 | 42.23 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 171 | 11 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +10 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 171 | 91,056 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv; codebook.md; +1 more |  |
| 171 | 36,492 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv; codebook.md; +1 more |  |
| 177 | 12.22 | match | check_7a_within_between_decomposition.csv |  |
| 177 | 52.17 | match | check_7a_within_between_decomposition.csv |  |
| 178 | 10.36 | match | check_7a_within_between_decomposition.csv |  |
| 178 | 44.20 | match | check_7a_within_between_decomposition.csv |  |
| 179 | 0.85 | match | check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 179 | 3.64 | match | check_7a_within_between_decomposition.csv; table_12_by_zip_and_period.csv |  |
| 180 | 23.43 | match | check_7a_within_between_decomposition.csv; table_07_third_party_share_by_period.csv |  |
| 180 | 100.00 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +25 more |  |
| 187 | 12 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +12 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 187 | 0.59 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 187 | 1.70 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_2_tpo_lpm_coefficients.csv; table_12_by_zip_and_period.csv |  |
| 188 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 188 | 4.42 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_08_cost_per_watt_ac_by_month.csv; +1 more |  |
| 189 | 21.6 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 189 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv; table_12_by_zip_and_period.csv |  |
| 189 | 42.2 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 190 | 52 | match | check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 190 | 44 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; table_09_third_party_share_by_month.csv; +3 more |  |
| 196 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 196 | 90,477 | match | model_fit_stats.csv; model_scenarios.csv; table_01_total_system_cost_spread.csv; +6 more |  |
| 196 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 196 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 196 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 196 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +16 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 196 | 164 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; model_fit_stats.csv; +1 more |  |
| 196 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 196 | 11 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +10 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 196 | 153 | match | model_2_tpo_lpm_coefficients.csv; model_expectations_vs_estimates.csv; model_fit_stats.csv; +1 more |  |
| 196 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 196 | 91901 | match | model_expectations_vs_estimates.csv; model_fit_stats.csv; table_12_by_zip_and_period.csv; +1 more |  |
| 200 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 200 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 200 | 0.01 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; cleaning_plan.md |  |
| 200 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 206 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 206 | 4,280.01 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv |  |
| 206 | 12.90 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; table_12_by_zip_and_period.csv |  |
| 206 | 45.28 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv |  |
| 207 | 6,668.00 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv |  |
| 207 | 97.00 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; +1 more |  |
| 207 | 112.07 | FLAGGED (derived) | model_expectations_vs_estimates.csv | Robust SE is 112.0654 (recomputed); model_1 coefficients CSV stores it to 6 significant figures (112.065). Note: model_expectations_vs_estimates.csv shows 112.06 because 08_models.R rounds twice. |
| 208 | 1,769.48 | match | model_1_total_system_cost_coefficients.csv |  |
| 208 | 497.41 | match | model_1_total_system_cost_coefficients.csv |  |
| 208 | 714.03 | match | model_1_total_system_cost_coefficients.csv |  |
| 210 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 210 | -0.01162 | match | model_2_tpo_lpm_coefficients.csv |  |
| 210 | 0.00038 | match | model_2_tpo_lpm_coefficients.csv |  |
| 210 | 0.00036 | match | model_2_tpo_lpm_coefficients.csv |  |
| 211 | 0.21455 | match | model_2_tpo_lpm_coefficients.csv |  |
| 211 | 0.00259 | match | model_2_tpo_lpm_coefficients.csv |  |
| 211 | 0.00284 | match | model_2_tpo_lpm_coefficients.csv |  |
| 212 | 0.23059 | match | model_2_tpo_lpm_coefficients.csv |  |
| 212 | 0.01504 | match | model_2_tpo_lpm_coefficients.csv |  |
| 212 | 0.01403 | match | model_2_tpo_lpm_coefficients.csv |  |
| 225 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 225 | 90,477 | match | model_fit_stats.csv; model_scenarios.csv; table_01_total_system_cost_spread.csv; +6 more |  |
| 225 | 104 | match | model_fit_stats.csv |  |
| 225 | 0.5914 | match | model_fit_stats.csv |  |
| 225 | 0.5909 | match | model_fit_stats.csv |  |
| 225 | 11,952.9 | match | model_fit_stats.csv |  |
| 226 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 226 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 226 | 107 | match | model_1_total_system_cost_coefficients.csv; model_fit_stats.csv; table_12_by_zip_and_period.csv |  |
| 226 | 0.1227 | match | model_fit_stats.csv |  |
| 226 | 0.1220 | match | model_fit_stats.csv |  |
| 226 | 0.4139 | match | model_fit_stats.csv |  |
| 231 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 231 | 0.5 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +3 more |  |
| 231 | 95,683 | FLAGGED (derived) |  | Derived: 89,924 + 5,759 correctly classified rows (model_2_classification_0_5.csv); printed by 08_models.R. |
| 231 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 231 | 75.02 | FLAGGED (derived) |  | Derived: 95,683 / 127,548 = 75.02% (model_2_classification_0_5.csv); printed by 08_models.R. |
| 231 | 5,759 | match | model_2_classification_0_5.csv |  |
| 231 | 33,923 | match | model_2_classification_0_5.csv; table_04_third_party_share.csv; codebook.md |  |
| 231 | 1,455 | match | model_2_fitted_range.csv |  |
| 231 | 1.14 | match | model_1_total_system_cost_coefficients.csv; model_2_fitted_range.csv |  |
| 231 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +25 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 231 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 235 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 235 | 0.5 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +3 more |  |
| 235 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 241 | 89,924 | match | model_2_classification_0_5.csv |  |
| 241 | 3,701 | match | model_2_classification_0_5.csv |  |
| 241 | 93,625 | match | model_2_classification_0_5.csv; table_03_system_size_spread.csv; table_04_third_party_share.csv; +1 more |  |
| 242 | 28,164 | match | model_2_classification_0_5.csv |  |
| 242 | 5,759 | match | model_2_classification_0_5.csv |  |
| 242 | 33,923 | match | model_2_classification_0_5.csv; table_04_third_party_share.csv; codebook.md |  |
| 243 | 118,088 | match | model_2_classification_0_5.csv |  |
| 243 | 9,460 | match | model_2_classification_0_5.csv |  |
| 243 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 252 | 95 | match | model_2_tpo_lpm_coefficients.csv; table_12_by_zip_and_period.csv |  |
| 252 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 256 | 95 | match | model_2_tpo_lpm_coefficients.csv; table_12_by_zip_and_period.csv |  |
| 258 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 258 | 5 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +15 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 258 | 92128 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 258 | 30,976 | match | model_scenarios.csv |  |
| 258 | 7,529 | match | model_scenarios.csv |  |
| 258 | 54,424 | match | model_scenarios.csv |  |
| 258 | 6.20 | match | model_scenarios.csv; table_08_cost_per_watt_ac_by_month.csv |  |
| 258 | 0.3903 | match | model_scenarios.csv |  |
| 259 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 259 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 259 | 92104 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 259 | 14,847 | match | model_scenarios.csv |  |
| 259 | -8,608 | match | model_scenarios.csv |  |
| 259 | 38,301 | match | model_scenarios.csv |  |
| 259 | 4.95 | match | model_scenarios.csv |  |
| 259 | 0.1149 | match | model_scenarios.csv |  |
| 260 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 260 | 10 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7a_within_between_decomposition.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 260 | 92067 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 260 | 59,434 | match | model_scenarios.csv |  |
| 260 | 35,975 | match | model_scenarios.csv |  |
| 260 | 82,893 | match | model_scenarios.csv |  |
| 260 | 5.94 | match | model_scenarios.csv |  |
| 260 | 0.2334 | match | model_scenarios.csv |  |
| 267 | 4,280 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv |  |
| 267 | 4,000 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_expectations_vs_estimates.csv; table_11_total_system_cost_by_size_band_period.csv; +3 more |  |
| 267 | 5,000 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_expectations_vs_estimates.csv; table_03_system_size_spread.csv; +5 more |  |
| 268 | 6,668 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv |  |
| 268 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 269 | 21.5 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_expectations_vs_estimates.csv |  |
| 270 | 11,953 | match | model_fit_stats.csv |  |
| 270 | 17 | FLAGGED (derived) | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +9 more | Derived: 5,759 / 33,923 = 16.98% of third-party rows predicted third-party (model_2_classification_0_5.csv); rounds to 17%. |
| 271 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 271 | 39 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_scenarios.csv; table_09_third_party_share_by_month.csv; +2 more |  |
| 271 | 23 | match | check_7a_third_party_share_by_installer.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 271 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 271 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +27 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 271 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 272 | 95 | match | model_2_tpo_lpm_coefficients.csv; table_12_by_zip_and_period.csv |  |
| 272 | 23,500 | FLAGGED (derived) | table_12_by_zip_and_period.csv | Derived: Model 1 95% prediction-interval half-widths are 23,448, 23,454 and 23,459 (model_scenarios.csv); the analyst's sentence says roughly $23,500. |
| 278 | 28 | FLAGGED (derived) | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more | Derived: (5.62 - 4.40) / 4.40 = 27.7%, from table_06 medians; the analyst's sentence rounds to 28%. |
| 278 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv |  |
| 278 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; table_06_cost_per_watt_ac_by_period.csv; table_12_by_zip_and_period.csv |  |
| 278 | 19.9 | match | check_7c_third_party_share_before_without_rush.csv; model_2_tpo_lpm_coefficients.csv; table_07_third_party_share_by_period.csv |  |
| 278 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; table_07_third_party_share_by_period.csv; table_12_by_zip_and_period.csv |  |
| 280 | 52 | match | check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 280 | 44 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; table_09_third_party_share_by_month.csv; +3 more |  |
| 289 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 293 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 293 | 95 | match | model_2_tpo_lpm_coefficients.csv; table_12_by_zip_and_period.csv |  |
| 293 | -8,608 | match | model_scenarios.csv |  |
| 294 | 3.5 | FLAGGED (derived) | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +1 more | Derived: 45.28 / 12.90 = 3.51 (robust vs usual SE on size, model_1 coefficients). |
| 294 | 45.28 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv |  |
| 294 | 12.90 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; table_12_by_zip_and_period.csv |  |
| 295 | 1,455 | match | model_2_fitted_range.csv |  |
| 295 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +25 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 295 | 1.14 | match | model_1_total_system_cost_coefficients.csv; model_2_fitted_range.csv |  |
| 295 | -0.4398 | FLAGGED (derived) |  | Minimum Model 2 fitted value, printed by scripts/08_models.R ('Fitted range: -0.4398 to 0.8676') but not saved in a table. |
| 296 | 0.5 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +3 more |  |
| 296 | 75.02 | FLAGGED (derived) |  | Derived: 95,683 / 127,548 = 75.02% (model_2_classification_0_5.csv); printed by 08_models.R. |
| 296 | 95,683 | FLAGGED (derived) |  | Derived: 89,924 + 5,759 correctly classified rows (model_2_classification_0_5.csv); printed by 08_models.R. |
| 296 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
| 296 | 73.40 | FLAGGED (derived) | table_04_third_party_share.csv | Derived: 93,625 / 127,548 = 73.40% (customer-owned share; counts in model_2_classification_0_5.csv and table_04). |
| 296 | 93,625 | match | model_2_classification_0_5.csv; table_03_system_size_spread.csv; table_04_third_party_share.csv; +1 more |  |
| 296 | 127,548 | match | model_2_classification_0_5.csv; model_fit_stats.csv; model_scenarios.csv; +7 more |  |
