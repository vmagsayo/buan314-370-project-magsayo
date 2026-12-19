# Replication log

## 2026-12-18: fresh-copy test (Part 9)

**Setup.**
- Cloned https://github.com/vmagsayo/buan314-370-project-magsayo at commit 547ab82 into a temporary folder outside the project.
- Added `run_all.R`, which was not yet committed.
- Moved the committed `output/tables` and `output/figures` aside so every output had to be regenerated.
- `data/raw` and `data/processed` started empty.
- Packages came from the project's existing renv library (linked, not reinstalled), so `renv::restore()` itself was not exercised. `renv::status()` in the project reported no issues.

**Run.** `Rscript run_all.R` finished with no errors in **2.4 minutes**.

| Step | Time |
|---|---|
| 00_setup.R | 3.4 s |
| 01_download.R (full download from DG Stats) | 47.0 s |
| 02_audit.R | 58.6 s |
| 03_clean.R | 12.2 s |
| 04_validate.R | 2.0 s, **All 17 tests passed** |
| 05_explore.R | 1.9 s |
| 06_checks.R | 2.8 s |
| fig_style.R | 1.4 s |
| 07_figures.R | 4.5 s |
| 08_models.R | 7.3 s |
| 09_html_data.R | skipped (planned, not written yet) |

**Comparison with the project copy.**

| Item | Result |
|---|---|
| CSV tables in output/tables | 27 produced; **all 27 byte-identical** to the project's copies |
| Figures | all 12 produced (6 PNG + 6 PDF); the 6 PNGs are byte-identical; the 6 PDFs differ only in their embedded creation/modification date |
| Processed data file | byte-identical (127,548 rows) |
| Raw files | all 8 downloaded files byte-identical; checksums match the manifest |
| Tracked documents rewritten by the run | data_audit.md, data_provenance.md, raw_files_manifest.csv and wrangling_log.md differ only in run/download timestamps |

## Rerun after Parts 10–11 (2026-12-18)

**Setup.** `Rscript run_all.R` in the project folder at commit 3ad52cb (data already present, so 01_download.R skipped the downloads after checking checksums). `run_all.R` now runs 12 steps: 00–08, fig_style.R, **09_html_data.R** and **10_number_audit.R**.

**Run.** Finished with no errors in **2.3 minutes**.

| Step | Time |
|---|---|
| 00_setup.R | 1.8 s |
| 01_download.R (files present, checksums verified) | 18.3 s |
| 02_audit.R | 58.3 s |
| 03_clean.R | 12.0 s |
| 04_validate.R | 2.8 s, **All 17 tests passed** |
| 05_explore.R | 2.0 s |
| 06_checks.R | 4.1 s |
| fig_style.R | 1.7 s |
| 07_figures.R | 7.7 s |
| 08_models.R | 7.3 s |
| 09_html_data.R | 19.7 s |
| 10_number_audit.R | 1.3 s, 343 numbers checked: 325 match, 18 flagged as derived or rounded (each with a note), **0 mismatches** |

**Comparison with the files before the run (SHA-256).**

| Item | Result |
|---|---|
| docs/index.html | **byte-identical** |
| CSV tables in output/tables (27) | all byte-identical |
| Processed data file | byte-identical |
| Figure PNGs (6) | all byte-identical |
| Figure PDFs (6) | differ only in their embedded creation date |
| Tracked documents rewritten by the run | data_audit.md, data_provenance.md, wrangling_log.md and number_audit.md differ only in run timestamps; these were restored to the committed versions |

## Rerun after closing the build-work gaps (2026-12-18)

**Run.** `Rscript run_all.R` (now including `scripts/11_report_appendix.R`) finished with no errors in **2.3 minutes**. The raw files were already downloaded.

- Validation: All 17 tests passed.
- Number audit: 391 numbers checked, 371 match, 20 derived (each sourced in `output/tables/report_derived_numbers.csv`), 0 flagged.
- `docs/index.html`, all CSVs in `output/tables/` and the generated `.tex` files in `report/static/`: 41 files, byte-identical before and after the run (SHA-256).
- The live GitHub Pages copy is byte-identical to `docs/index.html`.
- Files that changed only in their timestamp were restored with `git checkout`: the four documentation files that record a run time, and the figure PDFs, which embed a creation date.

## 2026-12-18: second fresh-copy test (final repository)

**Setup.**
- Cloned https://github.com/vmagsayo/buan314-370-project-magsayo at commit 5fd4ca2 into a temporary folder outside the project.
- Moved the committed `output/tables` and `output/figures` aside so every table and figure had to be regenerated.
- `data/raw` and `data/processed` started empty.
- Packages came from the project's existing renv library (linked, not reinstalled), so `renv::restore()` itself was not exercised.

**Run.** `Rscript run_all.R` finished with no errors in **2.8 minutes**.

| Step | Time |
|---|---|
| 00_setup.R | 2.2 s |
| 01_download.R (full download from DG Stats) | 46.6 s |
| 02_audit.R | 59.9 s |
| 03_clean.R | 11.7 s |
| 04_validate.R | 2.0 s, **All 17 tests passed** |
| 05_explore.R | 1.8 s |
| 06_checks.R | 3.0 s |
| fig_style.R | 1.5 s |
| 07_figures.R | 5.6 s |
| 08_models.R | 8.7 s |
| 09_html_data.R | 19.5 s |
| 11_report_appendix.R | 1.1 s |
| 10_number_audit.R | 1.3 s, 413 numbers checked, 0 flagged |

`scripts/12_slides.R` is not part of `run_all.R` (the committed slides are the deck from the coaching chat).

**Comparison.**

| Item | Result |
|---|---|
| CSV tables in output/tables | 37 produced; **all 37 byte-identical** to the committed copies |
| Figure PNGs | 9 produced; **all 9 byte-identical** |
| Figure PDFs | 9 produced; differ only in the embedded creation date |
| `docs/index.html` | regenerated **byte-identical** to the committed file |
| `report/static/` generated tables (key variables, codebook and wrangling appendices) | regenerated **byte-identical** |
| Processed data file | **byte-identical** to the project's copy |
| Raw files (8) | same names, sizes and SHA-256 checksums as `raw_files_manifest.csv`; only the download times differ |
| Documentation files rewritten by scripts | differ only in run or download timestamps; number-audit statuses identical |

**Not covered.** `renv::restore()` on a machine without the library; `scripts/12_slides.R` (not run).
