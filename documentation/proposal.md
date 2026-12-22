# Proposal

**Project:** How NEM 3.0 changed residential solar costs and ownership in SDG&E territory
**Author:** Vince Magsayo
**Decision:** GO

## Problem statements

### 1. Descriptive
A residential solar sales manager wants to compare median system costs ($ and $ per watt AC) for customer-owned systems and third-party ownership rates (%) for applications received on or before April 14, 2023 vs. after, to set quoted prices closer to the market median and decide which financing option to lead with. The data covers SDG&E territory (San Diego and southern Orange County) from September 2021 to July 2026 by received date, with one row per approved residential NEM PV interconnection application (systems up to 50 kW AC).

### 2. Predictive
A residential solar sales manager wants to predict the total cost ($) of a customer-owned system and the probability (0 to 1) of third-party ownership based on system size (kW AC), application received date, and ZIP code, so sales reps can set prices closer to predicted market costs and determine which financing option to present first when preparing a quote. The data covers SDG&E territory (San Diego and southern Orange County) from September 2021 to July 2026 by received date, with one row per approved residential NEM PV interconnection application (systems up to 50 kW AC).

### 3. Prescriptive
A residential solar sales manager wants to determine how many sales rep hours per week to allocate toward customer-owned versus third-party-owned offers to maximize monthly gross profit ($), given available rep hours and a target payback period in years for customer-owned systems. This would use data from SDG&E territory (San Diego and southern Orange County) from September 2021 to July 2026 by received date, with one row per approved residential NEM PV interconnection application (systems up to 50 kW AC), alongside internal company data on close rates, gross profit per deal, and rep hours per deal.

## Sources considered

| Source | Address | Status |
|---|---|---|
| California DG Stats, Interconnected Applications data set (SDG&E portion) | https://www.californiadgstats.ca.gov/downloads/ | Chosen |

## Data source scorecard

| Criterion | Score | Evidence | Resolution |
|---|---|---|---|
| Access | Pass | Public download from https://www.californiadgstats.ca.gov/downloads/ with no login or payment; I downloaded the SDG&E file myself in October 2026. | |
| License | Concern | The 2016 terms of use restrict extraction to NEM purposes, but the files are publicly posted under CPUC Decision D.14-11-001. | Emailed dgstats@energy-solution.com on 12/17/2026 to confirm academic use; the raw file stays out of the repository and a download script replaces it. |
| Relevance | Pass | Contains Total System Cost, Third Party Owned, System Size AC, App Received Date and Service Zip. | |
| Granularity | Pass | One row is one SDG&E interconnection application for one technology type; residential PV rows match my unit. | |
| Size | Pass | 127,548 rows in scope after cleaning (data/processed/sdge_residential_nem_pv_clean.csv, scripts/03_clean.R); 90,477 are customer-owned with a cost (after step 19). | |
| Variable mix | Pass | Numeric: Total System Cost, System Size AC, Cost/Watt. Categorical: Third Party Owned (Yes/No), Service Zip, Installer Name. | |
| Correlation | Pass | Total System Cost vs System Size AC r = 0.662 (n = 93,383, customer-owned rows); Third Party Owned vs after cutoff r = 0.238 (n = 127,332). | |
| Documentation | Concern | The current Read Me is dated 03-03-2025 and the Data Key 12-03-2026. Checked in the current Data Key: "NBT" (one of three NEM Tariff values in the SDG&E file, 67,576 rows) is not defined; it appears only in passing in an SCE inverter note. None of the 35 Interconnection Program codes in the SDG&E file has a definition; a few names (NEM-V, RES-BCT, SOMAH) are mentioned in other fields' notes but no code list is given. | Ask the support address (dgstats@energy-solution.com) for the NEM Tariff and Interconnection Program code definitions. |
| Provenance | Pass | SDG&E collects applications; utilities submit them monthly to Energy Solutions, which publishes them for the CPUC under Decision D.14-11-001 (downloads page). | |
| Privacy and ethics | Concern | The file includes installer phone, city, zip and CSLB number. | These columns are dropped at load. |
| Room to grow | Concern | Rep hours, close rates and gross profit per deal are not in the data. | They would come from the installer's own records. |

Note (Dec 18): Installer Name was used in check 7a but not kept in the processed data; final correlations are r = 0.751 (cost–size, n = 90,477) and r = 0.240 (tpo–after_cutoff, n = 127,548).

Note (Dec 22): DG Stats approved academic use on Dec 21, 2026, given proper citation and dating; see data_provenance.md.
