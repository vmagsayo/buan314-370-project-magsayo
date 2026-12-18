# Proposal: How NEM 3.0 changed residential solar costs and ownership in SDG&E territory

**Author:** Vince Magsayo
**Data source:** California DG Stats, *Interconnected Applications* data set, SDG&E portion
(https://www.californiadgstats.ca.gov/downloads/)
**Decision:** GO

## Problem statements

### 1. Descriptive (What happened?)
A residential solar sales manager wants to compare median system costs ($ and $ per watt AC) for customer-owned systems and third-party ownership rates (%) for applications received on or before April 14, 2023 vs. after, to set quoted prices closer to the market median and decide which financing option to lead with. The data covers SDG&E territory (San Diego and southern Orange County) from September 2021 to August 2026 by received date, with one row per approved residential PV interconnection application.

### 2. Predictive (What could happen?)
A residential solar sales manager wants to predict the total cost ($) of a customer-owned system and the probability (0 to 1) of third-party ownership based on system size (kW AC), application received date, and ZIP code, so sales reps can set prices closer to predicted market costs and determine which financing option to present first when preparing a quote. The data covers SDG&E territory (San Diego and southern Orange County) from September 2021 to August 2026 by received date, with one row per approved residential PV interconnection application.

### 3. Prescriptive (What should be done?)
A residential solar sales manager wants to determine how many sales rep hours per week to allocate toward customer-owned versus third-party-owned offers to maximize monthly gross profit ($), given available rep hours and a target payback period in years for customer-owned systems. This would use data from SDG&E territory (San Diego and southern Orange County) from September 2021 to August 2026 by received date, with one row per approved residential PV interconnection application, alongside internal company data on close rates, gross profit per deal, and rep hours per deal.

## Targets
- **Regression:** Total System Cost ($), customer-owned systems only.
- **Classification:** Third Party Owned (Yes = 1, No = 0).
- System Size AC was dropped as a target because its only strong correlates were near-copies of it or inputs to its calculation.

## Data source scorecard

| # | Criterion | Score | Evidence | Resolution (for concerns) |
|---|---|---|---|---|
| 1 | Access | Pass | Free public download from the California DG Stats downloads page, no login or payment; downloaded October 2026. | |
| 2 | License | Concern | The terms of use (Version 1, 2016) restrict extraction except for NEM purposes, but they describe a login platform for authorized users at californiadgstats.org. The data files are posted publicly at californiadgstats.ca.gov under CPUC Decision D.14-11-001, and the downloads page's only usage guidance is "Please use your best discretion when using and making representations from this data." | Email dgstats@energy-solution.com to confirm academic use; keep the raw file out of the repository and use a download script instead. |
| 3 | Relevance | Pass | Contains the descriptive outcomes (Total System Cost, Cost/Watt, Third Party Owned), both predictive targets, and drivers (System Size AC, App Received Date, Service Zip). | |
| 4 | Granularity | Pass | One row is one interconnection application for one technology type, matching the statement's unit. | |
| 5 | Size | Pass | 128,225 residential PV rows received September 2021 to August 2026. | |
| 6 | Variable mix | Pass | Numeric: Total System Cost, System Size AC, Cost/Watt. Categorical: Third Party Owned (two categories), Service Zip. | |
| 7 | Correlation | Pass | Total System Cost vs. System Size AC, customer-owned rows: r = 0.662 (n = 93,383). Third Party Owned vs. received after cutoff: r = 0.238 (n = 127,332). | |
| 8 | Documentation | Concern | Data Key and Read Me provided, but the Read Me dates from 2020, and "NBT" and the Interconnection Program codes are undefined. | Mark these UNDOCUMENTED in the codebook; ask the publisher for definitions. |
| 9 | Provenance | Pass | SDG&E collects the data through online interconnection applications; the utilities submit it monthly to Energy Solutions, which tests and publishes it for the CPUC (D.14-11-001). | |
| 10 | Privacy and ethics | Concern | No homeowner names (self-installer rows carry the placeholder "Self Installer"); the file includes installer business contact fields. | Drop Installer Phone, Installer City, Installer Zip and CSLB Number at load. |
| 11 | Room to grow | Concern | Rep hours, close rates and gross profit per deal (the prescriptive lever and inputs) are not in the data. | Use internal company data or clearly labeled assumed values for the prescriptive analysis. |
