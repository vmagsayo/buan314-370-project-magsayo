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
| 1 | One variable | How are total system costs spread for customer-owned systems: where is the median, how wide is the middle half, and how long are the tails? | S1, S5 | total_system_cost (tpo = 0) | Median, 25th and 75th percentiles, minimum and maximum, n = rows with a cost | Histogram, cost on the x-axis | A typical system costs around $20,000–$30,000, but prices will vary quite a bit. | |
| 2 | One variable | How is cost per watt AC spread for customer-owned systems, and what share sits at the extremes (below $1.50, above $15)? | S2, S5 | cost_per_watt_ac (tpo = 0) | Median, quartiles, share and count below $1.50 and above $15, n | Histogram with the median marked | I expect most systems to be around $4–$5/W, with a fairly wide spread. | |
| 3 | One variable | How large are the systems, from 0.29 to 50 kW AC? | S9 | system_size_ac_kw | Median, quartiles and n, for all rows and for customer-owned rows | Histogram | I expect most systems to be around 5–8 kW, with a few much larger ones. | |
| 4 | One variable | What share of all applications is third-party owned? | S3, S6 | tpo | Share with tpo = 1 (%), with the count and the total n | Single bar split into owned and third-party | I expect around a third of customers to lease or use a PPA. | |
| 5 | Two variables | Did the median total system cost of customer-owned systems differ between applications received on or before April 14, 2023 and after? | S1, S4, S5 | total_system_cost, after_cutoff (tpo = 0) | Median and quartiles in each period, difference in medians ($), n per period | Side-by-side box plots, one per period | I expect median total cost to increase after NEM 3.0 because customers may be installing batteries or more expensive systems. | |
| 6 | Two variables | Did the median cost per watt AC of customer-owned systems differ between the two periods? | S2, S4, S5 | cost_per_watt_ac, after_cutoff (tpo = 0) | Median and quartiles per period, difference ($ per watt), n per period | Side-by-side box plots | I expect cost per watt to increase slightly after NEM 3.0. | |
| 7 | Two variables | Did the third-party ownership rate differ between the two periods? | S3, S4, S6 | tpo, after_cutoff | Third-party share (%) per period, with counts and n per period; difference in percentage points | Two bars, one per period, labeled with % and n | I expect third-party ownership to remain significantly higher after cleaning because owning solar became less financially attractive under NEM 3.0. | |
| 8 | Time | Month by month, how did the median cost per watt AC of customer-owned systems move from September 2021 to July 2026, and is the change at April 2023 a step or part of a trend? | S2, S4, S8 | cost_per_watt_ac, received_year, received_month (tpo = 0) | Median per received month, with n per month | Line chart by month, with a vertical line at April 2023 | I expect a gradual change in cost per watt rather than an immediate jump. | |
| 9 | Time | Month by month, how did the third-party ownership rate and the number of applications move over the same period? | S3, S4, S6, S8 | tpo, received_year, received_month | Third-party share (%) and application count per month, with n | Line chart of the share over a bar chart of monthly counts, with a vertical line at April 2023 | I expect applications to spike before the April 14 deadline and drop significantly afterward, while leasing becomes more common. | |
| 10 | Three variables | Did system size differ between customer-owned and third-party systems, and did that change across the two periods? (Size affects total cost, so this sets the context for questions 5 and 6.) | S1, S3, S4, S9 | system_size_ac_kw, tpo, after_cutoff | Median size for each ownership-by-period group (4 groups), with n per group | Grouped box plots: ownership on the x-axis, colored by period | I expect leased systems to be slightly larger than customer-owned systems, but I'm less sure whether that changes after NEM 3.0. | |
| 11 | Three variables | For customer-owned systems, how does total cost rise with system size, and did that relationship shift after April 14, 2023? | S1, S2, S4, S5 | total_system_cost, system_size_ac_kw, after_cutoff (tpo = 0) | Median cost by size band (e.g. each 2 kW) for each period, with n per band | Scatter plot of cost against size, colored by period, with a median line per period | I expect larger systems to cost more overall, with potentially higher costs for similarly sized systems after NEM 3.0. | |
| 12 | Three variables (place) | Across ZIP codes in SDG&E territory, how did the third-party ownership rate and the median cost per watt AC change between the two periods? | S2, S3, S4, S6, S7 | service_zip, tpo, cost_per_watt_ac, after_cutoff | For each ZIP: third-party share (%) and median cost per watt (customer-owned) before and after, with n per ZIP and period; ZIPs with fewer than 30 rows in a period flagged | Dot plot of ZIPs ranked by change, one dot per period joined by a line | I expect leasing rates to vary by ZIP code because of differences in income and access to financing, with leasing increasing in most areas but not equally. | |

**Coverage:**
- One variable: questions 1–4.
- Two variables: questions 5–7.
- Three variables: questions 10–12.
- Time: questions 8–9.
- Place (ZIP): question 12.

Every part S1–S9 is served by at least one question.
