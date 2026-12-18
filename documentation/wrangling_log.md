# Wrangling log

Written by scripts/03_clean.R on 2026-12-17 22:58 EST. Raw file: `data/raw/SDGE_Interconnection_Applications_Dataset_Historical-Oct2026.csv` (414,579 lines read = 414,578 data rows + 1 footer). Processed file: `data/processed/sdge_residential_nem_pv_clean.csv`.

| Step | What changed | Why | Rows before | Rows after | Script |
|---|---|---|---|---|---|
| 1 | Removed the footer line ("Generated 2026-12-02T18:25:04...") | Approved (1A): it is not an application. | 414,579 | 414,578 | scripts/03_clean.R |
| 2 | Kept rows with Customer Sector = Residential, Technology Type = Photovoltaic, Utility = SDGE and App Received Date 2021-09-01 to 2026-07-31 | Approved (2B): incomplete August data could skew the results. | 414,578 | 128,669 | scripts/03_clean.R |
| 3 | Set Total System Cost to missing where it was at or below $100 (74 values); rows kept | Approved (3A): the ownership data can still be useful. | 128,669 | 128,669 | scripts/03_clean.R |
| 4 | Set Total System Cost to missing where it was above $1,000,000 (53 values); rows kept | Approved (4A): same as 3; the other fields look valid. | 128,669 | 128,669 | scripts/03_clean.R |
| 5 | Dropped rows with System Size AC above 50 kW | Approved (5B): focusing on homeowners, not apartment buildings. | 128,669 | 128,490 | scripts/03_clean.R |
| 6 | Dropped rows with blank Third Party Owned (all nonNEMPV) | Approved (6B): they don't have the information needed for my analysis. | 128,490 | 127,548 | scripts/03_clean.R |
| 7 | No change: placeholder text exists only in columns that step 10 removes | Approved (7C), recommended option. | 127,548 | 127,548 | scripts/03_clean.R |
| 8 | No change to values: Installer Name is removed in step 10 rather than standardized | Approved (8C), recommended option: not used by any statement or model. | 127,548 | 127,548 | scripts/03_clean.R |
| 9 | Dropped 4 columns: Installer Phone, Installer City, Installer Zip, CSLB Number (columns 122 -> 118) | Approved (9A), recommended option: privacy plan from the scorecard. | 127,548 | 127,548 | scripts/03_clean.R |
| 10 | Kept 7 columns: Application Id, Total System Cost, Cost/Watt, Third Party Owned, System Size AC, App Received Date, Service Zip (columns 118 -> 7) | Approved (10A), recommended option. | 127,548 | 127,548 | scripts/03_clean.R |
| 11 | Stored Service Zip as a category (factor, 115 ZIP codes) | Approved (11A), recommended option. | 127,548 | 127,548 | scripts/03_clean.R |
| 12 | Renamed the 7 columns to snake_case (see codebook) | Approved (12A), recommended option. | 127,548 | 127,548 | scripts/03_clean.R |
| 13 | Types set: application_id and third_party_owned text; total_system_cost, cost_per_watt and system_size_ac_kw numeric; app_received_date date; service_zip factor | Approved (13A), recommended option. | 127,548 | 127,548 | scripts/03_clean.R |
| 14 | Created after_cutoff (1 if received after 2023-04-14, else 0) | Approved (14A), recommended option. | 127,548 | 127,548 | scripts/03_clean.R |
| 15 | Created tpo (1 if Third Party Owned = Yes, 0 if No) | Approved (15A), recommended option. | 127,548 | 127,548 | scripts/03_clean.R |
| 16 | Created cost_per_watt_ac = total_system_cost / (system_size_ac_kw x 1,000), dollars per watt AC | Approved (16A), recommended option. | 127,548 | 127,548 | scripts/03_clean.R |
| 17 | Created received_year and received_month from app_received_date | Approved (17A), recommended option. | 127,548 | 127,548 | scripts/03_clean.R |
| 18 | Dropped the publisher's cost_per_watt column (columns 12 -> 11) | Approved (18A): redundant with cost_per_watt_ac, and it includes values computed from costs I rejected and, for third-party rows, from the tax-credit cost basis. | 127,548 | 127,548 | scripts/03_clean.R |
| 19 | Set total_system_cost and cost_per_watt_ac to missing on customer-owned rows with cost per watt AC below $1 (1862) or above $15 (959); rows kept | Approved (19A): unrealistic prices could skew my regression, but the ownership data is still useful. | 127,548 | 127,548 | scripts/03_clean.R |

Final file: 127,548 rows, 11 columns; 90,477 customer-owned rows (tpo = 0) with a Total System Cost.

## Review notes (no change to the data)

- 2026-12-17, scripts/06_checks.R (checks 6c and 7c): rush-filter bug found in review. The March-April 2023 flags also caught April 15-30 rows, which are after the cutoff (41 rows in 6c, 48 in 7c), so the "March and April 2023 only" rows mixed periods and "Before, all months" did not equal "excluding" plus "only". Fixed by restricting both flags to after_cutoff = 0; the "excluding" rows were unaffected. The processed data file was not changed.
