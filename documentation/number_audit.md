# Number audit for report/static/main.tex

Written by scripts/10_number_audit.R on 2026-12-18 13:26 EST. Every number in the body of report/static/main.tex is listed with the saved output(s) that contain it.

**Rule.** A number matches when a value in a source file, rounded to the decimals shown, equals it (proportions are also compared as percents). Whole numbers that match only after rounding to the nearest 10, 100 or 1,000 are marked "rounded". A match shows the value exists in a saved output; it does not prove it is the value the sentence refers to, so numbers computed from saved outputs (ratios, sums, and values the analyst's sentences round) are marked "derived (sourced)" and cite output/tables/report_derived_numbers.csv, which records the exact value, formula and source. Anything else is FLAGGED. Sources: all CSVs in output/tables, plus wrangling_log.md, codebook.md, cleaning_plan.md, data_provenance.md and raw_files_manifest.csv.

## Summary

| Status | Count |
|---|---|
| derived (sourced) | 20 |
| match | 371 |
| **Total checked** | **391** |

Flagged: 0. Each flagged number is listed below with an explanation where it is derived from saved outputs.

## Flagged numbers

| Line | Number | Note |
|---|---|---|
| | none | |

## All numbers

| Line | Number | Status | Found in | Note |
|---|---|---|---|---|
| 31 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 32 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 34 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +31 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 35 | 314 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_fig08_bins.csv |  |
| 35 | 370 | match | model_2_tpo_lpm_coefficients.csv; model_fig07_bins.csv; model_fig08_bins.csv; +1 more |  |
| 36 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +31 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 37 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 51 | 250 | match | model_2_tpo_lpm_coefficients.csv; table_12_by_zip_and_period.csv |  |
| 58 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 58 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 58 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 60 | 28 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; +6 more | Derived (report_derived_numbers.csv): (after median - before median) / before median x 100, cost per watt AC = 27.73 from table_06_cost_per_watt_ac_by_period.csv (n = NA); the report shows 28%. |
| 60 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 60 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; table_06_cost_per_watt_ac_by_period.csv; +1 more |  |
| 60 | 19.9 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 60 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +1 more |  |
| 69 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 69 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 69 | 2021 | match | check_7a_third_party_share_by_installer.csv; report_derived_numbers.csv; table_08_cost_per_watt_ac_by_month.csv; +5 more |  |
| 69 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 69 | 50 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_fig07_bins.csv; model_fig08_bins.csv; +8 more |  |
| 71 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +31 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 71 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 71 | 2021 | match | check_7a_third_party_share_by_installer.csv; report_derived_numbers.csv; table_08_cost_per_watt_ac_by_month.csv; +5 more |  |
| 71 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 71 | 50 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_fig07_bins.csv; model_fig08_bins.csv; +8 more |  |
| 73 | 2021 | match | check_7a_third_party_share_by_installer.csv; report_derived_numbers.csv; table_08_cost_per_watt_ac_by_month.csv; +5 more |  |
| 73 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 73 | 50 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_fig07_bins.csv; model_fig08_bins.csv; +8 more |  |
| 78 | 31 | match | check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; model_fig07_bins.csv; +5 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 78 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 78 | 414,578 | match | wrangling_log.md; cleaning_plan.md; data_provenance.md |  |
| 78 | 122 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; model_fig07_bins.csv; +6 more |  |
| 84 | 2016 | match | data_provenance.md |  |
| 89 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 89 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 89 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 89 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 89 | 127,548 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +11 more |  |
| 89 | 11 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 89 | 90,477 | match | check_m_missing_values_where.csv; model_equations.csv; model_fit_stats.csv; +9 more |  |
| 89 | 17 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 99 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 99 | 414,578 | match | wrangling_log.md; cleaning_plan.md; data_provenance.md |  |
| 100 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 100 | 2021 | match | check_7a_third_party_share_by_installer.csv; report_derived_numbers.csv; table_08_cost_per_watt_ac_by_month.csv; +5 more |  |
| 100 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 100 | 128,669 | match | wrangling_log.md; cleaning_plan.md |  |
| 101 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 101 | 100 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +30 more |  |
| 101 | 74 | match | model_fig07_bins.csv; model_fig08_bins.csv; table_12_by_zip_and_period.csv; +4 more |  |
| 101 | 128,669 | match | wrangling_log.md; cleaning_plan.md |  |
| 102 | 4 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +22 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 102 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 102 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 102 | 53 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_fig07_bins.csv; +7 more |  |
| 102 | 128,669 | match | wrangling_log.md; cleaning_plan.md |  |
| 103 | 5 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_effect.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 103 | 50 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_fig07_bins.csv; model_fig08_bins.csv; +8 more |  |
| 103 | 128,490 | match | wrangling_log.md |  |
| 104 | 6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +20 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 104 | 127,548 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +11 more |  |
| 105 | 18 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 105 | 127,548 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +11 more |  |
| 106 | 19 | match | check_m_missing_values_effect.csv; check_m_missing_values_where.csv; model_2_tpo_lpm_coefficients.csv; +8 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 106 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 106 | 15 | match | check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +9 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 106 | 1,862 | match | check_m_missing_values_where.csv; wrangling_log.md; codebook.md; +1 more |  |
| 106 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 106 | 959 | match | check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; wrangling_log.md; +2 more |  |
| 106 | 15 | match | check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +9 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 106 | 127,548 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +11 more |  |
| 114 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 114 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 118 | 5 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_effect.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 118 | 6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +20 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 118 | 7 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +15 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 122 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 122 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 122 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 122 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 126 | 24,000 | match | check_m_missing_values_effect.csv; table_05_total_system_cost_by_period.csv |  |
| 126 | 70,767 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +2 more |  |
| 126 | 30,000 | match | check_m_missing_values_effect.csv; model_1_total_system_cost_coefficients.csv; table_05_total_system_cost_by_period.csv |  |
| 126 | 19,710 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +2 more |  |
| 127 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 127 | 70,767 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +2 more |  |
| 127 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; table_06_cost_per_watt_ac_by_period.csv; +1 more |  |
| 127 | 19,710 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +2 more |  |
| 128 | 19.89 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv |  |
| 128 | 91,056 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +2 more |  |
| 128 | 43.32 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv |  |
| 128 | 36,492 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +2 more |  |
| 135 | 25,333 | match | table_01_total_system_cost_spread.csv |  |
| 135 | 17,000 | derived (sourced) | model_fig07_bins.csv; model_fig08_bins.csv; report_derived_numbers.csv | Derived (report_derived_numbers.csv): 25th percentile of customer-owned total system cost = 17,213 from table_01_total_system_cost_spread.csv (n = 90,477); the report shows $17,000. |
| 135 | 36,000 | match | check_7a_third_party_share_by_installer.csv; table_01_total_system_cost_spread.csv |  |
| 136 | 4.61 | match | table_02_cost_per_watt_ac_spread.csv; table_08_cost_per_watt_ac_by_month.csv; table_12_by_zip_and_period.csv; +1 more |  |
| 136 | 3.77 | match | model_1_total_system_cost_coefficients.csv; table_02_cost_per_watt_ac_spread.csv; codebook.md |  |
| 136 | 5.82 | match | model_2_tpo_lpm_coefficients.csv; table_02_cost_per_watt_ac_spread.csv; table_12_by_zip_and_period.csv; +1 more |  |
| 137 | 5.04 | match | table_03_system_size_spread.csv |  |
| 137 | 3.6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +5 more |  |
| 137 | 7.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 138 | 26.6 | match | model_check_mean_probability.csv; table_04_third_party_share.csv; table_12_by_zip_and_period.csv |  |
| 139 | 24,000 | match | check_m_missing_values_effect.csv; table_05_total_system_cost_by_period.csv |  |
| 139 | 30,000 | match | check_m_missing_values_effect.csv; model_1_total_system_cost_coefficients.csv; table_05_total_system_cost_by_period.csv |  |
| 139 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 139 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 140 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 140 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; table_06_cost_per_watt_ac_by_period.csv; +1 more |  |
| 140 | 28 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; +6 more | Derived (report_derived_numbers.csv): (after median - before median) / before median x 100, cost per watt AC = 27.73 from table_06_cost_per_watt_ac_by_period.csv (n = NA); the report shows 28%. |
| 141 | 19.9 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 141 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +1 more |  |
| 141 | 23.4 | match | check_7a_third_party_share_by_installer.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +2 more |  |
| 142 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 142 | 6.00 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_where.csv; model_expectations_vs_estimates.csv; +10 more | Derived (report_derived_numbers.csv): median cost per watt AC, August 2023 (fourth full month after the cutoff) = 5.99 from table_08_cost_per_watt_ac_by_month.csv (n = 326); the report shows $6.00. |
| 143 | 3,000 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; model_fig07_bins.csv; model_fig08_bins.csv; +4 more | Derived (report_derived_numbers.csv): mean monthly applications, Sep 2021 to Dec 2022 (16 months; range 2,046 to 3,665) = 2,941 from table_09_third_party_share_by_month.csv (n = 47,053); the report shows around 3,000 per month. |
| 143 | 18,028 | match | table_09_third_party_share_by_month.csv |  |
| 143 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 143 | 140 | match | model_fig07_bins.csv; model_scenarios.csv; table_09_third_party_share_by_month.csv; +1 more |  |
| 143 | 59 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +6 more |  |
| 143 | 2024 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; cleaning_plan.md |  |
| 143 | 25 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_expectations_vs_estimates.csv; +8 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 143 | 2025 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; cleaning_plan.md |  |
| 143 | 45 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; model_fig07_bins.csv; +6 more |  |
| 143 | 48 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +8 more |  |
| 143 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 144 | 4.4 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +5 more |  |
| 144 | 5.4 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; model_1_total_system_cost_coefficients.csv; +5 more |  |
| 144 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 145 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 145 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 145 | 4 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +22 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 145 | 6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +20 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 145 | 21,888 | match | table_11_total_system_cost_by_size_band_period.csv |  |
| 145 | 30,325 | match | table_11_total_system_cost_by_size_band_period.csv |  |
| 146 | 89 | match | model_fig07_bins.csv; report_derived_numbers.csv; table_09_third_party_share_by_month.csv; +1 more |  |
| 146 | 3.6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +5 more |  |
| 146 | 92128 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 146 | 37 | match | model_1_total_system_cost_coefficients.csv; model_fig07_bins.csv; model_fig08_bins.csv; +3 more |  |
| 146 | 7 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +15 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 146 | 92067 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 153 | 127,548 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +11 more |  |
| 158 | 127,548 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +11 more |  |
| 163 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 163 | 12 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 163 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 163 | 90,190 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): before rows + after rows in the 12 size bands with 30+ rows in both periods = 90,190 from check_6a_cost_per_watt_by_size_band_period.csv (n = 90,190); the report shows 90,190. |
| 168 | 127,548 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +11 more |  |
| 173 | 89 | match | model_fig07_bins.csv; report_derived_numbers.csv; table_09_third_party_share_by_month.csv; +1 more |  |
| 173 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 173 | 125,522 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): before rows + after rows in the 89 ZIP codes without a fewer-than-30 flag = 125,522 from table_12_by_zip_and_period.csv (n = 125,522); the report shows 125,522. |
| 178 | 127,548 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +11 more |  |
| 178 | 90,477 | match | check_m_missing_values_where.csv; model_equations.csv; model_fit_stats.csv; +9 more |  |
| 183 | 6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +20 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 183 | 7 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +15 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 183 | 12 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 183 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 183 | 0.59 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +2 more |  |
| 183 | 1.70 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_2_tpo_lpm_coefficients.csv; table_12_by_zip_and_period.csv |  |
| 183 | 23.43 | match | check_7a_within_between_decomposition.csv; table_07_third_party_share_by_period.csv |  |
| 183 | 10 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7a_within_between_decomposition.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 183 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 183 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 183 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 187 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 187 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 187 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 187 | 942 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; codebook.md; +1 more |  |
| 193 | 70,767 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +2 more |  |
| 193 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 193 | 91,056 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +2 more |  |
| 193 | 19.89 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv |  |
| 194 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 194 | 45,641 | match | check_6c_cost_per_watt_before_without_rush.csv |  |
| 194 | 4.42 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_08_cost_per_watt_ac_by_month.csv; +1 more |  |
| 194 | 59,423 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 194 | 21.63 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 195 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 195 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 195 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 195 | 25,126 | match | check_6c_cost_per_watt_before_without_rush.csv |  |
| 195 | 4.37 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; table_08_cost_per_watt_ac_by_month.csv; +1 more |  |
| 195 | 31,633 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 195 | 16.63 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 196 | 19,710 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +2 more |  |
| 196 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; table_06_cost_per_watt_ac_by_period.csv; +1 more |  |
| 196 | 36,492 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +2 more |  |
| 196 | 43.32 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv |  |
| 197 | 942 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; codebook.md; +1 more |  |
| 197 | 37,434 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 197 | 42.23 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 204 | 11 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 204 | 91,056 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +2 more |  |
| 204 | 36,492 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +2 more |  |
| 210 | 12.22 | match | check_7a_within_between_decomposition.csv |  |
| 210 | 52.17 | match | check_7a_within_between_decomposition.csv |  |
| 211 | 10.36 | match | check_7a_within_between_decomposition.csv |  |
| 211 | 44.20 | match | check_7a_within_between_decomposition.csv |  |
| 212 | 0.85 | match | check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 212 | 3.64 | match | check_7a_within_between_decomposition.csv; table_12_by_zip_and_period.csv |  |
| 213 | 23.43 | match | check_7a_within_between_decomposition.csv; table_07_third_party_share_by_period.csv |  |
| 213 | 100.00 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +30 more |  |
| 220 | 12 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 220 | 0.59 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +2 more |  |
| 220 | 1.70 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_2_tpo_lpm_coefficients.csv; table_12_by_zip_and_period.csv |  |
| 221 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 221 | 4.42 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_08_cost_per_watt_ac_by_month.csv; +1 more |  |
| 222 | 21.6 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 222 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +1 more |  |
| 222 | 42.2 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 223 | 52 | match | check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more |  |
| 223 | 44 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; check_m_missing_values_where.csv; +7 more |  |
| 229 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 229 | 90,477 | match | check_m_missing_values_where.csv; model_equations.csv; model_fit_stats.csv; +9 more |  |
| 229 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 229 | 127,548 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +11 more |  |
| 229 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 229 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 229 | 164 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; model_fig09_bins.csv; +2 more |  |
| 229 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 229 | 11 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 229 | 153 | match | model_2_tpo_lpm_coefficients.csv; model_expectations_vs_estimates.csv; model_fig08_bins.csv; +2 more |  |
| 229 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 229 | 91901 | match | model_equations.csv; model_expectations_vs_estimates.csv; model_fit_stats.csv; +2 more |  |
| 233 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 233 | 1,769.48 | match | model_1_total_system_cost_coefficients.csv; model_check_worked_prediction.csv; model_equations.csv |  |
| 233 | 4,280.01 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv; model_expectations_vs_estimates.csv |  |
| 233 | 6,668.00 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv; model_expectations_vs_estimates.csv |  |
| 234 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 234 | 0.2306 | match | model_2_tpo_lpm_coefficients.csv; model_check_worked_prediction.csv; model_equations.csv |  |
| 234 | 0.0116 | match | model_equations.csv |  |
| 234 | 0.2146 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv |  |
| 236 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 236 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 236 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 236 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +31 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 236 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +31 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 236 | 91901 | match | model_equations.csv; model_expectations_vs_estimates.csv; model_fit_stats.csv; +2 more |  |
| 236 | 101 | match | model_equations.csv; model_fig07_bins.csv; model_fig08_bins.csv; +1 more |  |
| 236 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 236 | 104 | match | model_equations.csv; model_fig07_bins.csv; model_fig08_bins.csv; +1 more |  |
| 236 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 238 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 243 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 243 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 243 | 0.01 | match | check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +3 more |  |
| 243 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 249 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 249 | 4,280.01 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv; model_expectations_vs_estimates.csv |  |
| 249 | 12.90 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; table_12_by_zip_and_period.csv |  |
| 249 | 45.28 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv |  |
| 250 | 6,668.00 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv; model_expectations_vs_estimates.csv |  |
| 250 | 97.00 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; +3 more |  |
| 250 | 112.07 | derived (sourced) | model_expectations_vs_estimates.csv; report_derived_numbers.csv | Derived (report_derived_numbers.csv): Model 1 after_cutoff robust (HC1) standard error, unrounded = 112.0654 from scripts/08_models.R (model fit) (n = 90,477); the report shows 112.07. |
| 251 | 1,769.48 | match | model_1_total_system_cost_coefficients.csv; model_check_worked_prediction.csv; model_equations.csv |  |
| 251 | 497.41 | match | model_1_total_system_cost_coefficients.csv |  |
| 251 | 714.03 | match | model_1_total_system_cost_coefficients.csv |  |
| 253 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 253 | -0.01162 | match | model_2_tpo_lpm_coefficients.csv |  |
| 253 | 0.00038 | match | model_2_tpo_lpm_coefficients.csv |  |
| 253 | 0.00036 | match | model_2_tpo_lpm_coefficients.csv |  |
| 254 | 0.21455 | match | model_2_tpo_lpm_coefficients.csv |  |
| 254 | 0.00259 | match | model_2_tpo_lpm_coefficients.csv |  |
| 254 | 0.00284 | match | model_2_tpo_lpm_coefficients.csv |  |
| 255 | 0.23059 | match | model_2_tpo_lpm_coefficients.csv |  |
| 255 | 0.01504 | match | model_2_tpo_lpm_coefficients.csv |  |
| 255 | 0.01403 | match | model_2_tpo_lpm_coefficients.csv |  |
| 268 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 268 | 90,477 | match | check_m_missing_values_where.csv; model_equations.csv; model_fit_stats.csv; +9 more |  |
| 268 | 104 | match | model_equations.csv; model_fig07_bins.csv; model_fig08_bins.csv; +1 more |  |
| 268 | 0.5914 | match | model_fit_stats.csv |  |
| 268 | 0.5909 | match | model_fit_stats.csv |  |
| 268 | 11,952.9 | match | model_fit_stats.csv |  |
| 269 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 269 | 127,548 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +11 more |  |
| 269 | 107 | match | model_1_total_system_cost_coefficients.csv; model_fig08_bins.csv; model_fit_stats.csv; +1 more |  |
| 269 | 0.1227 | match | model_fit_stats.csv |  |
| 269 | 0.1220 | match | model_fit_stats.csv |  |
| 269 | 0.4139 | match | model_fit_stats.csv |  |
| 274 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 274 | 0.5 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +5 more |  |
| 274 | 95,683 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): correctly classified rows at 0.5: customer-owned predicted 0 + third-party predicted 1 = 95,683 from model_2_classification_0_5.csv (n = 127,548); the report shows 95,683. |
| 274 | 127,548 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +11 more |  |
| 274 | 75.02 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): correctly classified rows / all rows x 100 = 75.02 from model_2_classification_0_5.csv (n = 127,548); the report shows 75.02%. |
| 274 | 5,759 | match | model_2_classification_0_5.csv |  |
| 274 | 33,923 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +3 more |  |
| 274 | 1,455 | match | model_2_fitted_range.csv |  |
| 274 | 1.14 | match | model_1_total_system_cost_coefficients.csv; model_2_fitted_range.csv |  |
| 274 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +31 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 274 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 278 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 278 | 0.5 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +5 more |  |
| 278 | 127,548 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +11 more |  |
| 284 | 89,924 | match | model_2_classification_0_5.csv |  |
| 284 | 3,701 | match | model_2_classification_0_5.csv |  |
| 284 | 93,625 | match | model_2_classification_0_5.csv; table_03_system_size_spread.csv; table_04_third_party_share.csv; +1 more |  |
| 285 | 28,164 | match | model_2_classification_0_5.csv |  |
| 285 | 5,759 | match | model_2_classification_0_5.csv |  |
| 285 | 33,923 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +3 more |  |
| 286 | 118,088 | match | model_2_classification_0_5.csv |  |
| 286 | 9,460 | match | model_2_classification_0_5.csv |  |
| 286 | 127,548 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +11 more |  |
| 295 | 95 | match | model_2_tpo_lpm_coefficients.csv; model_fig07_bins.csv; model_fig08_bins.csv; +2 more |  |
| 295 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 299 | 95 | match | model_2_tpo_lpm_coefficients.csv; model_fig07_bins.csv; model_fig08_bins.csv; +2 more |  |
| 301 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 301 | 5 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_effect.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 301 | 92128 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 301 | 30,976 | match | model_scenarios.csv |  |
| 301 | 7,529 | match | model_scenarios.csv |  |
| 301 | 54,424 | match | model_scenarios.csv |  |
| 301 | 6.20 | match | model_scenarios.csv; table_08_cost_per_watt_ac_by_month.csv |  |
| 301 | 0.3903 | match | model_scenarios.csv |  |
| 302 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 302 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 302 | 92104 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 302 | 14,847 | match | model_scenarios.csv |  |
| 302 | -8,608 | match | model_scenarios.csv |  |
| 302 | 38,301 | match | model_scenarios.csv |  |
| 302 | 4.95 | match | model_scenarios.csv |  |
| 302 | 0.1149 | match | model_scenarios.csv |  |
| 303 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 303 | 10 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7a_within_between_decomposition.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 303 | 92067 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 303 | 59,434 | match | model_scenarios.csv |  |
| 303 | 35,975 | match | model_scenarios.csv |  |
| 303 | 82,893 | match | model_scenarios.csv |  |
| 303 | 5.94 | match | model_scenarios.csv |  |
| 303 | 0.2334 | match | model_scenarios.csv |  |
| 308 | 2,000 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_expectations_vs_estimates.csv; +2 more |  |
| 308 | 2,000 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_expectations_vs_estimates.csv; +2 more |  |
| 308 | 90,477 | match | check_m_missing_values_where.csv; model_equations.csv; model_fit_stats.csv; +9 more |  |
| 308 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 312 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 312 | 82,002 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): rows in the Figure 7 bins with at least 30 rows = 82,002 from model_fig07_bins.csv (n = 90,477); the report shows 82,002 of 90,477 rows shown. |
| 312 | 90,477 | match | check_m_missing_values_where.csv; model_equations.csv; model_fit_stats.csv; +9 more |  |
| 317 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 322 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 322 | 127,363 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): rows in the Figure 9 bins with at least 30 rows = 127,363 from model_fig09_bins.csv (n = 127,548); the report shows 127,363 of 127,548 rows shown. |
| 322 | 127,548 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +11 more |  |
| 325 | 43,938.03 | match | model_check_worked_prediction.csv |  |
| 325 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 325 | 0.1614 | match | model_check_worked_prediction.csv |  |
| 325 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 325 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 325 | 0.265963 | match | model_check_mean_probability.csv |  |
| 325 | 0.265963 | match | model_check_mean_probability.csv |  |
| 325 | 33,923 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +3 more |  |
| 325 | 127,548 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +11 more |  |
| 331 | 4,280 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv; model_expectations_vs_estimates.csv |  |
| 331 | 4,000 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_expectations_vs_estimates.csv; model_fig07_bins.csv; +5 more |  |
| 331 | 5,000 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_expectations_vs_estimates.csv; model_fig07_bins.csv; +7 more |  |
| 332 | 6,668 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv; model_expectations_vs_estimates.csv |  |
| 332 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 333 | 21.5 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_equations.csv; +1 more |  |
| 334 | 11,953 | match | model_fit_stats.csv |  |
| 334 | 17 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +11 more | Derived (report_derived_numbers.csv): third-party rows predicted third-party / all third-party rows x 100 = 16.98 from model_2_classification_0_5.csv (n = 33,923); the report shows 17%. |
| 335 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 335 | 39 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_fig07_bins.csv; model_fig08_bins.csv; +5 more |  |
| 335 | 23 | match | check_7a_third_party_share_by_installer.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +10 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 335 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 335 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +33 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 335 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 336 | 95 | match | model_2_tpo_lpm_coefficients.csv; model_fig07_bins.csv; model_fig08_bins.csv; +2 more |  |
| 336 | 23,500 | derived (sourced) | report_derived_numbers.csv; table_12_by_zip_and_period.csv | Derived (report_derived_numbers.csv): mean half-width of the three scenario 95% prediction intervals (23,448, 23,454, 23,459) = 23,454 from model_scenarios.csv (n = 90,477); the report shows roughly $23,500. |
| 342 | 28 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; +6 more | Derived (report_derived_numbers.csv): (after median - before median) / before median x 100, cost per watt AC = 27.73 from table_06_cost_per_watt_ac_by_period.csv (n = NA); the report shows 28%. |
| 342 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 342 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; table_06_cost_per_watt_ac_by_period.csv; +1 more |  |
| 342 | 19.9 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 342 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +1 more |  |
| 344 | 52 | match | check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more |  |
| 344 | 44 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; check_m_missing_values_where.csv; +7 more |  |
| 353 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 359 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 359 | 95 | match | model_2_tpo_lpm_coefficients.csv; model_fig07_bins.csv; model_fig08_bins.csv; +2 more |  |
| 359 | -8,608 | match | model_scenarios.csv |  |
| 360 | 3.5 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +2 more | Derived (report_derived_numbers.csv): Model 1 size coefficient: robust SE / usual SE = 3.51 from model_1_total_system_cost_coefficients.csv (n = 90,477); the report shows about 3.5x. |
| 360 | 45.28 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv |  |
| 360 | 12.90 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; table_12_by_zip_and_period.csv |  |
| 361 | 1,455 | match | model_2_fitted_range.csv |  |
| 361 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +31 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 361 | 1.14 | match | model_1_total_system_cost_coefficients.csv; model_2_fitted_range.csv |  |
| 361 | -0.4398 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): minimum Model 2 fitted value = -0.4398 from scripts/08_models.R (model fit) (n = 127,548); the report shows -0.4398. |
| 362 | 0.5 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +5 more |  |
| 362 | 75.02 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): correctly classified rows / all rows x 100 = 75.02 from model_2_classification_0_5.csv (n = 127,548); the report shows 75.02%. |
| 362 | 95,683 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): correctly classified rows at 0.5: customer-owned predicted 0 + third-party predicted 1 = 95,683 from model_2_classification_0_5.csv (n = 127,548); the report shows 95,683. |
| 362 | 127,548 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +11 more |  |
| 362 | 73.40 | derived (sourced) | report_derived_numbers.csv; table_04_third_party_share.csv | Derived (report_derived_numbers.csv): customer-owned rows / all rows x 100 (accuracy of always predicting customer-owned) = 73.4 from model_2_classification_0_5.csv (n = 127,548); the report shows 73.40%. |
| 362 | 93,625 | match | model_2_classification_0_5.csv; table_03_system_size_spread.csv; table_04_third_party_share.csv; +1 more |  |
| 362 | 127,548 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +11 more |  |
| 368 | 381 | match | model_fig07_bins.csv; model_fig08_bins.csv |  |
