# Postmortem evidence (Prompt 13.1)

> ChatGPT was also used outside this project folder to help evaluate analytical decisions and refine wording (see the AI-use statement). Those conversations are not in prompt_log.md, so the counts below cover Claude Code and the Claude coaching chat only.

Compiled by Claude Code on 2026-12-18 from `documentation/prompt_log.md`, `documentation/wrangling_log.md` and the commit history (`git log`). These are counts and quotes from the record only: no ratings, no explanations, no drafting. Where the record is silent the cell says "no record."

**How to read it.**
- Each log entry is cited by its date and time as the prompt log gives it. Where two entries share the same minute, the start of the prompt (or the item number) is added in quotes to tell them apart. Entries up to 2026-12-18 13:03 (item 2 of the build-work prompt) existed when this was compiled.
- Dates and times are as the prompt log gives them (UTC−5).
- An entry that covers more than one task is counted under each task it covers.
- "Prompts" counts the log entries for the task. Entries marked "Not recorded" or "Not applicable" are listed but not counted as prompts to Claude Code.
- Quotes are copied from the prompt log ("P:" = your prompt, "S:" = the one-line summary) or from the wrangling log.

## Counts by task

| Task | Prompts (entries and dates) | Times you asked again or corrected | Checkpoints that failed on the first try | Errors of mine you caught (quoted) | Times the task sent you back to an earlier part |
|---|---|---|---|---|---|
| Brainstorming research questions | 0 to Claude Code. 2026-12-02 is "Not recorded (separate Claude chat)". | no record | no record | no record | no record |
| Refining the problem statements | 3: 2026-12-09 16:41, 2026-12-09 16:43, 2026-12-09 16:47. Also 2026-12-09 (separate chat, not recorded) and 2026-12-09 (your own rewrite). | 1: 2026-12-09 16:43 re-sent 2026-12-09 16:41, whose S reads "Prompt sent without the statements filled in; asked for them and for the five parts." | 1: 2026-12-09 16:43 S: "First check of the statements: 35 problems (10, 12, 13)." Then 2026-12-09 16:47 S: "Second check of the revised statements: 17 problems (5, 6, 6)." | no record | no record |
| Searching for data | 0. No entry covers the search. 2026-12-09 16:12 P says: "In October I downloaded applications_sdge_5_year.csv…" | no record | no record | no record | no record |
| Checking data viability | 6: 2026-12-09 16:12, 2026-12-09 16:22, 2026-12-09 16:27, 2026-12-09 16:50, 2026-12-17 21:22, 2026-12-17 21:32. Also 2026-12-09 (your own RStudio check) and 2026-12-09 (no separate prompt). | 1 decision different from my recommendation. 2026-12-09 16:50 S: "recommended no-go under the site's terms unless written permission is given." 2026-12-17 21:22 P: "My scorecard decision is GO. I score License as a CONCERN, not a fail". | 1: 2026-12-09 16:50 S: "Scored the eleven criteria (7 pass, 2 concern, 2 fail)". | no record | 1: 2026-12-09 S: "Part 2 loop — Tried System Size AC as the numeric target; it failed because its only strong correlates were near-copies or calculated from it. Switched to Total System Cost." |
| Collecting data and recording provenance | 2: 2026-12-17 21:37, 2026-12-17 21:47. | no record | 1: 2026-12-17 21:37 S: "filled data_provenance.md with sourced fields (4 UNVERIFIED marks)". These were resolved in 2026-12-17 21:47. | no record | no record |
| Cleaning and preprocessing | 5: 2026-12-17 21:57, 2026-12-17 22:14, 2026-12-17 22:20, 2026-12-17 22:21, 2026-12-17 22:31. | no record | no record. 2026-12-17 22:21 S: "16 of 16 tests pass, and the tests were shown to fail on a deliberately broken scratch copy." | no record | 1: 2026-12-17 22:21 P: "Cleaning is done (127,548 rows)… Add a cleaning step: drop the publisher's cost_per_watt column". Exploratory analysis sent you back to cleaning once more; that loop is counted under Exploratory analysis. |
| Building the codebook | 3: 2026-12-17 21:28, 2026-12-17 22:21, 2026-12-17 22:27 ("Yes, update the note"). | 1: 2026-12-17 21:28, the heading fix (quoted in the next column). | 1: 2026-12-17 21:28, the same heading fix. | 1: 2026-12-17 21:28 P: "Three documentation files have column headings that don't match my course's instructions". The files were set up in 2026-12-17 21:22, whose S reads "reset documentation files to titles and empty tables". | no record |
| Exploratory analysis | 5: 2026-12-17 22:27 ("Context: The processed data and codebook are complete"), 2026-12-17 22:31, 2026-12-17 22:39, 2026-12-17 22:45, 2026-12-17 22:58. Also 2026-12-18 13:03 (item 2 of the build-work prompt; check M). | 1: 2026-12-17 22:58. | 1: 2026-12-17 22:58 P: "The 'Before, all months' rows don't equal 'excluding' plus 'only,' and the line 51 note claiming April 1–14 only is false." | 1: 2026-12-17 22:58 P: "In scripts/06_checks.R, `rush` (line 44) and `rush_all` (line 61) cover all of March–April 2023, including April 15–30, which is after the cutoff." The wrangling log (2026-12-17) also says: "rush-filter bug found in review." | 1: 2026-12-17 22:31 P: "Cleaning decision (new step 19)". This followed the read-only counts in 2026-12-17 22:27 ("Context: The processed data and codebook are complete"). |
| Prototyping the visualizations | 3: 2026-12-17 22:45, 2026-12-17 22:53, 2026-12-17 22:58. Also 2026-12-18 13:03 (item 1 of the build-work prompt; figures 7–9). | 1: 2026-12-17 22:58 S: "changed Fig 3 and Fig 6 titles and Fig 4 x-axis label and re-exported". | no record | 2026-12-17 22:53 S: "the stray empty Rplots.pdf (never committed)". The record does not say who found it. | no record |
| The interactive HTML report | 4: 2026-12-18 10:50, 2026-12-18 10:53, 2026-12-18 11:27, 2026-12-18 11:37. | no record | no record when it was built. 2026-12-18 12:57 is the final audit, and documentation/final_audit.md lists Figs 1, 4 and 6 as missing from the page. | no record. The catch the record shows went the other way. postmortem.md, citing 2026-12-18 10:50, says: "The coaching prompt suggested plotly/htmlwidgets/crosstalk, which breaks the CLAUDE.md rule … Claude Code caught it". | no record |
| Regression models | 4: 2026-12-18 10:55, 2026-12-18 10:59, 2026-12-18 11:01, 2026-12-18 11:18. Also 2026-12-18 13:03 (item 1 of the build-work prompt). | 1: 2026-12-18 11:01. | no record. 2026-12-18 11:01 S: "Confirmed model_scenarios.csv was correct". | 2. 2026-12-18 11:01 P: "Your chat message garbled this row once, so confirm the file is correct." 2026-12-18 11:18 S: "Fixed double rounding in 08_models.R … robust SE 112.06 → 112.07 and Model 2 after_cutoff 21.45 → 21.46". For 2026-12-18 11:18 the log does not say who found it. | no record |
| Version control and GitHub | 15: 2026-12-02 16:11, 2026-12-02 16:12, 2026-12-02 16:15, 2026-12-02 16:16, 2026-12-02 16:17, 2026-12-07 15:02, 2026-12-07 15:03 ("what github tool do i need"), 2026-12-07 15:03 ("what do we need to do rn?"), 2026-12-07 15:04, 2026-12-07 15:05, 2026-12-17 21:07, 2026-12-17 21:22, 2026-12-17 21:35 ("Yes, create and push"), 2026-12-17 21:35 ("Yes, create the public repository and push"), 2026-12-18 11:37. | 2. 2026-12-07 15:02 P: "wait what is a git name? i thought u meant github?" 2026-12-17 21:07 S: "I rewound the turn; the commit was left in place because history is never rewritten." It was re-asked as 2026-12-17 21:22. | no record | no record | no record |
| The replication package | 3: 2026-12-18 11:02, 2026-12-18 11:07, 2026-12-18 11:40. | 1: 2026-12-18 11:40. | no record. 2026-12-18 11:02 S: "ran run_all.R from scratch including the download (2.4 min, 17/17…)". | 1: 2026-12-18 11:40 P: "You didn't report on item 3." | no record |
| The static report in LaTeX | 4: 2026-12-18 11:11, 2026-12-18 11:20, 2026-12-18 11:39, 2026-12-18 11:46. | 1: 2026-12-18 11:39. | 1: 2026-12-18 11:39 P: "The checks 6c/7c table (tab:checks) is 56pt too wide in Overleaf." | 1: 2026-12-18 11:39, the same quote. | no record |
| Preparing the presentation | 0 | no record | no record | no record | no record. postmortem.md (2026-12-18) records Part 12 as waived per Dr. Levkoff. |

## Record-keeping errors not tied to one task

| Entry | Quote |
|---|---|
| 2026-12-17 21:47 | S: "restored 3 prompt-log rows lost to a file-writing bug". The record does not say who found it. |
| 2026-12-17 21:32 | P: "In documentation/prompt_log.md, replace 'date not recorded' with these dates" |
| 2026-12-18 11:11 | S: "updated the stale 93,298 count in proposal.md to 90,477" |

## Entries not counted under any task

- 2026-11-30 16:18 to 16:40: software check, disk cleanup and installs (Part 0).
- 2026-12-02 through 2026-12-17: coach chat, not recorded.
- 2026-12-18 11:52: the postmortem itself.
- 2026-12-18 12:13: the proposal scorecard note.
- 2026-12-18 12:57: the final audit.

## Commit history

- 40 commits: 20 dated 2026-12-17 and 20 dated 2026-12-18, from `git log` when this was compiled.
- Commits whose message says fix, restore or correct:
  - `79a3cb5` (2026-12-17) "Fix documentation headings, backfill prompt log, write proposal"
  - `cd2127c` (2026-12-17) "Audit the raw SDG&E file, resolve provenance gaps, restore prompt log"
  - `80adefa` (2026-12-17) "Fix rush filter in checks 6c and 7c, record check findings, retitle figures"
