# EDA plan: descriptive statement

**Statement:** A residential solar sales manager wants to compare median system costs ($ and $ per watt AC) for customer-owned systems and third-party ownership rates (%) for applications received on or before April 14, 2023 vs. after, to set quoted prices closer to the market median and decide which financing option to lead with. The data covers SDG&E territory (San Diego and southern Orange County) from September 2021 to July 2026 by received date, with one row per approved residential NEM PV interconnection application (systems up to 50 kW AC).

**Data:** `data/processed/sdge_residential_nem_pv_clean.csv` (127,548 rows). Customer-owned rows with a cost: 93,298. Variable names are as in documentation/codebook.md. Every summary reports the count of rows behind it.

**Parts of the statement, used in the "Serves" column:**
- **[S1]** "median system costs ($ …) for customer-owned systems"
- **[S2]** "$ per watt AC"
- **[S3]** "third-party ownership rates (%)"
- **[S4]** "received on or before April 14, 2023 vs. after"
- **[S5]** "set quoted prices closer to the market median"
- **[S6]** "decide which financing option to lead with"
- **[S7]** "SDG&E territory (San Diego and southern Orange County)", which is place, by ZIP
- **[S8]** "September 2021 to July 2026 by received date", which is time
- **[S9]** "systems up to 50 kW AC"

| # | Kind | Sub-question | Serves | Variables involved | Summary or comparison that would answer it | Chart form | What I expect | What I found |
|---|---|---|---|---|---|---|---|---|
| 1 | One variable | How are total system costs spread for customer-owned systems: where is the median, how wide is the middle half, and how long are the tails? | S1, S5 | total_system_cost (tpo = 0) | Median, 25th and 75th percentiles, minimum and maximum, n = rows with a cost | Histogram, cost on the x-axis | A typical system costs around $20,000–$30,000, but prices will vary quite a bit. | The median system cost was $25,333, with the middle half ranging from $17,000 to $36,000, which matched my expectations. |
| 2 | One variable | How is cost per watt AC spread for customer-owned systems, and what share sits at the extremes (below $1.50, above $15)? | S2, S5 | cost_per_watt_ac (tpo = 0) | Median, quartiles, share and count below $1.50 and above $15, n | Histogram with the median marked | I expect most systems to be around $4–$5/W, with a fairly wide spread. | The median cost per watt was $4.61, with the middle half ranging from $3.77 to $5.82, which matched my expectations. |
| 3 | One variable | How large are the systems, from 0.29 to 50 kW AC? | S9 | system_size_ac_kw | Median, quartiles and n, for all rows and for customer-owned rows | Histogram | I expect most systems to be around 5–8 kW, with a few much larger ones. | The median system size was 5.04 kW, with the middle half between 3.6 and 7.0 kW, which was slightly smaller than I expected. |
| 4 | One variable | What share of all applications is third-party owned? | S3, S6 | tpo | Share with tpo = 1 (%), with the count and the total n | Single bar split into owned and third-party | I expect around a third of customers to lease or use a PPA. | Overall, 26.6% of systems were third-party owned, which was lower than the one-third I expected. |
| 5 | Two variables | Did the median total system cost of customer-owned systems differ between applications received on or before April 14, 2023 and after? | S1, S4, S5 | total_system_cost, after_cutoff (tpo = 0) | Median and quartiles in each period, difference in medians ($), n per period | Side-by-side box plots, one per period | I expect median total cost to increase after NEM 3.0 because customers may be installing batteries or more expensive systems. | The median system cost increased from $24,000 to $30,000 after the April 14, 2023 cutoff, which matched my expectations. |
| 6 | Two variables | Did the median cost per watt AC of customer-owned systems differ between the two periods? | S2, S4, S5 | cost_per_watt_ac, after_cutoff (tpo = 0) | Median and quartiles per period, difference ($ per watt), n per period | Side-by-side box plots | I expect cost per watt to increase slightly after NEM 3.0. | I expected a slight increase in cost per watt, but it increased from $4.40 to $5.62, or about 28%. |
| 7 | Two variables | Did the third-party ownership rate differ between the two periods? | S3, S4, S6 | tpo, after_cutoff | Third-party share (%) per period, with counts and n per period; difference in percentage points | Two bars, one per period, labeled with % and n | I expect third-party ownership to remain significantly higher after cleaning because owning solar became less financially attractive under NEM 3.0. | Third-party ownership increased from 19.9% to 43.3%, a 23.4 percentage point increase that matched my expectations. |
| 8 | Time | Month by month, how did the median cost per watt AC of customer-owned systems move from September 2021 to July 2026, and is the change at April 2023 a step or part of a trend? | S2, S4, S8 | cost_per_watt_ac, received_year, received_month (tpo = 0) | Median per received month, with n per month | Line chart by month, with a vertical line at April 2023 | I expect a gradual change in cost per watt rather than an immediate jump. | I expected a gradual increase in cost per watt, but it rose from around $4.40 to $6.00 within four months of the cutoff, although early application counts were low. |
| 9 | Time | Month by month, how did the third-party ownership rate and the number of applications move over the same period? | S3, S4, S6, S8 | tpo, received_year, received_month | Third-party share (%) and application count per month, with n | Line chart of the share over a bar chart of monthly counts, with a vertical line at April 2023 | I expect applications to spike before the April 14 deadline and drop significantly afterward, while leasing becomes more common. | Applications jumped from around 3,000 per month to 18,028 in March 2023 before falling to 140 in May, as expected, but leasing peaked around 59% in mid-2024, dropped to about 25% in late 2025, and recovered to 45–48% in 2026. |
| 10 | Three variables | Did system size differ between customer-owned and third-party systems, and did that change across the two periods? (Size affects total cost, so this sets the context for questions 5 and 6.) | S1, S3, S4, S9 | system_size_ac_kw, tpo, after_cutoff | Median size for each ownership-by-period group (4 groups), with n per group | Grouped box plots: ownership on the x-axis, colored by period | I expect leased systems to be slightly larger than customer-owned systems, but I'm less sure whether that changes after NEM 3.0. | I expected leased systems to be larger, but their median size was 4.4 kW compared to 5.4 kW for owned systems before NEM 3.0, and owned systems got smaller afterward while leased systems stayed relatively consistent. |
| 11 | Three variables | For customer-owned systems, how does total cost rise with system size, and did that relationship shift after April 14, 2023? | S1, S2, S4, S5 | total_system_cost, system_size_ac_kw, after_cutoff (tpo = 0) | Median cost by size band (e.g. each 2 kW) for each period, with n per band | Scatter plot of cost against size, colored by period, with a median line per period | I expect larger systems to cost more overall, with potentially higher costs for similarly sized systems after NEM 3.0. | Larger systems generally cost more, and costs increased after the April 14, 2023 cutoff across nearly every size group, with 4–6 kW systems increasing from $21,888 to $30,325, as expected. |
| 12 | Three variables (place) | Across ZIP codes in SDG&E territory, how did the third-party ownership rate and the median cost per watt AC change between the two periods? | S2, S3, S4, S6, S7 | service_zip, tpo, cost_per_watt_ac, after_cutoff | For each ZIP: third-party share (%) and median cost per watt (customer-owned) before and after, with n per ZIP and period; ZIPs with fewer than 30 rows in a period flagged | Dot plot of ZIPs ranked by change, one dot per period joined by a line | I expect leasing rates to vary by ZIP code because of differences in income and access to financing, with leasing increasing in most areas but not equally. | Leasing increased in every one of the 89 ZIP codes with enough data (smallest rise 3.6 percentage points), but the increases varied, with ZIP code 92128 rising 37 percentage points compared to 7 percentage points in 92067, which matched my expectations. |

**Coverage:**
- One variable: questions 1–4.
- Two variables: questions 5–7.
- Three variables: questions 10–12.
- Time: questions 8–9.
- Place (ZIP): question 12.

Every part S1–S9 is served by at least one question.

## Alternative explanations (Prompt 6.3)

Your interpretations are recorded as written. Each check below is named but has not been run. Numbers in the explanations come only from tables already made (output/tables).

### Sub-question 6. Your interpretation: "cost per watt for customer-owned systems was higher after the cutoff, $4.40 vs $5.62."

| # | Alternative explanation | Kind | Check that would tell it apart |
|---|---|---|---|
| 6a | **System size mix.** Customer-owned systems were smaller after the cutoff (median 5.40 kW before, n = 72,943, vs 4.99 kW after, n = 20,682; table 10). If part of a system's cost is fixed (permits, labor, design), smaller systems cost more per watt, so the period medians can differ even if the price for a given size did not change. | A third variable linked to both | Compare median cost per watt AC by size band and period (as in table 11, but for cost per watt). If the gap stays near $1.22 within each band, size mix does not explain it; if it shrinks a lot, it does. |
| 6b | **What the reported cost includes.** Total System Cost is "as reported by the applicant", and the Data Key says the cost components "vary". If more customers after the cutoff added batteries or other equipment and reported a bundled price on the PV application, cost per watt would rise without the solar price rising. | How the variable was measured | In the raw file, link each customer-owned PV application to any Battery Energy Storage application at the same Location ID, then compare cost per watt for PV-only and paired sites before and after. |
| 6c | **A trend that was already under way, plus the deadline rush.** Monthly medians were already rising before the cutoff (4.22 in Sep 2021, n = 1,719, to 4.65 in Jan 2023, n = 3,623; table 8). The "before" group is also weighted toward Mar–Apr 2023 (25,167 of 70,767 rows with a cost), when monthly medians were 4.35 and 4.38. A trend, or the mix of rows filed during the rush, could produce a gap at the cutoff without a jump at the cutoff. | How rows came to be in the data (timing) | Compare the after-period median with (i) the before-period median excluding Mar–Apr 2023 and (ii) the 2021–2022 monthly trend carried forward to 2023–2026. |

### Sub-question 7. Your interpretation: "The third-party share was higher after the cutoff, 19.9% vs 43.3%."

| # | Alternative explanation | Kind | Check that would tell it apart |
|---|---|---|---|
| 7a | **Installer mix.** If installers that mostly sell leases and PPAs took a larger part of the market after the cutoff, the share would rise even if each installer's mix of offers did not change. | A third variable linked to both | From the raw file (Installer Name, standardized), compare each large installer's third-party share before and after, and each installer's share of all applications. A rise within installers points away from installer mix. |
| 7b | **Other timing drivers besides the cutoff.** The monthly share moves at other dates too: it reached about 59% in Jul 2024 (n = 956) and fell to 24.48% in Dec 2025 (n = 1,262) before returning to 42.41% in Feb 2026 (n = 823) (table 9). Financing costs, federal tax-credit timing or installer promotions could drive these moves, and some of them overlap the after-period. | A third variable linked to both (time) | Compare the share in the three months right after the cutoff with later periods, and look for steps at dates other than April 2023 (for example around December 2025). A single step at the cutoff that holds afterward would point to the cutoff; several steps would point to other drivers. |
| 7c | **Composition of the before group (the deadline rush).** Mar–Apr 2023 adds 31,681 of the 91,056 before-period rows, with a third-party share of 16.6% (5,268 third-party rows), below most earlier months. The rush lowers the before-period share, which widens the gap. Also, 942 blank-ownership (non-NEM) rows from the after period were dropped in cleaning, which changes the after-period denominator. | How rows came to be in the data | Recompute the before-period share using only months before January 2023, and recompute the after-period share counting the 942 non-NEM rows as unknown (shown separately). |

## Check results

Checks run by scripts/06_checks.R; tables in output/tables/check_*.csv. "What I found" is the analyst's wording.

| Check | Table | What I found |
|---|---|---|
| 6a | check_6a_cost_per_watt_by_size_band_period.csv | Cost per watt was higher after the cutoff in all 12 size bands, with increases ranging from $0.59 to $1.70, so differences in system size alone do not explain the overall increase. |
| 6c | check_6c_cost_per_watt_before_without_rush.csv | Excluding the March–April rush only increased the before-period median from $4.40 to $4.42/W, so the rush had little effect on the cost comparison. |
| 7c | check_7c_third_party_share_before_without_rush.csv | Leasing increased from 21.6% before the cutoff, excluding the rush, to 43.3% afterward, or 42.2% when including unknown ownership in the denominator, so the increase holds under both adjustments. |
| 7a | check_7a_third_party_share_by_installer.csv, check_7a_within_between_decomposition.csv | About 52% of the increase came from changes in leasing rates within installer groups and 44% from changes in installer market share, suggesting that sales managers should pay attention to both their financing options and their competitors. |
| M (missing values) | check_m_missing_values_where.csv, check_m_missing_values_effect.csv | The cost-per-watt gap in Check M was $1.29 compared to $1.22 in the main analysis, a difference of only $0.07/W, suggesting that the finding was relatively stable under this check. |

## Next steps

| Check | What it would do | Status |
|---|---|---|
| 6b | Link each customer-owned PV application to any Battery Energy Storage application at the same Location ID in the raw file (read-only), then compare cost per watt AC for PV-only and paired sites before and after the April 14, 2023 cutoff. | Not run. |

Checks 6a, 6c, 7c, 7a and M were run by scripts/06_checks.R; results are in output/tables/check_*.csv. Check M (added 2026-12-18 for the course's "missing and unusual values" requirement) counts customer-owned rows without a cost by reason and period, and recomputes the customer-owned medians with the values set missing in cleaning steps 3, 4 and 19 put back from the raw file (read-only).
