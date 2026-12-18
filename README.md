# How NEM 3.0 changed residential solar costs and ownership in SDG&E territory

**Author:** Vince Magsayo
**Course:** BUAN 314 / 370

## Links

- Report: _[link to report — to be added]_
- Presentation: _[link to presentation — to be added]_
- Website (docs/): _[link — to be added]_

## Data

SDG&E portion of the California DG Stats *Interconnected Applications* data set
(https://www.californiadgstats.ca.gov/downloads/). The raw file is not stored in this
repository; a download script in `scripts/` will fetch it into `data/raw/`.

## Folder layout

| Folder | Contents |
|---|---|
| `data/raw/` | Raw download (not committed, never edited) |
| `data/processed/` | Processed data produced by numbered scripts |
| `scripts/` | Numbered R scripts, run in order |
| `documentation/` | Proposal, provenance, audit, codebook, wrangling log, prompt log, postmortem |
| `output/tables/`, `output/figures/` | Script outputs |
| `report/`, `presentation/`, `docs/` | Final report, slides and website |

## Reproducing

Open `buan314-370-project-magsayo.Rproj` in RStudio, run `renv::restore()`, then run the
scripts in `scripts/` in numeric order.
