# How NEM 3.0 changed residential solar costs and ownership in SDG&E territory

**Author:** Vince Magsayo

## Reports

- Static report: [report/main.pdf](report/main.pdf) (compiled in Overleaf from `report/main.tex`)
- Interactive report: https://vmagsayo.github.io/buan314-370-project-magsayo/ (source: `docs/index.html`)

Recorded presentation waived per Dr. Levkoff.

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
