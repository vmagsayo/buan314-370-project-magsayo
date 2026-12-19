# Number audit for report/static/main.tex

Written by scripts/10_number_audit.R on 2026-12-18 22:44 EST. Every number in the body of report/static/main.tex is listed with the saved output(s) that contain it.

**Rule.** A number matches when a value in a source file, rounded to the decimals shown, equals it (proportions are also compared as percents). Whole numbers that match only after rounding to the nearest 10, 100 or 1,000 are marked "rounded". A match shows the value exists in a saved output; it does not prove it is the value the sentence refers to, so numbers computed from saved outputs (ratios, sums, and values the analyst's sentences round) are marked "derived (sourced)" and cite output/tables/report_derived_numbers.csv, which records the exact value, formula and source. Anything else is FLAGGED. Sources: all CSVs in output/tables, plus wrangling_log.md, codebook.md, cleaning_plan.md, data_provenance.md and raw_files_manifest.csv.

## Summary

| Status | Count |
|---|---|
| derived (sourced) | 23 |
| match | 390 |
| **Total checked** | **413** |

Flagged: 0. Each flagged number is listed below with an explanation where it is derived from saved outputs.

## Flagged numbers

| Line | Number | Note |
|---|---|---|
| | none | |

## All numbers

| Line | Number | Status | Found in | Note |
|---|---|---|---|---|
| 33 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 34 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 36 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +32 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 37 | 314 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_fig08_bins.csv |  |
| 37 | 370 | match | model_2_tpo_lpm_coefficients.csv; model_fig07_bins.csv; model_fig08_bins.csv; +1 more |  |
| 38 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +32 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 39 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 41 | 0.7 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; +4 more |  |
| 53 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 53 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 53 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 53 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 53 | 28 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; +5 more | Derived (report_derived_numbers.csv): (after median - before median) / before median x 100, cost per watt AC = 27.73 from table_06_cost_per_watt_ac_by_period.csv (n = NA); the report shows 28%. |
| 53 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 53 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; table_06_cost_per_watt_ac_by_period.csv; +1 more |  |
| 53 | 19.9 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 53 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +1 more |  |
| 53 | 12 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 53 | 6,668 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv; model_expectations_vs_estimates.csv |  |
| 53 | 21.5 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_equations.csv; +1 more |  |
| 53 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 60 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 60 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 60 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 62 | 28 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; +5 more | Derived (report_derived_numbers.csv): (after median - before median) / before median x 100, cost per watt AC = 27.73 from table_06_cost_per_watt_ac_by_period.csv (n = NA); the report shows 28%. |
| 62 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 62 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; table_06_cost_per_watt_ac_by_period.csv; +1 more |  |
| 62 | 19.9 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 62 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +1 more |  |
| 64 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 64 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 71 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 71 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 71 | 2021 | match | check_7a_third_party_share_by_installer.csv; report_derived_numbers.csv; table_08_cost_per_watt_ac_by_month.csv; +5 more |  |
| 71 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 71 | 50 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_fig07_bins.csv; model_fig08_bins.csv; +8 more |  |
| 73 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +32 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 73 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 73 | 2021 | match | check_7a_third_party_share_by_installer.csv; report_derived_numbers.csv; table_08_cost_per_watt_ac_by_month.csv; +5 more |  |
| 73 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 73 | 50 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_fig07_bins.csv; model_fig08_bins.csv; +8 more |  |
| 75 | 2021 | match | check_7a_third_party_share_by_installer.csv; report_derived_numbers.csv; table_08_cost_per_watt_ac_by_month.csv; +5 more |  |
| 75 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 75 | 50 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_fig07_bins.csv; model_fig08_bins.csv; +8 more |  |
| 80 | 31 | match | check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; model_fig07_bins.csv; +5 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 80 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 80 | 414,578 | match | wrangling_log.md; cleaning_plan.md; data_provenance.md |  |
| 80 | 122 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; model_fig07_bins.csv; +6 more |  |
| 82 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 82 | 127,467 | match | check_s_application_status.csv; data_provenance.md |  |
| 82 | 73 | match | check_7a_third_party_share_by_installer.csv; check_s_application_status.csv; model_1_total_system_cost_coefficients.csv; +6 more |  |
| 82 | 8 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_s_application_status.csv; +12 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 88 | 2016 | match | data_provenance.md |  |
| 93 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 93 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 93 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 93 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 93 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 93 | 11 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 93 | 90,477 | match | check_m_missing_values_where.csv; model_equations.csv; model_fit_stats.csv; +9 more |  |
| 93 | 17 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 103 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 103 | 414,578 | match | wrangling_log.md; cleaning_plan.md; data_provenance.md |  |
| 104 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 104 | 2021 | match | check_7a_third_party_share_by_installer.csv; report_derived_numbers.csv; table_08_cost_per_watt_ac_by_month.csv; +5 more |  |
| 104 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 104 | 128,669 | match | wrangling_log.md; cleaning_plan.md |  |
| 105 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 105 | 100 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +31 more |  |
| 105 | 74 | match | model_fig07_bins.csv; model_fig08_bins.csv; table_12_by_zip_and_period.csv; +4 more |  |
| 105 | 128,669 | match | wrangling_log.md; cleaning_plan.md |  |
| 106 | 4 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +22 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 106 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 106 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 106 | 53 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_fig07_bins.csv; +7 more |  |
| 106 | 128,669 | match | wrangling_log.md; cleaning_plan.md |  |
| 107 | 5 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_effect.csv; +19 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 107 | 50 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_fig07_bins.csv; model_fig08_bins.csv; +8 more |  |
| 107 | 128,490 | match | wrangling_log.md |  |
| 108 | 6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +20 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 108 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 109 | 18 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 109 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 110 | 19 | match | check_m_missing_values_effect.csv; check_m_missing_values_where.csv; model_2_tpo_lpm_coefficients.csv; +8 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 110 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 110 | 15 | match | check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +9 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 110 | 1,862 | match | check_m_missing_values_where.csv; wrangling_log.md; codebook.md; +1 more |  |
| 110 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 110 | 959 | match | check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; wrangling_log.md; +2 more |  |
| 110 | 15 | match | check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +9 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 110 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 118 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 118 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 122 | 5 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_effect.csv; +19 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 122 | 6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +20 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 122 | 7 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +15 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 126 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 126 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 126 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 126 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 130 | 24,000 | match | check_m_missing_values_effect.csv; table_05_total_system_cost_by_period.csv |  |
| 130 | 70,767 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +2 more |  |
| 130 | 30,000 | match | check_m_missing_values_effect.csv; model_1_total_system_cost_coefficients.csv; table_05_total_system_cost_by_period.csv |  |
| 130 | 19,710 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +2 more |  |
| 131 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 131 | 70,767 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +2 more |  |
| 131 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; table_06_cost_per_watt_ac_by_period.csv; +1 more |  |
| 131 | 19,710 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +2 more |  |
| 132 | 19.89 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv |  |
| 132 | 91,056 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +2 more |  |
| 132 | 43.32 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv |  |
| 132 | 36,492 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +2 more |  |
| 139 | 25,333 | match | table_01_total_system_cost_spread.csv |  |
| 139 | 17,000 | derived (sourced) | model_fig07_bins.csv; model_fig08_bins.csv; report_derived_numbers.csv | Derived (report_derived_numbers.csv): 25th percentile of customer-owned total system cost = 17,213 from table_01_total_system_cost_spread.csv (n = 90,477); the report shows $17,000. |
| 139 | 36,000 | match | check_7a_third_party_share_by_installer.csv; table_01_total_system_cost_spread.csv |  |
| 140 | 4.61 | match | table_02_cost_per_watt_ac_spread.csv; table_08_cost_per_watt_ac_by_month.csv; table_12_by_zip_and_period.csv; +1 more |  |
| 140 | 3.77 | match | model_1_total_system_cost_coefficients.csv; table_02_cost_per_watt_ac_spread.csv; codebook.md |  |
| 140 | 5.82 | match | model_2_tpo_lpm_coefficients.csv; table_02_cost_per_watt_ac_spread.csv; table_12_by_zip_and_period.csv; +1 more |  |
| 141 | 5.04 | match | table_03_system_size_spread.csv |  |
| 141 | 3.6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +5 more |  |
| 141 | 7.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 142 | 26.6 | match | model_check_mean_probability.csv; table_04_third_party_share.csv; table_12_by_zip_and_period.csv |  |
| 143 | 24,000 | match | check_m_missing_values_effect.csv; table_05_total_system_cost_by_period.csv |  |
| 143 | 30,000 | match | check_m_missing_values_effect.csv; model_1_total_system_cost_coefficients.csv; table_05_total_system_cost_by_period.csv |  |
| 143 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 143 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 144 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 144 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; table_06_cost_per_watt_ac_by_period.csv; +1 more |  |
| 144 | 28 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; +5 more | Derived (report_derived_numbers.csv): (after median - before median) / before median x 100, cost per watt AC = 27.73 from table_06_cost_per_watt_ac_by_period.csv (n = NA); the report shows 28%. |
| 145 | 19.9 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 145 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +1 more |  |
| 145 | 23.4 | match | check_7a_third_party_share_by_installer.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +2 more |  |
| 146 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 146 | 6.00 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_where.csv; model_expectations_vs_estimates.csv; +10 more | Derived (report_derived_numbers.csv): median cost per watt AC, August 2023 (fourth full month after the cutoff) = 5.99 from table_08_cost_per_watt_ac_by_month.csv (n = 326); the report shows $6.00. |
| 147 | 3,000 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; model_fig07_bins.csv; model_fig08_bins.csv; +4 more | Derived (report_derived_numbers.csv): mean monthly applications, Sep 2021 to Dec 2022 (16 months; range 2,046 to 3,665) = 2,941 from table_09_third_party_share_by_month.csv (n = 47,053); the report shows around 3,000 per month. |
| 147 | 18,028 | match | table_09_third_party_share_by_month.csv |  |
| 147 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 147 | 140 | match | model_fig07_bins.csv; model_scenarios.csv; table_09_third_party_share_by_month.csv; +1 more |  |
| 147 | 59 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +7 more |  |
| 147 | 2024 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; cleaning_plan.md |  |
| 147 | 25 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_expectations_vs_estimates.csv; +8 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 147 | 2025 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; cleaning_plan.md |  |
| 147 | 45 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; model_fig07_bins.csv; +6 more |  |
| 147 | 48 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +8 more |  |
| 147 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 148 | 4.4 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +5 more |  |
| 148 | 5.4 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; model_1_total_system_cost_coefficients.csv; +5 more |  |
| 148 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 149 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 149 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 149 | 4 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +22 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 149 | 6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +20 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 149 | 21,888 | match | table_11_total_system_cost_by_size_band_period.csv |  |
| 149 | 30,325 | match | table_11_total_system_cost_by_size_band_period.csv |  |
| 150 | 89 | match | model_fig07_bins.csv; report_derived_numbers.csv; table_09_third_party_share_by_month.csv; +1 more |  |
| 150 | 3.6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +5 more |  |
| 150 | 92128 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 150 | 37 | match | model_1_total_system_cost_coefficients.csv; model_fig07_bins.csv; model_fig08_bins.csv; +3 more |  |
| 150 | 7 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +15 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 150 | 92067 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 157 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 162 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 167 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 167 | 12 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 167 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 167 | 90,190 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): before rows + after rows in the 12 size bands with 30+ rows in both periods = 90,190 from check_6a_cost_per_watt_by_size_band_period.csv (n = 90,190); the report shows 90,190. |
| 172 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 177 | 89 | match | model_fig07_bins.csv; report_derived_numbers.csv; table_09_third_party_share_by_month.csv; +1 more |  |
| 177 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 177 | 125,522 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): before rows + after rows in the 89 ZIP codes without a fewer-than-30 flag = 125,522 from table_12_by_zip_and_period.csv (n = 125,522); the report shows 125,522. |
| 182 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 182 | 90,477 | match | check_m_missing_values_where.csv; model_equations.csv; model_fit_stats.csv; +9 more |  |
| 187 | 6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +20 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 187 | 7 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +15 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 187 | 12 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 187 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 187 | 0.59 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +2 more |  |
| 187 | 1.70 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_2_tpo_lpm_coefficients.csv; table_12_by_zip_and_period.csv |  |
| 187 | 23.43 | match | check_7a_within_between_decomposition.csv; table_07_third_party_share_by_period.csv |  |
| 187 | 10 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7a_within_between_decomposition.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 187 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 187 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 187 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 191 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 191 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 191 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 191 | 942 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; codebook.md; +1 more |  |
| 197 | 70,767 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +2 more |  |
| 197 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 197 | 91,056 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +2 more |  |
| 197 | 19.89 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv |  |
| 198 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 198 | 45,641 | match | check_6c_cost_per_watt_before_without_rush.csv |  |
| 198 | 4.42 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_08_cost_per_watt_ac_by_month.csv; +1 more |  |
| 198 | 59,423 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 198 | 21.63 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 199 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 199 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 199 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 199 | 25,126 | match | check_6c_cost_per_watt_before_without_rush.csv |  |
| 199 | 4.37 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; table_08_cost_per_watt_ac_by_month.csv; +1 more |  |
| 199 | 31,633 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 199 | 16.63 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 200 | 19,710 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +2 more |  |
| 200 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; table_06_cost_per_watt_ac_by_period.csv; +1 more |  |
| 200 | 36,492 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +2 more |  |
| 200 | 43.32 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv |  |
| 201 | 942 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; codebook.md; +1 more |  |
| 201 | 37,434 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 201 | 42.23 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 208 | 11 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 208 | 91,056 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +2 more |  |
| 208 | 36,492 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +2 more |  |
| 214 | 12.22 | match | check_7a_within_between_decomposition.csv |  |
| 214 | 52.17 | match | check_7a_within_between_decomposition.csv |  |
| 215 | 10.36 | match | check_7a_within_between_decomposition.csv |  |
| 215 | 44.20 | match | check_7a_within_between_decomposition.csv |  |
| 216 | 0.85 | match | check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 216 | 3.64 | match | check_7a_within_between_decomposition.csv; table_12_by_zip_and_period.csv |  |
| 217 | 23.43 | match | check_7a_within_between_decomposition.csv; table_07_third_party_share_by_period.csv |  |
| 217 | 100.00 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +31 more |  |
| 224 | 12 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 224 | 0.59 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +2 more |  |
| 224 | 1.70 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_2_tpo_lpm_coefficients.csv; table_12_by_zip_and_period.csv |  |
| 225 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 225 | 4.42 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_08_cost_per_watt_ac_by_month.csv; +1 more |  |
| 226 | 21.6 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 226 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +1 more |  |
| 226 | 42.2 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 227 | 52 | match | check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more |  |
| 227 | 44 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; check_m_missing_values_where.csv; +8 more |  |
| 233 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 233 | 90,477 | match | check_m_missing_values_where.csv; model_equations.csv; model_fit_stats.csv; +9 more |  |
| 233 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 233 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 233 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 233 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 233 | 164 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; model_fig09_bins.csv; +2 more |  |
| 233 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 233 | 11 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 233 | 153 | match | model_2_tpo_lpm_coefficients.csv; model_expectations_vs_estimates.csv; model_fig08_bins.csv; +2 more |  |
| 233 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 233 | 91901 | match | model_equations.csv; model_expectations_vs_estimates.csv; model_fit_stats.csv; +2 more |  |
| 237 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 237 | 1,769.48 | match | model_1_total_system_cost_coefficients.csv; model_check_worked_prediction.csv; model_equations.csv |  |
| 237 | 4,280.01 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv; model_expectations_vs_estimates.csv |  |
| 238 | 6,668.00 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv; model_expectations_vs_estimates.csv |  |
| 239 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 239 | 0.2306 | match | model_2_tpo_lpm_coefficients.csv; model_check_worked_prediction.csv; model_equations.csv |  |
| 239 | 0.0116 | match | model_equations.csv |  |
| 240 | 0.2146 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv |  |
| 242 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 242 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 242 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 242 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +32 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 242 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +32 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 242 | 91901 | match | model_equations.csv; model_expectations_vs_estimates.csv; model_fit_stats.csv; +2 more |  |
| 242 | 101 | match | model_equations.csv; model_fig07_bins.csv; model_fig08_bins.csv; +1 more |  |
| 242 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 242 | 104 | match | model_equations.csv; model_fig07_bins.csv; model_fig08_bins.csv; +1 more |  |
| 242 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 244 | 1.2 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +6 more | Derived (report_derived_numbers.csv): -100 x Model 2 size coefficient (percentage points per kW AC) = 1.16 from model_2_tpo_lpm_coefficients.csv (n = 127,548); the report shows 1.2 percentage point decrease. |
| 249 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 249 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 249 | 0.01 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_1_total_system_cost_coefficients.csv; +4 more |  |
| 249 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 255 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 255 | 4,280.01 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv; model_expectations_vs_estimates.csv |  |
| 255 | 12.90 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; table_12_by_zip_and_period.csv |  |
| 255 | 45.28 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv |  |
| 256 | 6,668.00 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv; model_expectations_vs_estimates.csv |  |
| 256 | 97.00 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; +3 more |  |
| 256 | 112.07 | derived (sourced) | model_expectations_vs_estimates.csv; report_derived_numbers.csv | Derived (report_derived_numbers.csv): Model 1 after_cutoff robust (HC1) standard error, unrounded = 112.0654 from scripts/08_models.R (model fit) (n = 90,477); the report shows 112.07. |
| 257 | 1,769.48 | match | model_1_total_system_cost_coefficients.csv; model_check_worked_prediction.csv; model_equations.csv |  |
| 257 | 497.41 | match | model_1_total_system_cost_coefficients.csv |  |
| 257 | 714.03 | match | model_1_total_system_cost_coefficients.csv |  |
| 259 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 259 | -0.01162 | match | model_2_tpo_lpm_coefficients.csv |  |
| 259 | 0.00038 | match | model_2_tpo_lpm_coefficients.csv |  |
| 259 | 0.00036 | match | model_2_tpo_lpm_coefficients.csv |  |
| 260 | 0.21455 | match | model_2_tpo_lpm_coefficients.csv |  |
| 260 | 0.00259 | match | model_2_tpo_lpm_coefficients.csv |  |
| 260 | 0.00284 | match | model_2_tpo_lpm_coefficients.csv |  |
| 261 | 0.23059 | match | model_2_tpo_lpm_coefficients.csv |  |
| 261 | 0.01504 | match | model_2_tpo_lpm_coefficients.csv |  |
| 261 | 0.01403 | match | model_2_tpo_lpm_coefficients.csv |  |
| 274 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 274 | 90,477 | match | check_m_missing_values_where.csv; model_equations.csv; model_fit_stats.csv; +9 more |  |
| 274 | 104 | match | model_equations.csv; model_fig07_bins.csv; model_fig08_bins.csv; +1 more |  |
| 274 | 0.5914 | match | model_fit_stats.csv |  |
| 274 | 0.5909 | match | model_fit_stats.csv |  |
| 274 | 11,952.9 | match | model_fit_stats.csv |  |
| 275 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 275 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 275 | 107 | match | model_1_total_system_cost_coefficients.csv; model_fig08_bins.csv; model_fit_stats.csv; +1 more |  |
| 275 | 0.1227 | match | model_fit_stats.csv |  |
| 275 | 0.1220 | match | model_fit_stats.csv |  |
| 275 | 0.4139 | match | model_fit_stats.csv |  |
| 280 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 280 | 0.5 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +5 more |  |
| 280 | 95,683 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): correctly classified rows at 0.5: customer-owned predicted 0 + third-party predicted 1 = 95,683 from model_2_classification_0_5.csv (n = 127,548); the report shows 95,683. |
| 280 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 280 | 75.02 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): correctly classified rows / all rows x 100 = 75.02 from model_2_classification_0_5.csv (n = 127,548); the report shows 75.02%. |
| 280 | 5,759 | match | model_2_classification_0_5.csv |  |
| 280 | 33,923 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +3 more |  |
| 280 | 1,455 | match | model_2_fitted_range.csv |  |
| 280 | 1.14 | match | model_1_total_system_cost_coefficients.csv; model_2_fitted_range.csv |  |
| 280 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +32 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 280 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 284 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 284 | 0.5 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +5 more |  |
| 284 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 290 | 89,924 | match | model_2_classification_0_5.csv |  |
| 290 | 3,701 | match | model_2_classification_0_5.csv |  |
| 290 | 93,625 | match | model_2_classification_0_5.csv; table_03_system_size_spread.csv; table_04_third_party_share.csv; +1 more |  |
| 291 | 28,164 | match | model_2_classification_0_5.csv |  |
| 291 | 5,759 | match | model_2_classification_0_5.csv |  |
| 291 | 33,923 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +3 more |  |
| 292 | 118,088 | match | model_2_classification_0_5.csv |  |
| 292 | 9,460 | match | model_2_classification_0_5.csv |  |
| 292 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 301 | 95 | match | model_2_tpo_lpm_coefficients.csv; model_fig07_bins.csv; model_fig08_bins.csv; +2 more |  |
| 301 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 305 | 95 | match | model_2_tpo_lpm_coefficients.csv; model_fig07_bins.csv; model_fig08_bins.csv; +2 more |  |
| 307 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 307 | 5 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_effect.csv; +19 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 307 | 92128 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 307 | 30,976 | match | model_scenarios.csv |  |
| 307 | 7,529 | match | model_scenarios.csv |  |
| 307 | 54,424 | match | model_scenarios.csv |  |
| 307 | 6.20 | match | model_scenarios.csv; table_08_cost_per_watt_ac_by_month.csv |  |
| 307 | 0.3903 | match | model_scenarios.csv |  |
| 308 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 308 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 308 | 92104 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 308 | 14,847 | match | model_scenarios.csv |  |
| 308 | -8,608 | match | model_scenarios.csv |  |
| 308 | 38,301 | match | model_scenarios.csv |  |
| 308 | 4.95 | match | model_scenarios.csv |  |
| 308 | 0.1149 | match | model_scenarios.csv |  |
| 309 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 309 | 10 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7a_within_between_decomposition.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 309 | 92067 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 309 | 59,434 | match | model_scenarios.csv |  |
| 309 | 35,975 | match | model_scenarios.csv |  |
| 309 | 82,893 | match | model_scenarios.csv |  |
| 309 | 5.94 | match | model_scenarios.csv |  |
| 309 | 0.2334 | match | model_scenarios.csv |  |
| 314 | 2,000 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_expectations_vs_estimates.csv; +2 more |  |
| 314 | 2,000 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_expectations_vs_estimates.csv; +2 more |  |
| 314 | 90,477 | match | check_m_missing_values_where.csv; model_equations.csv; model_fit_stats.csv; +9 more |  |
| 314 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 318 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 318 | 82,002 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): rows in the Figure 7 bins with at least 30 rows = 82,002 from model_fig07_bins.csv (n = 90,477); the report shows 82,002 of 90,477 rows shown. |
| 318 | 90,477 | match | check_m_missing_values_where.csv; model_equations.csv; model_fit_stats.csv; +9 more |  |
| 323 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 328 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 328 | 127,363 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): rows in the Figure 9 bins with at least 30 rows = 127,363 from model_fig09_bins.csv (n = 127,548); the report shows 127,363 of 127,548 rows shown. |
| 328 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 331 | 43,938.03 | match | model_check_worked_prediction.csv |  |
| 331 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 331 | 0.1614 | match | model_check_worked_prediction.csv |  |
| 331 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 331 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 331 | 0.265963 | match | model_check_mean_probability.csv |  |
| 331 | 0.265963 | match | model_check_mean_probability.csv |  |
| 331 | 33,923 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +3 more |  |
| 331 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 333 | 59 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Derived (report_derived_numbers.csv): 100 x Model 1 R-squared = 59.14 from model_fit_stats.csv (n = 90,477); the report shows about 59% of the variation. |
| 333 | 75 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_fig08_bins.csv; report_derived_numbers.csv; +4 more |  |
| 333 | 73.4 | match | report_derived_numbers.csv; table_04_third_party_share.csv |  |
| 337 | 4,280 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv; model_expectations_vs_estimates.csv |  |
| 337 | 4,000 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_expectations_vs_estimates.csv; model_fig07_bins.csv; +5 more |  |
| 337 | 5,000 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_expectations_vs_estimates.csv; model_fig07_bins.csv; +7 more |  |
| 338 | 6,668 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv; model_expectations_vs_estimates.csv |  |
| 338 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 339 | 21.5 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_equations.csv; +1 more |  |
| 340 | 11,953 | match | model_fit_stats.csv |  |
| 340 | 17 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +11 more | Derived (report_derived_numbers.csv): third-party rows predicted third-party / all third-party rows x 100 = 16.98 from model_2_classification_0_5.csv (n = 33,923); the report shows 17%. |
| 341 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 341 | 39 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_fig07_bins.csv; model_fig08_bins.csv; +5 more |  |
| 341 | 23 | match | check_7a_third_party_share_by_installer.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +10 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 341 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 341 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 341 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 342 | 95 | match | model_2_tpo_lpm_coefficients.csv; model_fig07_bins.csv; model_fig08_bins.csv; +2 more |  |
| 342 | 23,500 | derived (sourced) | report_derived_numbers.csv; table_12_by_zip_and_period.csv | Derived (report_derived_numbers.csv): mean half-width of the three scenario 95% prediction intervals (23,448, 23,454, 23,459) = 23,454 from model_scenarios.csv (n = 90,477); the report shows roughly $23,500. |
| 348 | 28 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; +5 more | Derived (report_derived_numbers.csv): (after median - before median) / before median x 100, cost per watt AC = 27.73 from table_06_cost_per_watt_ac_by_period.csv (n = NA); the report shows 28%. |
| 348 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 348 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; table_06_cost_per_watt_ac_by_period.csv; +1 more |  |
| 348 | 19.9 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 348 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +1 more |  |
| 350 | 52 | match | check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more |  |
| 350 | 44 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; check_m_missing_values_where.csv; +8 more |  |
| 359 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 365 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 365 | 95 | match | model_2_tpo_lpm_coefficients.csv; model_fig07_bins.csv; model_fig08_bins.csv; +2 more |  |
| 365 | -8,608 | match | model_scenarios.csv |  |
| 366 | 3.5 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +2 more | Derived (report_derived_numbers.csv): Model 1 size coefficient: robust SE / usual SE = 3.51 from model_1_total_system_cost_coefficients.csv (n = 90,477); the report shows about 3.5x. |
| 366 | 45.28 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv |  |
| 366 | 12.90 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; table_12_by_zip_and_period.csv |  |
| 367 | 1,455 | match | model_2_fitted_range.csv |  |
| 367 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +32 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 367 | 1.14 | match | model_1_total_system_cost_coefficients.csv; model_2_fitted_range.csv |  |
| 367 | -0.4398 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): minimum Model 2 fitted value = -0.4398 from scripts/08_models.R (model fit) (n = 127,548); the report shows -0.4398. |
| 368 | 0.5 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +5 more |  |
| 368 | 75.02 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): correctly classified rows / all rows x 100 = 75.02 from model_2_classification_0_5.csv (n = 127,548); the report shows 75.02%. |
| 368 | 95,683 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): correctly classified rows at 0.5: customer-owned predicted 0 + third-party predicted 1 = 95,683 from model_2_classification_0_5.csv (n = 127,548); the report shows 95,683. |
| 368 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 368 | 73.40 | derived (sourced) | report_derived_numbers.csv; table_04_third_party_share.csv | Derived (report_derived_numbers.csv): customer-owned rows / all rows x 100 (accuracy of always predicting customer-owned) = 73.4 from model_2_classification_0_5.csv (n = 127,548); the report shows 73.40%. |
| 368 | 93,625 | match | model_2_classification_0_5.csv; table_03_system_size_spread.csv; table_04_third_party_share.csv; +1 more |  |
| 368 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 374 | 381 | match | model_fig07_bins.csv; model_fig08_bins.csv |  |
