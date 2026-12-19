# How NEM 3.0 changed residential solar costs and ownership in SDG&E territory

**Author:** Vince Magsayo

**Postmortem:** [documentation/postmortem.md](documentation/postmortem.md) (evidence tally: [documentation/postmortem_evidence.md](documentation/postmortem_evidence.md))

## Problem statements

1. **Descriptive.** A residential solar sales manager wants to compare median system costs ($ and $ per watt AC) for customer-owned systems and third-party ownership rates (%) for applications received on or before April 14, 2023 vs. after, to set quoted prices closer to the market median and decide which financing option to lead with. The data covers SDG&E territory (San Diego and southern Orange County) from September 2021 to July 2026 by received date, with one row per approved residential NEM PV interconnection application (systems up to 50 kW AC).
2. **Predictive.** A residential solar sales manager wants to predict the total cost ($) of a customer-owned system and the probability (0 to 1) of third-party ownership based on system size (kW AC), application received date, and ZIP code, so sales reps can set prices closer to predicted market costs and determine which financing option to present first when preparing a quote. The data covers SDG&E territory (San Diego and southern Orange County) from September 2021 to July 2026 by received date, with one row per approved residential NEM PV interconnection application (systems up to 50 kW AC).
3. **Prescriptive.** A residential solar sales manager wants to determine how many sales rep hours per week to allocate toward customer-owned versus third-party-owned offers to maximize monthly gross profit ($), given available rep hours and a target payback period in years for customer-owned systems. This would use data from SDG&E territory (San Diego and southern Orange County) from September 2021 to July 2026 by received date, with one row per approved residential NEM PV interconnection application (systems up to 50 kW AC), alongside internal company data on close rates, gross profit per deal, and rep hours per deal.

## Reports

- Static report: [report/main.pdf](report/main.pdf) (compiled in Overleaf from `report/static/main.tex`)
- Interactive report: https://vmagsayo.github.io/buan314-370-project-magsayo/ (source: `docs/index.html`)

Slides: [presentation/slides.pdf](presentation/slides.pdf). Recorded presentation waived per Dr. Levkoff.

## Data

SDG&E portion of the California DG Stats *Interconnected Applications* data set
(https://www.californiadgstats.ca.gov/downloads/). The raw file is not stored in this
repository: `scripts/01_download.R` fetches it into `data/raw/`. The processed file is not
stored either: `scripts/03_clean.R` rebuilds it in `data/processed/` from the raw file.
Run the numbered scripts in order to reproduce both.

## How to reproduce

1. Install **R 4.6.1** (the version used; see `documentation/versions.md`).
2. Clone this repository and open the project folder in R (or RStudio, via `buan314-370-project-magsayo.Rproj`). renv activates automatically from `.Rprofile`.
3. Install the pinned package versions:
   ```r
   renv::restore()
   ```
4. Run everything, from download to models:
   ```r
   source("run_all.R")
   ```
   `run_all.R` runs the scripts in `scripts/` in order, prints each step's name and time, and stops at the first error. Outputs go to `output/tables/` and `output/figures/`; `scripts/04_validate.R` should report "All 17 tests passed."

**Data note.** The data are downloaded from California DG Stats (https://www.californiadgstats.ca.gov/downloads/) by `scripts/01_download.R` and are used under that site's terms of use. Neither the raw data nor the processed file is stored in this repository; both are rebuilt on your machine. The download is about 170 MB (zip), plus the unzipped files.

**Run time.** A full run of `run_all.R` took 2.3 minutes on 2026-12-18, with the raw files already downloaded (see `documentation/replication_log.md`). The fresh-copy run, which includes the download, took 2.4 minutes.

## Scripts

Run in this order by `run_all.R`. Each script's role and files are taken from its header and the paths it reads and writes.

| Script | What it does | Reads | Writes | Packages |
|---|---|---|---|---|
| `scripts/00_setup.R` | Loads the packages the project uses | — | — | tidyverse, plotly, janitor |
| `scripts/01_download.R` | Downloads the DG Stats data set, Data Key and Read Me; records sizes, SHA-256 checksums, rows and columns | californiadgstats.ca.gov | `data/raw/`, `documentation/data_provenance.md`, `documentation/raw_files_manifest.csv` | readr, openssl |
| `scripts/02_audit.R` | Profiles every column of the raw SDG&E file and lists problems with counts (changes nothing) | `data/raw/` | `documentation/data_audit.md` | readr, dplyr, readxl |
| `scripts/03_clean.R` | Applies the approved cleaning steps, checking each row count against the plan | `data/raw/` | `data/processed/sdge_residential_nem_pv_clean.csv`, `documentation/wrangling_log.md` | readr, dplyr |
| `scripts/04_validate.R` | 17 tests of the processed file against the codebook and wrangling log | `data/processed/`, `documentation/codebook.md`, `documentation/wrangling_log.md` | — | readr |
| `scripts/05_explore.R` | Summary table for each exploration sub-question, plus the correlation matrix | `data/processed/`, `documentation/codebook.md` | `output/tables/table_*.csv` | readr, dplyr, tidyr |
| `scripts/06_checks.R` | Checks 6a, 6c, 7c, 7a and M (missing values) | `data/processed/`, `data/raw/` (read-only) | `output/tables/check_*.csv` | readr, dplyr, tidyr |
| `scripts/fig_style.R` | Figure style and fixed category colors | — | `docs/project_colors.css` | ggplot2 |
| `scripts/07_figures.R` | Figures 1–6 (PNG and PDF; plot objects as .rds, not committed, for the slides) | `data/processed/`, `output/tables/`, `documentation/codebook.md` | `output/figures/fig_01`–`fig_06` | readr, dplyr, ggplot2, scales |
| `scripts/08_models.R` | Models 1–2: coefficients, fit, equations, checks, scenarios with range flags, figures 7–9, derived numbers quoted in the report | `data/processed/` | `output/tables/model_*.csv`, `output/figures/fig_07`–`fig_09` | readr, dplyr, ggplot2 (via fig_style.R), scales |
| `scripts/09_html_data.R` | Aggregated tables (no group under 30 rows) written into the interactive report | `data/processed/`, `output/tables/`, `docs/project_colors.css`, `documentation/codebook.md` | `docs/index.html` (data and color blocks only) | readr, dplyr, jsonlite |
| `scripts/11_report_appendix.R` | Key-variable table and Appendices A–B (codebook, wrangling log) for the LaTeX report | `documentation/codebook.md`, `documentation/wrangling_log.md` | `report/static/key_variables.tex`, `appendix_codebook.tex`, `appendix_wrangling.tex` | base R only |
| `scripts/12_slides.R` | Earlier R-built slide deck (title slide, problem statements, Figures 1–9, recommendation). **Not run by `run_all.R`**: `presentation/slides.pdf` is now the deck designed in the Claude coaching chat from `output/figures`, and running this script would overwrite it | `output/figures/fig_*.rds`, `documentation/proposal.md`, `documentation/report_text.md` | `presentation/slides.pdf` | ggplot2, grid |
| `scripts/10_number_audit.R` | Checks every number in the LaTeX report against the saved outputs (runs last) | `report/static/main.tex`, `output/tables/`, `documentation/` | `documentation/number_audit.md` | base R only |

## Folder map

```
run_all.R                 master script (runs everything in order)
data/raw/                 downloaded source files (not in the repository; rebuilt by 01_download.R)
data/processed/           cleaned data (not in the repository; rebuilt by 03_clean.R)
scripts/                  numbered R scripts (see the table above)
output/tables/            CSV tables from scripts 05, 06 and 08
output/figures/           figures 1-9 as PNG and PDF
report/main.pdf           static report, compiled in Overleaf
report/static/            LaTeX source: main.tex, references.bib, figures/, generated tables
docs/                     interactive report (index.html), published with GitHub Pages
documentation/            proposal, provenance, audit, cleaning plan, codebook, wrangling log,
                          EDA, model and HTML plans, number audit, replication log, versions,
                          prompt log, postmortem and its evidence, final audit
presentation/             slides.pdf (recording waived per Dr. Levkoff)
renv/, renv.lock          pinned R package versions
```

## AI use statement

I used Claude Code to write R scripts, generate figures, run statistical models, and maintain documentation. I used Claude to help plan prompts, evaluate decisions, check results, identify errors, and develop and review my interpretations. My AI interactions are documented in `prompt_log.md`. I also used ChatGPT to help evaluate my analytical decisions and draft and refine the wording of my findings, model expectations and interpretations, recommendations, limitations, introduction, executive summary, next steps, and project reflections. I made the final decisions and reviewed the AI-assisted drafts for accuracy.
