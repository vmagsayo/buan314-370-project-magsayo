# Final audit against the course instructions

Compiled by Claude Code on 2026-12-18 from `BUAN_314_370_PROJECT_INSTRUCTIONS.html` (in ~/Downloads; there is no `scratch/` folder in the project). Report only: nothing was fixed.

**Status:** met / partial / missing / waived. **Who:** *You (writing)* = needs your interpretation, ratings or answers; *Claude (build)* = build or documentation work Claude Code could do on your approval; *You + Claude* = both. Part 12 (recorded presentation and slides) is treated as waived per Dr. Levkoff.

## Summary

| Status | Count |
|---|---|
| met | 87 |
| partial | 40 |
| missing | 18 |
| waived | 4 |
| **Total requirements** | **149** |

| Section | met | partial | missing | waived |
|---|---|---|---|---|
| A. Deliverables and submission checklist | 12 | 8 | 0 | 2 |
| B. Rubric | 3 | 6 | 0 | 1 |
| C. Part 0 — Tools and accounts | 2 | 1 | 0 | 0 |
| C. Part 1 — Frame the problem | 6 | 0 | 0 | 0 |
| C. Part 2 — Viable data | 6 | 0 | 0 | 0 |
| C. Part 3 — Workspace and GitHub | 3 | 2 | 0 | 0 |
| C. Part 4 — Collect and provenance | 4 | 0 | 0 | 0 |
| C. Part 5 — Clean and codebook | 5 | 0 | 0 | 0 |
| C. Part 6 — Explore | 5 | 1 | 0 | 0 |
| C. Part 7 — Visualize | 5 | 1 | 0 | 0 |
| C. Part 8 — Models (table and checkpoint) | 8 | 3 | 4 | 0 |
| C. Part 9 — Replication package and README (Prompt 9.1) | 11 | 1 | 6 | 0 |
| C. Part 10 — Static report (section table and checkpoint) | 10 | 8 | 3 | 0 |
| C. Part 11 — Interactive report ("What the page must be" and checkpoint) | 5 | 7 | 0 | 0 |
| C. Part 12 — Presentation | 0 | 0 | 0 | 1 |
| C. Part 13 — Postmortem format | 2 | 2 | 5 | 0 |

## Gaps in order of rubric weight

**Exploratory analysis and prototyped visualizations (15%)**

- [partial] Coverage: missing and unusual values and whether they move results — No sub-question or table summarizing where values are missing and their effect *(Who: You + Claude)*
- [partial] HTML plan lists every report figure with its HTML version, ≥3 interactive with reasons, explorer — Lists only Figs 2, 3, 5 and the explorer; course names the file interactive_plan.md *(Who: Claude (build))*

**Predictive models (10%)**

- [missing] Fitted equation written out with numbers and labels (both models) — Not in model_plan.md or the report *(Who: Claude (build))*
- [partial] One sentence per slope (dollars; percentage points) — LPM size slope (−0.0116, about −1.2 pp per kW) has no sentence *(Who: You (writing))*
- [missing] Figures: predicted vs actual; errors vs predicted; predicted probability by actual class — None of the three model figures exists *(Who: Claude (build))*
- [partial] Scenarios outside the data's range flagged — No explicit out-of-range flag column *(Who: Claude (build))*
- [missing] Worked predictions from the equation match the script (8.2/8.4 verify) — No step-by-step check saved *(Who: Claude (build))*
- [missing] Average predicted probability equals share of yes rows (8.3 verify) — Not reported *(Who: Claude (build))*
- [partial] Interpretation in your words, says association, says fit was measured on rows used to fit — No sentence that fit was judged on the same rows *(Who: You (writing))*

**Static report (10%)**

- [partial] Title page: title, name, course, date, repo, interactive and recording addresses — No course, repo or interactive-report address on the title page *(Who: Claude (build))*
- [missing] Executive summary (≤250 words) — Needs your text *(Who: You (writing))*
- [partial] 1. Business problem: setting, decision-maker, three statements, which two the report takes up — No sentence saying which two statements the report takes up *(Who: You (writing))*
- [missing] 2. Data: short table of key variables — Can be built from codebook.md *(Who: Claude (build))*
- [partial] 4. EDA organized by sub-question; each figure discussed with numbers; ends with correlation matrix — Findings and figures are listed separately rather than per sub-question; checks follow the heat map *(Who: You + Claude)*
- [partial] 5. Models: target, predictors and why — Your reasons (model_plan expectations 5–6) not in the report *(Who: You + Claude)*
- [missing] 5. Models: fitted equation *(Who: Claude (build))*
- [partial] 7. Limitations: coverage, who is missing, measurement, description vs cause, judged on own rows — Who is missing, measurement (self-reported cost) and in-sample fit not stated *(Who: You (writing))*
- [partial] 8. Next steps: BUAN 381 testing; prescriptive decision, objective, constraint, data needed — No Next steps section; no BUAN 381 testing text *(Who: You (writing))*
- [partial] Appendices A codebook, B wrangling log, C AI-use — No codebook or wrangling-log appendix *(Who: Claude (build))*
- [partial] Checkpoint: number audit returns two empty lists — 18 derived numbers have no direct source cell *(Who: Claude (build))*

**Interactive report (10%)**

- [partial] Same visualizations as the static report — Figs 1, 4, 6 missing *(Who: Claude (build))*
- [partial] ≥3 interactive figures and the explorer — Explorer has no chart *(Who: Claude (build))*
- [partial] Readable at phone width; shows no code — Not tested at phone width *(Who: Claude (build))*
- [partial] Suggested sections: statements, data in brief, models, next steps, links to repo and PDF — No problem statements, models section, next steps or links to repo/PDF *(Who: Claude (build))*
- [partial] Summaries recorded in the wrangling log (11.1) — Not in wrangling_log.md *(Who: Claude (build))*
- [partial] Checkpoint: opens from public address in a private window and on a phone — Private window and phone not tested *(Who: Claude (build))*
- [partial] Links on the published page work (11.6) — Not tested *(Who: Claude (build))*

**Replication and version control (10%)**

- [partial] Commit history shows work arriving session by session — All commits Dec 17–18 (see A14) *(Who: You (writing))*
- [partial] Folder layout as specified (report/static, scratch ignored) — LaTeX source is in report/, not report/static/ *(Who: Claude (build))*
- [missing] README: three problem statements — Not in README *(Who: Claude (build))*
- [partial] README: data source, license, how to obtain — License concern not summarised *(Who: Claude (build))*
- [missing] README: folder map *(Who: Claude (build))*
- [missing] README: script table (does, reads, writes, packages, order) *(Who: Claude (build))*
- [missing] README: expected run time — Known: 2.3 minutes (replication_log.md) *(Who: Claude (build))*
- [missing] README: AI-use statement — Your text is in report_text.md; can be copied verbatim *(Who: Claude (build))*
- [missing] Checkpoint: a classmate follows the README without questions — Not done *(Who: You (writing))*

**Postmortem (5%)**

- [partial] Task table with the 15 named tasks — Not the course's 15 task names (e.g. brainstorming, codebook, version control, presentation are not separate rows) *(Who: You (writing))*
- [missing] Rating uses the three labels (strong partner / useful with supervision / left more to be desired) — Uses a 1–5 scale *(Who: You (writing))*
- [partial] Ratings not all the same; ≥1 strong partner and ≥1 left more to be desired — Depends on how you map to the three labels *(Who: You (writing))*
- [missing] Six short answers, 500–800 words — Only the "what I would do differently" paragraph exists *(Who: You (writing))*
- [missing] Prompt 13.1 evidence tally (postmortem_evidence.md) — Counts from the record only *(Who: Claude (build))*
- [missing] Prompt 13.2 test of the assessment against the record — List-only check of your ratings *(Who: Claude (build))*
- [missing] Postmortem linked from the top of the README *(Who: Claude (build))*

## A. Deliverables and submission checklist

| # | Requirement | Status | Evidence | What's missing | Who |
|---|---|---|---|---|---|
| 1 | Three problem statements in your own words, in the README and both reports | partial | report/main.tex §2; documentation/proposal.md | Not in README.md; not in docs/index.html | Claude (build) |
| 2 | Viability scorecard with no fails, in proposal.md | met | documentation/proposal.md, Data source scorecard (7 pass, 4 concern, 0 fail) |  | — |
| 3 | Data: ~500+ rows, ≥3 numeric and ≥2 categorical variables | met | 127,548 rows (proposal Size row); numeric cost, $/W, size; categorical tpo, after_cutoff, ZIP |  | — |
| 4 | Provenance record complete, nothing UNVERIFIED | met | documentation/data_provenance.md (0 UNVERIFIED) | License row still says the DG Stats reply is "not recorded yet"; update only if a reply arrives | You (writing) |
| 5 | Raw data untouched, or a download script | met | scripts/01_download.R; documentation/raw_files_manifest.csv (checksums) |  | — |
| 6 | Codebook: one row per variable, nothing UNDOCUMENTED | met | documentation/codebook.md (0 UNDOCUMENTED); 04_validate.R test |  | — |
| 7 | Wrangling log accounting adds up; validation passes | met | documentation/wrangling_log.md; 04_validate.R 17/17 |  | — |
| 8 | Exploration plan with "what I expect" and "what I found" for every sub-question | met | documentation/eda_plan.md, 12 of 12 rows filled |  | — |
| 9 | Correlation matrix as table and heat map, ≥ weak–moderate with each target | met | output/tables/table_13_correlation_matrix.csv; fig_06; cost–size r = 0.751 (n = 90,477), tpo–after r = 0.240 (n = 127,548) |  | — |
| 10 | ≥6 prototyped figures, ≥4 chart forms, by scripts, meeting standards, used in LaTeX report and slides | met | scripts/07_figures.R; fig_01–06 (bar, line, dot, box, lollipop, heat map); all six in report/main.tex | Slides part waived with Part 12 | — |
| 11 | HTML shows the same visualizations, rebuilt, ≥3 interactive | partial | docs/index.html: Figs 2, 3, 5 interactive | Figs 1, 4 and 6 (incl. the correlation heat map) are not in the page | Claude (build) |
| 12 | Explorer: ≥2 controls change a chart and a summary | partial | docs/index.html #explorer: 5 controls update a before/after summary table | No chart responds to the controls | Claude (build) |
| 13 | Two linear models, each with equation, interpretation, fit, figures and scenarios | partial | scripts/08_models.R; model_plan.md A–F; report Tables 5–8 | Fitted equations not written out; required model figures (predicted vs actual, errors vs predicted, predicted probability by actual class) not made; LPM size slope not interpreted | You + Claude |
| 14 | Public repo with commits spread across the project | partial | 37 commits on GitHub | All commits are dated Dec 17–18; earlier work (Nov 30–Dec 9) predates the repo. History can't be rewritten; you may want to explain it | You (writing) |
| 15 | README with links to every deliverable, run instructions, script table, AI-use statement | partial | README.md: report links, 4-step run instructions | No script table, no AI-use statement, no postmortem link | Claude (build) |
| 16 | Fresh-copy test passed: master script regenerates every output | met | documentation/replication_log.md (fresh clone, all outputs byte-identical) | renv::restore() itself not exercised (library was linked) | — |
| 17 | Prompt log covering every part, including each loop back from Part 2 | met | documentation/prompt_log.md (Part 2 loop row, 2026-12-09) | Parts 1.1/1.3 and coach chat recorded as "Not recorded (separate Claude chat)" | — |
| 18 | Postmortem: all 15 tasks rated with evidence, six answers, linked from README | partial | documentation/postmortem.md (10 tasks, evidence column) | Not the 15 named tasks; 1–5 scale instead of the three labels; six answers missing; not linked from README | You + Claude |
| 19 | Static report: PDF from LaTeX in Overleaf, in report/, no code, number audit clean | partial | report/main.pdf, report/main.tex; documentation/number_audit.md | Audit has 0 mismatches but 18 derived/rounded numbers without a direct source cell (the course wants both lists empty) | Claude (build) |
| 20 | Interactive report: one hand-written file, own CSS/JS, offline, live on Pages | met | docs/index.html; https://vmagsayo.github.io/buan314-370-project-magsayo/ (byte-identical, no external loads) |  | — |
| 21 | Presentation: 18–22 min, slides and camera, ends with postmortem, link works signed out | waived | README.md: "Recorded presentation waived per Dr. Levkoff" | Treated as waived | — |
| 22 | Slides saved as PDF in presentation/ | waived | presentation/ holds only .gitkeep | Treated as waived with Part 12 | — |

## B. Rubric

| # | Requirement | Status | Evidence | What's missing | Who |
|---|---|---|---|---|---|
| 1 | Problem framing (10%) | met | proposal.md; report §2; 1.4 critique rows in prompt log (2026-12-09) |  | — |
| 2 | Data source and provenance (10%) | met | proposal.md scorecard; data_provenance.md; 01_download.R + checksums | License reply pending (see A4) | — |
| 3 | Preparation and codebook (10%) | met | cleaning_plan.md decisions; wrangling_log.md; codebook.md; 04_validate.R 17/17 |  | — |
| 4 | Exploratory analysis and prototyped visualizations (15%) | partial | eda_plan.md (12 sub-questions, alternatives, checks); tables 01–14; fig_01–06 | No sub-question on where missing/unusual values are and whether they move results | You + Claude |
| 5 | Predictive models (10%) | partial | 08_models.R; model_plan.md; report §6 | Equations and model figures missing; LPM size slope not interpreted; no sentence that fit was judged on the rows used to fit; predictor reasons not in the report | You + Claude |
| 6 | Replication and version control (10%) | partial | run_all.R; replication_log.md; versions.md; renv.lock | README lacks script table/folder map/run time; commits concentrated on two days | Claude (build) |
| 7 | Static report (10%) | partial | report/main.pdf (13 pages) | Missing executive summary, Next steps section, appendices (codebook, wrangling log), key-variable table, title-page addresses, model equations/figures | You + Claude |
| 8 | Interactive report (10%) | partial | docs/index.html; GitHub Pages | Figs 1, 4, 6 not rebuilt; explorer has no chart; no problem statements or models section | Claude (build) |
| 9 | Presentation (10%) | waived | README.md | Waived per Dr. Levkoff | — |
| 10 | Postmortem (5%) | partial | documentation/postmortem.md | Format differs from Part 13 (see section C, Part 13) | You (writing) |

## C. Part 0 — Tools and accounts

| # | Requirement | Status | Evidence | What's missing | Who |
|---|---|---|---|---|---|
| 1 | Prompt 0.1 table shows every item installed | met | prompt_log.md 2026-11-30 16:40 (rerun, nothing missing) |  | — |
| 2 | Signed in to GitHub and Overleaf, emails confirmed | met | Repo pushed; report compiled in Overleaf |  | — |
| 3 | Claude Code test: created a file in an empty test folder | partial | Not in the prompt log | No record of the test | You (writing) |

## C. Part 1 — Frame the problem

| # | Requirement | Status | Evidence | What's missing | Who |
|---|---|---|---|---|---|
| 1 | Each statement names all five parts; outcome has units | met | report §2 / proposal.md; 1.4 checks 2026-12-09 16:43, 16:47 |  | — |
| 2 | Descriptive statement answerable with summaries and charts alone | met | proposal.md |  | — |
| 3 | Predictive: regression + classification targets, moment of prediction named | met | proposal.md ("when preparing a quote") |  | — |
| 4 | Prescriptive: decision, objective, constraint | met | proposal.md (rep hours; maximize gross profit; available hours, payback target) |  | — |
| 5 | All three share the decision-maker and data | met | proposal.md |  | — |
| 6 | Final wording is yours | met | prompt_log.md 2026-12-09 (own rewrite) |  | — |

## C. Part 2 — Viable data

| # | Requirement | Status | Evidence | What's missing | Who |
|---|---|---|---|---|---|
| 1 | Scorecard has no fails; each concern has a resolution | met | proposal.md Resolution column (4 concerns) |  | — |
| 2 | You downloaded the file and know rows, columns, period | met | prompt_log.md 2026-12-09 (RStudio check) |  | — |
| 3 | ≥500 rows, ≥3 numeric, ≥2 categorical | met | see A3 |  | — |
| 4 | Correlation ≥ ~0.2 with each target | met | see A9 |  | — |
| 5 | Statements revised to match the data | met | proposal.md |  | — |
| 6 | Statements and scorecard saved as the proposal | met | documentation/proposal.md |  | — |

## C. Part 3 — Workspace and GitHub

| # | Requirement | Status | Evidence | What's missing | Who |
|---|---|---|---|---|---|
| 1 | Repo opens and shows README and layout | met | github.com/vmagsayo/buan314-370-project-magsayo |  | — |
| 2 | CLAUDE.md in place; prompt log updates without asking | met | CLAUDE.md; prompt_log.md |  | — |
| 3 | Proposal in documentation/proposal.md | met | documentation/proposal.md |  | — |
| 4 | Commit history shows work arriving session by session | partial | git log | All commits Dec 17–18 (see A14) | You (writing) |
| 5 | Folder layout as specified (report/static, scratch ignored) | partial | report/ holds main.tex directly; scratch/ is in .gitignore | LaTeX source is in report/, not report/static/ | Claude (build) |

## C. Part 4 — Collect and provenance

| # | Requirement | Status | Evidence | What's missing | Who |
|---|---|---|---|---|---|
| 1 | A stranger can get the same raw file; checksum proves it | met | 01_download.R; raw_files_manifest.csv |  | — |
| 2 | No field UNVERIFIED | met | data_provenance.md |  | — |
| 3 | Row/column counts match the publisher or are explained | met | data_provenance.md File facts, Relation to October file |  | — |
| 4 | Join count as predicted (if joined) | met | No join | Not applicable | — |

## C. Part 5 — Clean and codebook

| # | Requirement | Status | Evidence | What's missing | Who |
|---|---|---|---|---|---|
| 1 | Row accounting closes | met | wrangling_log.md; 04_validate.R |  | — |
| 2 | Every variable has a codebook row; no UNDOCUMENTED | met | codebook.md |  | — |
| 3 | Validation script passes | met | 04_validate.R 17/17 |  | — |
| 4 | You can give the reason for each wrangling-log row | met | cleaning_plan.md "My decision" column | Oral check is yours | You (writing) |
| 5 | Audit saved before cleaning (5.1) | met | documentation/data_audit.md |  | — |

## C. Part 6 — Explore

| # | Requirement | Status | Evidence | What's missing | Who |
|---|---|---|---|---|---|
| 1 | Every sub-question answered with a number and its count | met | output/tables/table_01–12 |  | — |
| 2 | "What I found" in your words; at least one differs from expectation | met | eda_plan.md rows 3, 4, 6, 8, 10 |  | — |
| 3 | Correlation matrix as table and heat map; name strongest variables per target | met | table_13/14; fig_06 |  | — |
| 4 | Five or six findings picked to become figures | met | fig_01–06 titles |  | — |
| 5 | Coverage: one, two and three variables; time or place | met | eda_plan.md kinds |  | — |
| 6 | Coverage: missing and unusual values and whether they move results | partial | Checks 6c, 7c (blank ownership); cleaning step 19 | No sub-question or table summarizing where values are missing and their effect | You + Claude |

## C. Part 7 — Visualize

| # | Requirement | Status | Evidence | What's missing | Who |
|---|---|---|---|---|---|
| 1 | Six figures saved by a script, each tied to a sub-question | met | 07_figures.R; fig_01–06 |  | — |
| 2 | Minimum: ≥4 chart forms; ≥2 figures with ≥3 variables | met | Figs 2, 3, 4 use colour/shape for period |  | — |
| 3 | Every figure meets the standards and was checked against its table | met | 07_figures.R prints each summary table and mapping |  | — |
| 4 | Project style and palette file; CVD check (7.1) | met | scripts/fig_style.R; docs/project_colors.css; cvd_check() | No sample swatch figure saved | — |
| 5 | HTML plan lists every report figure with its HTML version, ≥3 interactive with reasons, explorer | partial | documentation/html_plan.md | Lists only Figs 2, 3, 5 and the explorer; course names the file interactive_plan.md | Claude (build) |
| 6 | You can say what each figure should tell the reader | met | Figure titles are your findings |  | — |

## C. Part 8 — Models (table and checkpoint)

| # | Requirement | Status | Evidence | What's missing | Who |
|---|---|---|---|---|---|
| 1 | Numeric target with ≥2 predictors | met | Model 1: cost ~ size + after_cutoff + ZIP |  | — |
| 2 | 0/1 target coded in the codebook, ≥2 predictors | met | codebook.md tpo; Model 2 |  | — |
| 3 | ≥1 categorical and ≥1 numeric predictor across models | met | size (numeric); ZIP, after_cutoff (categorical) |  | — |
| 4 | Fitted equation written out with numbers and labels (both models) | missing | — | Not in model_plan.md or the report | Claude (build) |
| 5 | One sentence per slope (dollars; percentage points) | partial | model_plan.md A–C | LPM size slope (−0.0116, about −1.2 pp per kW) has no sentence | You (writing) |
| 6 | Regression fit: R², RMSE, n | met | model_fit_stats.csv; report Table 6 |  | — |
| 7 | Classification fit: R², 2×2 at 0.5, share correct vs majority share | met | model_2_classification_0_5.csv; report Table 7 and limitations (75.02% vs 73.40%) |  | — |
| 8 | Figures: predicted vs actual; errors vs predicted; predicted probability by actual class | missing | — | None of the three model figures exists | Claude (build) |
| 9 | Known limits: rows left out and why; share outside 0–1 | met | model_fit_stats.csv; model_2_fitted_range.csv (1,455 below 0, 1.14%) |  | — |
| 10 | Three scenario predictions from both models | met | model_scenarios.csv; report Table 8 |  | — |
| 11 | Scenarios outside the data's range flagged | partial | ZIPs checked as own groups (prompt log 10:59) | No explicit out-of-range flag column | Claude (build) |
| 12 | Expected direction for each slope written before fitting | met | model_plan.md expectations 1–4 |  | — |
| 13 | Worked predictions from the equation match the script (8.2/8.4 verify) | missing | — | No step-by-step check saved | Claude (build) |
| 14 | Average predicted probability equals share of yes rows (8.3 verify) | missing | — | Not reported | Claude (build) |
| 15 | Interpretation in your words, says association, says fit was measured on rows used to fit | partial | model_plan.md A–D (B says it doesn't establish cause) | No sentence that fit was judged on the same rows | You (writing) |

## C. Part 9 — Replication package and README (Prompt 9.1)

| # | Requirement | Status | Evidence | What's missing | Who |
|---|---|---|---|---|---|
| 1 | Raw data or download script, with provenance | met | 01_download.R; data_provenance.md |  | — |
| 2 | Numbered scripts and one master script | met | scripts/00–10; run_all.R |  | — |
| 3 | Codebook, wrangling log, audit, exploration plan, prompt log | met | documentation/ |  | — |
| 4 | R and package versions recorded | met | documentation/versions.md; renv.lock |  | — |
| 5 | Outputs incl. both reports, slides, recording link | met | output/; report/main.pdf; Pages link | Slides and recording waived | — |
| 6 | README: title and name | met | README.md |  | — |
| 7 | README: three problem statements | missing | — | Not in README | Claude (build) |
| 8 | README: links to static report, interactive report, recording | met | README.md Reports (recording waived note) |  | — |
| 9 | README: data source, license, how to obtain | partial | README.md Data, Data note | License concern not summarised | Claude (build) |
| 10 | README: software needed and versions | met | README.md step 1; versions.md |  | — |
| 11 | README: how to run in ≤5 steps | met | README.md, 4 steps |  | — |
| 12 | README: folder map | missing | — |  | Claude (build) |
| 13 | README: script table (does, reads, writes, packages, order) | missing | — |  | Claude (build) |
| 14 | README: expected run time | missing | — | Known: 2.3 minutes (replication_log.md) | Claude (build) |
| 15 | README: AI-use statement | missing | — | Your text is in report_text.md; can be copied verbatim | Claude (build) |
| 16 | Checkpoint: fresh copy runs with no edits; outputs match | met | replication_log.md |  | — |
| 17 | Checkpoint: a classmate follows the README without questions | missing | — | Not done | You (writing) |
| 18 | Checkpoint: no passwords, keys, personal data or rejected files | met | Scan 2026-12-18 (prompt log) |  | — |

## C. Part 10 — Static report (section table and checkpoint)

| # | Requirement | Status | Evidence | What's missing | Who |
|---|---|---|---|---|---|
| 1 | Title page: title, name, course, date, repo, interactive and recording addresses | partial | main.tex title block (title, name, date) | No course, repo or interactive-report address on the title page | Claude (build) |
| 2 | Executive summary (≤250 words) | missing | — | Needs your text | You (writing) |
| 3 | 1. Business problem: setting, decision-maker, three statements, which two the report takes up | partial | main.tex §1–2 | No sentence saying which two statements the report takes up | You (writing) |
| 4 | 2. Data: provenance paragraph, one row, size and coverage | met | main.tex §3 |  | — |
| 5 | 2. Data: short table of key variables | missing | — | Can be built from codebook.md | Claude (build) |
| 6 | 3. Preparing the data: decisions with reasons and row effects | met | main.tex Table 1 |  | — |
| 7 | 4. EDA organized by sub-question; each figure discussed with numbers; ends with correlation matrix | partial | main.tex §5 (findings list, Figs 1–6, checks) | Findings and figures are listed separately rather than per sub-question; checks follow the heat map | You + Claude |
| 8 | 5. Models: target, predictors and why | partial | main.tex §6 (targets and predictors) | Your reasons (model_plan expectations 5–6) not in the report | You + Claude |
| 9 | 5. Models: fitted equation | missing | — |  | Claude (build) |
| 10 | 5. Models: slope meanings, fit, scenario predictions | met | main.tex §6 (A–F, Tables 5–8) |  | — |
| 11 | 5. Models: classification table and share outside 0–1 | met | main.tex Table 7; limitations |  | — |
| 12 | 6. Findings and recommendations | met | main.tex §7 |  | — |
| 13 | 7. Limitations: coverage, who is missing, measurement, description vs cause, judged on own rows | partial | main.tex §8 | Who is missing, measurement (self-reported cost) and in-sample fit not stated | You (writing) |
| 14 | 8. Next steps: BUAN 381 testing; prescriptive decision, objective, constraint, data needed | partial | main.tex §7 prescriptive paragraph | No Next steps section; no BUAN 381 testing text | You (writing) |
| 15 | References with data citation | met | references.bib |  | — |
| 16 | Appendices A codebook, B wrangling log, C AI-use | partial | AI use is §9 | No codebook or wrangling-log appendix | Claude (build) |
| 17 | 10–14 pages, no code | met | report/main.pdf, 13 pages |  | — |
| 18 | Checkpoint: compiles in Overleaf; PDF in repo | met | report/main.pdf |  | — |
| 19 | Checkpoint: every figure and table numbered, captioned, discussed | met | main.tex labels and refs |  | — |
| 20 | Checkpoint: number audit returns two empty lists | partial | number_audit.md: 0 mismatches | 18 derived numbers have no direct source cell | Claude (build) |
| 21 | Checkpoint: no code; interpretation in your words | met | Verbatim check (47 sentences) |  | — |

## C. Part 11 — Interactive report ("What the page must be" and checkpoint)

| # | Requirement | Status | Evidence | What's missing | Who |
|---|---|---|---|---|---|
| 1 | One file | met | docs/index.html |  | — |
| 2 | Self-sufficient: opens offline, no web loads | met | grep: only the data-citation link |  | — |
| 3 | Same visualizations as the static report | partial | Figs 2, 3, 5 | Figs 1, 4, 6 missing | Claude (build) |
| 4 | ≥3 interactive figures and the explorer | partial | Figs 2, 3, 5 + explorer | Explorer has no chart | Claude (build) |
| 5 | Consistent numbers and colours with the static report | met | 4 explorer cells matched; colours from project_colors.css |  | — |
| 6 | Data written into the page by a script | met | scripts/09_html_data.R; rerun byte-identical |  | — |
| 7 | Readable at phone width; shows no code | partial | CSS breakpoint at 640 px | Not tested at phone width | Claude (build) |
| 8 | Suggested sections: statements, data in brief, models, next steps, links to repo and PDF | partial | Intro, findings, explorer, limitations, data, AI use | No problem statements, models section, next steps or links to repo/PDF | Claude (build) |
| 9 | Summaries recorded in the wrangling log (11.1) | partial | documentation/html_plan.md As built | Not in wrangling_log.md | Claude (build) |
| 10 | Checkpoint: opens from public address in a private window and on a phone | partial | Live page checked in the app browser | Private window and phone not tested | Claude (build) |
| 11 | Checkpoint: rerunning the master script rebuilds the page data | met | replication_log.md (rerun after Parts 10–11) |  | — |
| 12 | Links on the published page work (11.6) | partial | One external link (data citation) | Not tested | Claude (build) |

## C. Part 12 — Presentation

| # | Requirement | Status | Evidence | What's missing | Who |
|---|---|---|---|---|---|
| 1 | Recording 18–22 min, slides and camera, postmortem close, public link, numbers match | waived | README.md | Waived per Dr. Levkoff | — |

## C. Part 13 — Postmortem format

| # | Requirement | Status | Evidence | What's missing | Who |
|---|---|---|---|---|---|
| 1 | Task table with the 15 named tasks | partial | postmortem.md has 10 tasks | Not the course's 15 task names (e.g. brainstorming, codebook, version control, presentation are not separate rows) | You (writing) |
| 2 | Rating uses the three labels (strong partner / useful with supervision / left more to be desired) | missing | — | Uses a 1–5 scale | You (writing) |
| 3 | Evidence: a specific prompt-log moment per row | met | postmortem.md Evidence column |  | — |
| 4 | What I had to supply or catch, every row | met | postmortem.md |  | — |
| 5 | Ratings not all the same; ≥1 strong partner and ≥1 left more to be desired | partial | Ratings 3/5–4/5 | Depends on how you map to the three labels | You (writing) |
| 6 | Six short answers, 500–800 words | missing | — | Only the "what I would do differently" paragraph exists | You (writing) |
| 7 | Prompt 13.1 evidence tally (postmortem_evidence.md) | missing | — | Counts from the record only | Claude (build) |
| 8 | Prompt 13.2 test of the assessment against the record | missing | — | List-only check of your ratings | Claude (build) |
| 9 | Postmortem linked from the top of the README | missing | — |  | Claude (build) |
