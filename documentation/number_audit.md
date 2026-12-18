# Number audit for report/static/main.tex

Written by scripts/10_number_audit.R on 2026-12-18 13:52 EST. Every number in the body of report/static/main.tex is listed with the saved output(s) that contain it.

**Rule.** A number matches when a value in a source file, rounded to the decimals shown, equals it (proportions are also compared as percents). Whole numbers that match only after rounding to the nearest 10, 100 or 1,000 are marked "rounded". A match shows the value exists in a saved output; it does not prove it is the value the sentence refers to, so numbers computed from saved outputs (ratios, sums, and values the analyst's sentences round) are marked "derived (sourced)" and cite output/tables/report_derived_numbers.csv, which records the exact value, formula and source. Anything else is FLAGGED. Sources: all CSVs in output/tables, plus wrangling_log.md, codebook.md, cleaning_plan.md, data_provenance.md and raw_files_manifest.csv.

## Summary

| Status | Count |
|---|---|
| derived (sourced) | 23 |
| match | 389 |
| **Total checked** | **412** |

Flagged: 0. Each flagged number is listed below with an explanation where it is derived from saved outputs.

## Flagged numbers

| Line | Number | Note |
|---|---|---|
| | none | |

## All numbers

| Line | Number | Status | Found in | Note |
|---|---|---|---|---|
| 31 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 32 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 34 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +32 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 35 | 314 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_fig08_bins.csv |  |
| 35 | 370 | match | model_2_tpo_lpm_coefficients.csv; model_fig07_bins.csv; model_fig08_bins.csv; +1 more |  |
| 36 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +32 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 37 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 51 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 51 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 51 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 51 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 51 | 28 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; +5 more | Derived (report_derived_numbers.csv): (after median - before median) / before median x 100, cost per watt AC = 27.73 from table_06_cost_per_watt_ac_by_period.csv (n = NA); the report shows 28%. |
| 51 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 51 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; table_06_cost_per_watt_ac_by_period.csv; +1 more |  |
| 51 | 19.9 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 51 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +1 more |  |
| 51 | 12 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 51 | 6,668 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv; model_expectations_vs_estimates.csv |  |
| 51 | 21.5 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_equations.csv; +1 more |  |
| 51 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 58 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 58 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 58 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 60 | 28 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; +5 more | Derived (report_derived_numbers.csv): (after median - before median) / before median x 100, cost per watt AC = 27.73 from table_06_cost_per_watt_ac_by_period.csv (n = NA); the report shows 28%. |
| 60 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 60 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; table_06_cost_per_watt_ac_by_period.csv; +1 more |  |
| 60 | 19.9 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 60 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +1 more |  |
| 62 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 62 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 69 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 69 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 69 | 2021 | match | check_7a_third_party_share_by_installer.csv; report_derived_numbers.csv; table_08_cost_per_watt_ac_by_month.csv; +5 more |  |
| 69 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 69 | 50 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_fig07_bins.csv; model_fig08_bins.csv; +9 more |  |
| 71 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +32 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 71 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 71 | 2021 | match | check_7a_third_party_share_by_installer.csv; report_derived_numbers.csv; table_08_cost_per_watt_ac_by_month.csv; +5 more |  |
| 71 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 71 | 50 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_fig07_bins.csv; model_fig08_bins.csv; +9 more |  |
| 73 | 2021 | match | check_7a_third_party_share_by_installer.csv; report_derived_numbers.csv; table_08_cost_per_watt_ac_by_month.csv; +5 more |  |
| 73 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 73 | 50 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_fig07_bins.csv; model_fig08_bins.csv; +9 more |  |
| 78 | 31 | match | check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; model_fig07_bins.csv; +5 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 78 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 78 | 414,578 | match | wrangling_log.md; cleaning_plan.md; data_provenance.md |  |
| 78 | 122 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; model_fig07_bins.csv; +6 more |  |
| 80 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 80 | 127,467 | match | check_s_application_status.csv; data_provenance.md |  |
| 80 | 73 | match | check_7a_third_party_share_by_installer.csv; check_s_application_status.csv; model_1_total_system_cost_coefficients.csv; +6 more |  |
| 80 | 8 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_s_application_status.csv; +12 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 86 | 2016 | match | data_provenance.md |  |
| 91 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 91 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 91 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 91 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 91 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 91 | 11 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 91 | 90,477 | match | check_m_missing_values_where.csv; model_equations.csv; model_fit_stats.csv; +9 more |  |
| 91 | 17 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 101 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 101 | 414,578 | match | wrangling_log.md; cleaning_plan.md; data_provenance.md |  |
| 102 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 102 | 2021 | match | check_7a_third_party_share_by_installer.csv; report_derived_numbers.csv; table_08_cost_per_watt_ac_by_month.csv; +5 more |  |
| 102 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 102 | 128,669 | match | wrangling_log.md; cleaning_plan.md |  |
| 103 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 103 | 100 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +31 more |  |
| 103 | 74 | match | model_fig07_bins.csv; model_fig08_bins.csv; table_12_by_zip_and_period.csv; +4 more |  |
| 103 | 128,669 | match | wrangling_log.md; cleaning_plan.md |  |
| 104 | 4 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +22 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 104 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 104 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 104 | 53 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_fig07_bins.csv; +7 more |  |
| 104 | 128,669 | match | wrangling_log.md; cleaning_plan.md |  |
| 105 | 5 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_effect.csv; +19 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 105 | 50 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_fig07_bins.csv; model_fig08_bins.csv; +9 more |  |
| 105 | 128,490 | match | wrangling_log.md |  |
| 106 | 6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +20 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 106 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 107 | 18 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 107 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 108 | 19 | match | check_m_missing_values_effect.csv; check_m_missing_values_where.csv; model_2_tpo_lpm_coefficients.csv; +8 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 108 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 108 | 15 | match | check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +9 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 108 | 1,862 | match | check_m_missing_values_where.csv; wrangling_log.md; codebook.md; +1 more |  |
| 108 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 108 | 959 | match | check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; wrangling_log.md; +2 more |  |
| 108 | 15 | match | check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +9 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 108 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 116 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 116 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 120 | 5 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_effect.csv; +19 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 120 | 6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +20 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 120 | 7 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +15 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 124 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 124 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 124 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 124 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 128 | 24,000 | match | check_m_missing_values_effect.csv; table_05_total_system_cost_by_period.csv |  |
| 128 | 70,767 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +2 more |  |
| 128 | 30,000 | match | check_m_missing_values_effect.csv; model_1_total_system_cost_coefficients.csv; table_05_total_system_cost_by_period.csv |  |
| 128 | 19,710 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +2 more |  |
| 129 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 129 | 70,767 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +2 more |  |
| 129 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; table_06_cost_per_watt_ac_by_period.csv; +1 more |  |
| 129 | 19,710 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +2 more |  |
| 130 | 19.89 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv |  |
| 130 | 91,056 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +2 more |  |
| 130 | 43.32 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv |  |
| 130 | 36,492 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +2 more |  |
| 137 | 25,333 | match | table_01_total_system_cost_spread.csv |  |
| 137 | 17,000 | derived (sourced) | model_fig07_bins.csv; model_fig08_bins.csv; report_derived_numbers.csv | Derived (report_derived_numbers.csv): 25th percentile of customer-owned total system cost = 17,213 from table_01_total_system_cost_spread.csv (n = 90,477); the report shows $17,000. |
| 137 | 36,000 | match | check_7a_third_party_share_by_installer.csv; table_01_total_system_cost_spread.csv |  |
| 138 | 4.61 | match | table_02_cost_per_watt_ac_spread.csv; table_08_cost_per_watt_ac_by_month.csv; table_12_by_zip_and_period.csv; +1 more |  |
| 138 | 3.77 | match | model_1_total_system_cost_coefficients.csv; table_02_cost_per_watt_ac_spread.csv; codebook.md |  |
| 138 | 5.82 | match | model_2_tpo_lpm_coefficients.csv; table_02_cost_per_watt_ac_spread.csv; table_12_by_zip_and_period.csv; +1 more |  |
| 139 | 5.04 | match | table_03_system_size_spread.csv |  |
| 139 | 3.6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +5 more |  |
| 139 | 7.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 140 | 26.6 | match | model_check_mean_probability.csv; table_04_third_party_share.csv; table_12_by_zip_and_period.csv |  |
| 141 | 24,000 | match | check_m_missing_values_effect.csv; table_05_total_system_cost_by_period.csv |  |
| 141 | 30,000 | match | check_m_missing_values_effect.csv; model_1_total_system_cost_coefficients.csv; table_05_total_system_cost_by_period.csv |  |
| 141 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 141 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 142 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 142 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; table_06_cost_per_watt_ac_by_period.csv; +1 more |  |
| 142 | 28 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; +5 more | Derived (report_derived_numbers.csv): (after median - before median) / before median x 100, cost per watt AC = 27.73 from table_06_cost_per_watt_ac_by_period.csv (n = NA); the report shows 28%. |
| 143 | 19.9 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 143 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +1 more |  |
| 143 | 23.4 | match | check_7a_third_party_share_by_installer.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +2 more |  |
| 144 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 144 | 6.00 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_where.csv; model_expectations_vs_estimates.csv; +10 more | Derived (report_derived_numbers.csv): median cost per watt AC, August 2023 (fourth full month after the cutoff) = 5.99 from table_08_cost_per_watt_ac_by_month.csv (n = 326); the report shows $6.00. |
| 145 | 3,000 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; model_fig07_bins.csv; model_fig08_bins.csv; +4 more | Derived (report_derived_numbers.csv): mean monthly applications, Sep 2021 to Dec 2022 (16 months; range 2,046 to 3,665) = 2,941 from table_09_third_party_share_by_month.csv (n = 47,053); the report shows around 3,000 per month. |
| 145 | 18,028 | match | table_09_third_party_share_by_month.csv |  |
| 145 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 145 | 140 | match | model_fig07_bins.csv; model_scenarios.csv; table_09_third_party_share_by_month.csv; +1 more |  |
| 145 | 59 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +7 more |  |
| 145 | 2024 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; cleaning_plan.md |  |
| 145 | 25 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_expectations_vs_estimates.csv; +8 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 145 | 2025 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; cleaning_plan.md |  |
| 145 | 45 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; model_fig07_bins.csv; +6 more |  |
| 145 | 48 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +8 more |  |
| 145 | 2026 | match | table_08_cost_per_watt_ac_by_month.csv; table_09_third_party_share_by_month.csv; table_12_by_zip_and_period.csv; +5 more |  |
| 146 | 4.4 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +5 more |  |
| 146 | 5.4 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; model_1_total_system_cost_coefficients.csv; +5 more |  |
| 146 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 147 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 147 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 147 | 4 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +22 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 147 | 6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +20 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 147 | 21,888 | match | table_11_total_system_cost_by_size_band_period.csv |  |
| 147 | 30,325 | match | table_11_total_system_cost_by_size_band_period.csv |  |
| 148 | 89 | match | model_fig07_bins.csv; report_derived_numbers.csv; table_09_third_party_share_by_month.csv; +1 more |  |
| 148 | 3.6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +5 more |  |
| 148 | 92128 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 148 | 37 | match | model_1_total_system_cost_coefficients.csv; model_fig07_bins.csv; model_fig08_bins.csv; +3 more |  |
| 148 | 7 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +15 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 148 | 92067 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 155 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 160 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 165 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 165 | 12 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 165 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 165 | 90,190 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): before rows + after rows in the 12 size bands with 30+ rows in both periods = 90,190 from check_6a_cost_per_watt_by_size_band_period.csv (n = 90,190); the report shows 90,190. |
| 170 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 175 | 89 | match | model_fig07_bins.csv; report_derived_numbers.csv; table_09_third_party_share_by_month.csv; +1 more |  |
| 175 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 175 | 125,522 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): before rows + after rows in the 89 ZIP codes without a fewer-than-30 flag = 125,522 from table_12_by_zip_and_period.csv (n = 125,522); the report shows 125,522. |
| 180 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 180 | 90,477 | match | check_m_missing_values_where.csv; model_equations.csv; model_fit_stats.csv; +9 more |  |
| 185 | 6 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +20 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 185 | 7 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +15 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 185 | 12 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 185 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 185 | 0.59 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +2 more |  |
| 185 | 1.70 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_2_tpo_lpm_coefficients.csv; table_12_by_zip_and_period.csv |  |
| 185 | 23.43 | match | check_7a_within_between_decomposition.csv; table_07_third_party_share_by_period.csv |  |
| 185 | 10 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7a_within_between_decomposition.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 185 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 185 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 185 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 189 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 189 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 189 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 189 | 942 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; codebook.md; +1 more |  |
| 195 | 70,767 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +2 more |  |
| 195 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 195 | 91,056 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +2 more |  |
| 195 | 19.89 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv |  |
| 196 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 196 | 45,641 | match | check_6c_cost_per_watt_before_without_rush.csv |  |
| 196 | 4.42 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_08_cost_per_watt_ac_by_month.csv; +1 more |  |
| 196 | 59,423 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 196 | 21.63 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 197 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 197 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 197 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 197 | 25,126 | match | check_6c_cost_per_watt_before_without_rush.csv |  |
| 197 | 4.37 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; table_08_cost_per_watt_ac_by_month.csv; +1 more |  |
| 197 | 31,633 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 197 | 16.63 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 198 | 19,710 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +2 more |  |
| 198 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; table_06_cost_per_watt_ac_by_period.csv; +1 more |  |
| 198 | 36,492 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +2 more |  |
| 198 | 43.32 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv |  |
| 199 | 942 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; codebook.md; +1 more |  |
| 199 | 37,434 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 199 | 42.23 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 206 | 11 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 206 | 91,056 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +2 more |  |
| 206 | 36,492 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +2 more |  |
| 212 | 12.22 | match | check_7a_within_between_decomposition.csv |  |
| 212 | 52.17 | match | check_7a_within_between_decomposition.csv |  |
| 213 | 10.36 | match | check_7a_within_between_decomposition.csv |  |
| 213 | 44.20 | match | check_7a_within_between_decomposition.csv |  |
| 214 | 0.85 | match | check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 214 | 3.64 | match | check_7a_within_between_decomposition.csv; table_12_by_zip_and_period.csv |  |
| 215 | 23.43 | match | check_7a_within_between_decomposition.csv; table_07_third_party_share_by_period.csv |  |
| 215 | 100.00 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +31 more |  |
| 222 | 12 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 222 | 0.59 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +2 more |  |
| 222 | 1.70 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_2_tpo_lpm_coefficients.csv; table_12_by_zip_and_period.csv |  |
| 223 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 223 | 4.42 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; table_08_cost_per_watt_ac_by_month.csv; +1 more |  |
| 224 | 21.6 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 224 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +1 more |  |
| 224 | 42.2 | match | check_7c_third_party_share_before_without_rush.csv |  |
| 225 | 52 | match | check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more |  |
| 225 | 44 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; check_m_missing_values_where.csv; +7 more |  |
| 231 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 231 | 90,477 | match | check_m_missing_values_where.csv; model_equations.csv; model_fit_stats.csv; +9 more |  |
| 231 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 231 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 231 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 231 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 231 | 164 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; model_fig09_bins.csv; +2 more |  |
| 231 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 231 | 11 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +11 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 231 | 153 | match | model_2_tpo_lpm_coefficients.csv; model_expectations_vs_estimates.csv; model_fig08_bins.csv; +2 more |  |
| 231 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 231 | 91901 | match | model_equations.csv; model_expectations_vs_estimates.csv; model_fit_stats.csv; +2 more |  |
| 235 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 235 | 1,769.48 | match | model_1_total_system_cost_coefficients.csv; model_check_worked_prediction.csv; model_equations.csv |  |
| 235 | 4,280.01 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv; model_expectations_vs_estimates.csv |  |
| 235 | 6,668.00 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv; model_expectations_vs_estimates.csv |  |
| 236 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 236 | 0.2306 | match | model_2_tpo_lpm_coefficients.csv; model_check_worked_prediction.csv; model_equations.csv |  |
| 236 | 0.0116 | match | model_equations.csv |  |
| 236 | 0.2146 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv |  |
| 238 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 238 | 14 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 238 | 2023 | match | check_6c_cost_per_watt_before_without_rush.csv; check_7c_third_party_share_before_without_rush.csv; model_equations.csv; +15 more |  |
| 238 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +32 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 238 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +32 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 238 | 91901 | match | model_equations.csv; model_expectations_vs_estimates.csv; model_fit_stats.csv; +2 more |  |
| 238 | 101 | match | model_equations.csv; model_fig07_bins.csv; model_fig08_bins.csv; +1 more |  |
| 238 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 238 | 104 | match | model_equations.csv; model_fig07_bins.csv; model_fig08_bins.csv; +1 more |  |
| 238 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 240 | 1.2 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +6 more | Derived (report_derived_numbers.csv): -100 x Model 2 size coefficient (percentage points per kW AC) = 1.16 from model_2_tpo_lpm_coefficients.csv (n = 127,548); the report shows 1.2 percentage point decrease. |
| 245 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 245 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 245 | 0.01 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_1_total_system_cost_coefficients.csv; +4 more |  |
| 245 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 251 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 251 | 4,280.01 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv; model_expectations_vs_estimates.csv |  |
| 251 | 12.90 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; table_12_by_zip_and_period.csv |  |
| 251 | 45.28 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv |  |
| 252 | 6,668.00 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv; model_expectations_vs_estimates.csv |  |
| 252 | 97.00 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; +3 more |  |
| 252 | 112.07 | derived (sourced) | model_expectations_vs_estimates.csv; report_derived_numbers.csv | Derived (report_derived_numbers.csv): Model 1 after_cutoff robust (HC1) standard error, unrounded = 112.0654 from scripts/08_models.R (model fit) (n = 90,477); the report shows 112.07. |
| 253 | 1,769.48 | match | model_1_total_system_cost_coefficients.csv; model_check_worked_prediction.csv; model_equations.csv |  |
| 253 | 497.41 | match | model_1_total_system_cost_coefficients.csv |  |
| 253 | 714.03 | match | model_1_total_system_cost_coefficients.csv |  |
| 255 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 255 | -0.01162 | match | model_2_tpo_lpm_coefficients.csv |  |
| 255 | 0.00038 | match | model_2_tpo_lpm_coefficients.csv |  |
| 255 | 0.00036 | match | model_2_tpo_lpm_coefficients.csv |  |
| 256 | 0.21455 | match | model_2_tpo_lpm_coefficients.csv |  |
| 256 | 0.00259 | match | model_2_tpo_lpm_coefficients.csv |  |
| 256 | 0.00284 | match | model_2_tpo_lpm_coefficients.csv |  |
| 257 | 0.23059 | match | model_2_tpo_lpm_coefficients.csv |  |
| 257 | 0.01504 | match | model_2_tpo_lpm_coefficients.csv |  |
| 257 | 0.01403 | match | model_2_tpo_lpm_coefficients.csv |  |
| 270 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 270 | 90,477 | match | check_m_missing_values_where.csv; model_equations.csv; model_fit_stats.csv; +9 more |  |
| 270 | 104 | match | model_equations.csv; model_fig07_bins.csv; model_fig08_bins.csv; +1 more |  |
| 270 | 0.5914 | match | model_fit_stats.csv |  |
| 270 | 0.5909 | match | model_fit_stats.csv |  |
| 270 | 11,952.9 | match | model_fit_stats.csv |  |
| 271 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 271 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 271 | 107 | match | model_1_total_system_cost_coefficients.csv; model_fig08_bins.csv; model_fit_stats.csv; +1 more |  |
| 271 | 0.1227 | match | model_fit_stats.csv |  |
| 271 | 0.1220 | match | model_fit_stats.csv |  |
| 271 | 0.4139 | match | model_fit_stats.csv |  |
| 276 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 276 | 0.5 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +5 more |  |
| 276 | 95,683 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): correctly classified rows at 0.5: customer-owned predicted 0 + third-party predicted 1 = 95,683 from model_2_classification_0_5.csv (n = 127,548); the report shows 95,683. |
| 276 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 276 | 75.02 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): correctly classified rows / all rows x 100 = 75.02 from model_2_classification_0_5.csv (n = 127,548); the report shows 75.02%. |
| 276 | 5,759 | match | model_2_classification_0_5.csv |  |
| 276 | 33,923 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +3 more |  |
| 276 | 1,455 | match | model_2_fitted_range.csv |  |
| 276 | 1.14 | match | model_1_total_system_cost_coefficients.csv; model_2_fitted_range.csv |  |
| 276 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +32 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 276 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 280 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 280 | 0.5 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +5 more |  |
| 280 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 286 | 89,924 | match | model_2_classification_0_5.csv |  |
| 286 | 3,701 | match | model_2_classification_0_5.csv |  |
| 286 | 93,625 | match | model_2_classification_0_5.csv; table_03_system_size_spread.csv; table_04_third_party_share.csv; +1 more |  |
| 287 | 28,164 | match | model_2_classification_0_5.csv |  |
| 287 | 5,759 | match | model_2_classification_0_5.csv |  |
| 287 | 33,923 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +3 more |  |
| 288 | 118,088 | match | model_2_classification_0_5.csv |  |
| 288 | 9,460 | match | model_2_classification_0_5.csv |  |
| 288 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 297 | 95 | match | model_2_tpo_lpm_coefficients.csv; model_fig07_bins.csv; model_fig08_bins.csv; +2 more |  |
| 297 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 301 | 95 | match | model_2_tpo_lpm_coefficients.csv; model_fig07_bins.csv; model_fig08_bins.csv; +2 more |  |
| 303 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 303 | 5 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_effect.csv; +19 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 303 | 92128 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 303 | 30,976 | match | model_scenarios.csv |  |
| 303 | 7,529 | match | model_scenarios.csv |  |
| 303 | 54,424 | match | model_scenarios.csv |  |
| 303 | 6.20 | match | model_scenarios.csv; table_08_cost_per_watt_ac_by_month.csv |  |
| 303 | 0.3903 | match | model_scenarios.csv |  |
| 304 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 304 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 304 | 92104 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 304 | 14,847 | match | model_scenarios.csv |  |
| 304 | -8,608 | match | model_scenarios.csv |  |
| 304 | 38,301 | match | model_scenarios.csv |  |
| 304 | 4.95 | match | model_scenarios.csv |  |
| 304 | 0.1149 | match | model_scenarios.csv |  |
| 305 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 305 | 10 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7a_within_between_decomposition.csv; +13 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 305 | 92067 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_scenarios.csv; +2 more |  |
| 305 | 59,434 | match | model_scenarios.csv |  |
| 305 | 35,975 | match | model_scenarios.csv |  |
| 305 | 82,893 | match | model_scenarios.csv |  |
| 305 | 5.94 | match | model_scenarios.csv |  |
| 305 | 0.2334 | match | model_scenarios.csv |  |
| 310 | 2,000 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_expectations_vs_estimates.csv; +2 more |  |
| 310 | 2,000 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_expectations_vs_estimates.csv; +2 more |  |
| 310 | 90,477 | match | check_m_missing_values_where.csv; model_equations.csv; model_fit_stats.csv; +9 more |  |
| 310 | 30 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 314 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 314 | 82,002 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): rows in the Figure 7 bins with at least 30 rows = 82,002 from model_fig07_bins.csv (n = 90,477); the report shows 82,002 of 90,477 rows shown. |
| 314 | 90,477 | match | check_m_missing_values_where.csv; model_equations.csv; model_fit_stats.csv; +9 more |  |
| 319 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 324 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 324 | 127,363 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): rows in the Figure 9 bins with at least 30 rows = 127,363 from model_fig09_bins.csv (n = 127,548); the report shows 127,363 of 127,548 rows shown. |
| 324 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 327 | 43,938.03 | match | model_check_worked_prediction.csv |  |
| 327 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 327 | 0.1614 | match | model_check_worked_prediction.csv |  |
| 327 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 327 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 327 | 0.265963 | match | model_check_mean_probability.csv |  |
| 327 | 0.265963 | match | model_check_mean_probability.csv |  |
| 327 | 33,923 | match | check_m_missing_values_where.csv; model_2_classification_0_5.csv; model_check_mean_probability.csv; +3 more |  |
| 327 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 329 | 59 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +7 more | Derived (report_derived_numbers.csv): 100 x Model 1 R-squared = 59.14 from model_fit_stats.csv (n = 90,477); the report shows about 59% of the variation. |
| 329 | 75 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_fig08_bins.csv; report_derived_numbers.csv; +4 more |  |
| 329 | 73.4 | match | report_derived_numbers.csv; table_04_third_party_share.csv |  |
| 333 | 4,280 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv; model_expectations_vs_estimates.csv |  |
| 333 | 4,000 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_expectations_vs_estimates.csv; model_fig07_bins.csv; +5 more |  |
| 333 | 5,000 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_expectations_vs_estimates.csv; model_fig07_bins.csv; +8 more |  |
| 334 | 6,668 | match | model_1_total_system_cost_coefficients.csv; model_equations.csv; model_expectations_vs_estimates.csv |  |
| 334 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 335 | 21.5 | match | model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; model_equations.csv; +1 more |  |
| 336 | 11,953 | match | model_fit_stats.csv |  |
| 336 | 17 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +11 more | Derived (report_derived_numbers.csv): third-party rows predicted third-party / all third-party rows x 100 = 16.98 from model_2_classification_0_5.csv (n = 33,923); the report shows 17%. |
| 337 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 337 | 39 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_fig07_bins.csv; model_fig08_bins.csv; +5 more |  |
| 337 | 23 | match | check_7a_third_party_share_by_installer.csv; check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; +10 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 337 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 337 | 1 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_7a_third_party_share_by_installer.csv; +34 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 337 | 3 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +17 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 338 | 95 | match | model_2_tpo_lpm_coefficients.csv; model_fig07_bins.csv; model_fig08_bins.csv; +2 more |  |
| 338 | 23,500 | derived (sourced) | report_derived_numbers.csv; table_12_by_zip_and_period.csv | Derived (report_derived_numbers.csv): mean half-width of the three scenario 95% prediction intervals (23,448, 23,454, 23,459) = 23,454 from model_scenarios.csv (n = 90,477); the report shows roughly $23,500. |
| 344 | 28 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_where.csv; model_1_total_system_cost_coefficients.csv; +5 more | Derived (report_derived_numbers.csv): (after median - before median) / before median x 100, cost per watt AC = 27.73 from table_06_cost_per_watt_ac_by_period.csv (n = NA); the report shows 28%. |
| 344 | 4.40 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; +1 more |  |
| 344 | 5.62 | match | check_6c_cost_per_watt_before_without_rush.csv; check_m_missing_values_effect.csv; table_06_cost_per_watt_ac_by_period.csv; +1 more |  |
| 344 | 19.9 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; model_2_tpo_lpm_coefficients.csv; +1 more |  |
| 344 | 43.3 | match | check_7c_third_party_share_before_without_rush.csv; check_m_missing_values_where.csv; table_07_third_party_share_by_period.csv; +1 more |  |
| 346 | 52 | match | check_7a_within_between_decomposition.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +4 more |  |
| 346 | 44 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_within_between_decomposition.csv; check_m_missing_values_where.csv; +7 more |  |
| 355 | 3.0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_m_missing_values_effect.csv; check_m_missing_values_where.csv; +14 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 361 | 2 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_m_missing_values_where.csv; +18 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 361 | 95 | match | model_2_tpo_lpm_coefficients.csv; model_fig07_bins.csv; model_fig08_bins.csv; +2 more |  |
| 361 | -8,608 | match | model_scenarios.csv |  |
| 362 | 3.5 | derived (sourced) | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; model_1_total_system_cost_coefficients.csv; +2 more | Derived (report_derived_numbers.csv): Model 1 size coefficient: robust SE / usual SE = 3.51 from model_1_total_system_cost_coefficients.csv (n = 90,477); the report shows about 3.5x. |
| 362 | 45.28 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv |  |
| 362 | 12.90 | match | model_1_total_system_cost_coefficients.csv; model_expectations_vs_estimates.csv; table_12_by_zip_and_period.csv |  |
| 363 | 1,455 | match | model_2_fitted_range.csv |  |
| 363 | 0 | match | check_6a_cost_per_watt_by_size_band_period.csv; check_7a_third_party_share_by_installer.csv; check_7c_third_party_share_before_without_rush.csv; +32 more | Small whole number (count, label, threshold or date part); matches trivially. |
| 363 | 1.14 | match | model_1_total_system_cost_coefficients.csv; model_2_fitted_range.csv |  |
| 363 | -0.4398 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): minimum Model 2 fitted value = -0.4398 from scripts/08_models.R (model fit) (n = 127,548); the report shows -0.4398. |
| 364 | 0.5 | match | check_6a_cost_per_watt_by_size_band_period.csv; model_1_total_system_cost_coefficients.csv; model_2_tpo_lpm_coefficients.csv; +5 more |  |
| 364 | 75.02 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): correctly classified rows / all rows x 100 = 75.02 from model_2_classification_0_5.csv (n = 127,548); the report shows 75.02%. |
| 364 | 95,683 | derived (sourced) | report_derived_numbers.csv | Derived (report_derived_numbers.csv): correctly classified rows at 0.5: customer-owned predicted 0 + third-party predicted 1 = 95,683 from model_2_classification_0_5.csv (n = 127,548); the report shows 95,683. |
| 364 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 364 | 73.40 | derived (sourced) | report_derived_numbers.csv; table_04_third_party_share.csv | Derived (report_derived_numbers.csv): customer-owned rows / all rows x 100 (accuracy of always predicting customer-owned) = 73.4 from model_2_classification_0_5.csv (n = 127,548); the report shows 73.40%. |
| 364 | 93,625 | match | model_2_classification_0_5.csv; table_03_system_size_spread.csv; table_04_third_party_share.csv; +1 more |  |
| 364 | 127,548 | match | check_m_missing_values_where.csv; check_s_application_status.csv; model_2_classification_0_5.csv; +13 more |  |
| 370 | 381 | match | model_fig07_bins.csv; model_fig08_bins.csv |  |
