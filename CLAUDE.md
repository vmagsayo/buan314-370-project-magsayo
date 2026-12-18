# Project rules for Claude

These are the course's standard rules for this project. Follow them on every prompt.

## Tools and data
1. Use R only.
2. Never change anything in `data/raw/`.
3. Every data change happens in a numbered script in `scripts/` (for example `01_load.R`, `02_clean.R`).
4. Never drop rows, drop columns, fill missing values or recode without my approval.

## Documentation
5. After any step that changes rows or columns, add a row to `documentation/wrangling_log.md`: step, what changed, why, rows before, rows after, script.
6. Update `documentation/codebook.md` whenever a variable is created, renamed or recoded.
7. After each prompt, add an entry to `documentation/prompt_log.md`: date, my prompt as written, one-line summary, files changed.
8. Take variable definitions from the publisher's data dictionary, or write UNDOCUMENTED. Never guess a meaning.

## Analysis
9. Models are ordinary linear regressions only, fit on all rows of the processed data. No train/test splitting and no automatic variable selection.
10. Report the counts behind every average and percentage.
11. Do not interpret findings unless I ask.

## Safety and Git
12. Ask before installing, deleting, or creating anything on GitHub.
13. No secrets or personal information in any file.
14. Commit with a clear message when a step is checked. Never rewrite history.
