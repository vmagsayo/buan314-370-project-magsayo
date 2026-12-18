# Plan for the interactive HTML report (Part 7.5)

Built in Part 11 (2026-12-18): `docs/index.html` (1,661,337 bytes) with its data written by `scripts/09_html_data.R`. Published with GitHub Pages from `/docs` on main (turned on 2026-12-18 with your approval): https://vmagsayo.github.io/buan314-370-project-magsayo/

## Purpose

"A residential solar sales manager in SDG&E's service territory can use the explorer to understand how solar pricing and customer financing preferences have changed since the April 14, 2023 cutoff and better tailor their sales strategy to different markets."

## Approach: one hand-written file

CLAUDE.md says the interactive report is "one hand-written HTML file with its CSS and JavaScript inside it. No page generators, no notebooks exported to HTML, no libraries loaded from the web", and that it shows the figures "rebuilt in its own CSS and JavaScript".

| Option | Decision | Reason |
|---|---|---|
| plotly (R) + htmlwidgets, saved with `saveWidget(selfcontained = TRUE)` | Not used | htmlwidgets generates the page, and plotly.js (about 3.5 MB) is a third-party library: both conflict with CLAUDE.md. |
| crosstalk (linked filters between widgets) | Not used | Works only through htmlwidgets, so same conflict. It also ships the row-level data to the browser, which breaks the data rule below. |
| **Hand-written `docs/index.html` with inline CSS, inline JavaScript and inline SVG charts** | **Planned** | Meets CLAUDE.md, has no outside libraries, and can hold only aggregated tables. |

- **R's role.** R builds only the data. A numbered script (`scripts/09_html_data.R`) writes the aggregated tables as JSON with **jsonlite**, which is already installed.
- **Where the data goes.** The script then pastes the JSON between two markers inside `docs/index.html`, the same way `01_download.R` fills `data_provenance.md`:
  - `<!-- BEGIN DATA 09_html_data.R -->` … `<!-- END DATA -->`
  - The data sits inside `<script type="application/json">` blocks.
  - Everything else in the file is written by hand.
- **Colors.** They come from `docs/project_colors.css`. Because the report must be one file, its `:root { … }` block is copied into the page's `<style>` (also between markers, by the same script), so the colors match the R figures exactly.
- **Packages.** No new packages are needed: plotly, htmlwidgets, crosstalk and jsonlite are all already installed. Nothing will be installed without asking.

## Data rule

The license is scored CONCERN, so:

1. **Aggregated tables only.** The HTML contains only aggregated summary tables built by `scripts/09_html_data.R`. There is no row-level data: no application IDs, dates or single-row values.
2. **Small groups hidden.** Any cell built from fewer than 30 rows is not written to the file at all. The page shows "too few applications" in its place, so suppressed numbers can't be recovered from the page source.
3. **Cost medians hidden separately.** Cost and $/W medians use only customer-owned rows that have a cost. They are hidden when that count is under 30, even if the cell's total row count is 30 or more.
4. **Third-party systems.** When ownership = third-party, the cost and $/W boxes show the note "Cost is not reported for third-party-owned systems" instead of blanks. Size and counts are still shown.

## Interactive figures

Each figure keeps the static version's finding-based title, colors, shapes, axis labels and caption (source and rows shown). It is redrawn as inline SVG by hand-written JavaScript.

| Figure | Static source | Interaction | Hover shows | Data table |
|---|---|---|---|---|
| Fig 2: monthly third-party share | `fig_02_monthly_third_party_share` | Hover on points; cutoff line at Apr 14, 2023 | Month, period, third-party share (%), third-party rows and rows (n) | `fig2_monthly_share`: 60 rows × 5 cols (month, period, rows, third-party rows, share). April 2023 is split at the cutoff. |
| Fig 3: median $/W by size band | `fig_03_cost_per_watt_by_size_band` | Hover on either point in a band | Band, before median and n, after median and n, gap | `fig3_cpw_band`: 12 rows × 6 cols (band, before n, before median, after n, after median, gap) |
| Fig 5: change in third-party share by ZIP | `fig_05_third_party_share_change_by_zip` | Hover; search box for a ZIP; sort by ZIP, change, before share or after share; matching dot highlighted | ZIP, before share and n, after share and n, change (pp) | `fig5_zip_change`: 89 rows × 6 cols (ZIP, before rows, before share, after rows, after share, change) |

Every row in these three tables is built from at least 30 rows, so nothing needs hiding.

## Explorer

**Filters**

| Filter | Options |
|---|---|
| ZIP code | All, or one of 115 ZIPs (type-ahead box) |
| Size band (kW AC) | All, or 2 kW bands 0–2 … 22–24, plus "24 and over" (13 bands) |
| Ownership | All, customer-owned, third-party owned |
| Received-date range | Start year and end year, whole years only, labelled 2021 (Sep–Dec), 2022, 2023, 2024, 2025, 2026 (Jan–Jul): 21 possible ranges |

**Output:** two columns, before vs after the cutoff (on or before Apr 14, 2023 / after). Each column shows:
- applications (n)
- third-party share (%) with the third-party rows (n)
- median total system cost with n (customer-owned rows with a cost)
- median cost per watt AC with n
- median system size (kW AC) with n

If the chosen range has no rows on one side of the cutoff (for example 2024–2025 has no before-period rows), that column says "no applications in this period for the chosen range".

**Why whole-year ranges and not any two dates.** A median can't be built from other medians, so the page can't combine stored pieces into a new range. Every combination it can show must be precomputed. Allowing any start and end month would mean 1,770 ranges, which is too large. Whole years (21 ranges) keep the file small. Decision (2026-12-18): keep whole-year ranges. Half-years (66 ranges, about three times the size) were considered and not chosen.

## Summary tables to build (`scripts/09_html_data.R`)

| Table | Rows × columns | Notes |
|---|---|---|
| `fig2_monthly_share` | 60 × 5 | from table 9, April 2023 split |
| `fig3_cpw_band` | 12 × 6 | from check 6a, bands with 30+ rows in both periods |
| `fig5_zip_change` | 89 × 6 | from table 12, unflagged ZIPs |
| `explorer_cells` | **28,549 × 13** | one row per ZIP (115 + All) × band (13 + All) × ownership (2 + All) × year range (21) × period (2), kept only if rows ≥ 30 |

`explorer_cells` columns (13): ZIP, size band, ownership, start year, end year, period, rows (n), third-party rows (n), third-party share (%), rows with a cost (n), median total system cost, median cost per watt AC, median system size.

**How the 28,549 was counted.** I counted the combinations with a read-only R check on the processed data; no file was written.
- 92,646 combinations contain at least one row.
- 28,549 of them have 30 or more rows, and only those go into the file.
- If the date-range filter were dropped, it would be 2,319 rows.

## Estimated file size

| Part | Estimate |
|---|---|
| `explorer_cells` (28,549 rows × 13 columns, compact JSON arrays, about 55 characters a row) | about 1.6 MB |
| Figure tables (161 rows in total) | about 10 KB |
| Hand-written HTML, CSS and JavaScript | about 40–60 KB |
| **Total `docs/index.html`** | **about 1.7 MB** (about 0.3–0.4 MB as sent by GitHub Pages, which compresses it) |

For comparison, the same page built with plotly and htmlwidgets would be about 5–6 MB before any data, because of the embedded plotly.js library.

## Steps for Part 11

1. Write `scripts/09_html_data.R`. It builds the four tables, applies the 30-row rule, and fills the data and color markers in `docs/index.html`.
2. Hand-write `docs/index.html`: layout, the three SVG figures, the explorer, the captions, and the third-party cost note.
3. Check in a browser:
   - the numbers match `output/tables` for a sample of cells;
   - no cell under 30 rows appears;
   - the file contains no application IDs or dates.
4. Turn on GitHub Pages from `/docs`. This creates something on GitHub, so I'll ask first. (done: Pages turned on Dec 18, see as-built section)

## As built (Part 11)

- `explorer_cells` came out at 28,549 rows × 13 columns, as counted in the plan. Codes used in the file: `zip` = "All" or the ZIP; `band` = -1 for All, 0–12 for "0 to under 2" … "22 to under 24", "24 and over"; `owner` = -1 for All, 0 customer-owned, 1 third-party owned; `period` = 0 on or before 2023-04-14, 1 after. Cost and $/W medians are `null` when fewer than 30 customer-owned rows with a cost are behind them.
- Fig 2 points are placed at the middle of each calendar month (April 2023: middle of Apr 1–14 and of Apr 15–30), not at the middle of the first and last received dates as in the static figure, so no single-row dates are needed in the page.
- The page is regenerated byte-for-byte identically by `run_all.R` (checked with a SHA-256 hash).
