# run_all.R
# Runs the whole project in order, from download to the HTML data and number audit. Stops at the first error.
# Each step runs in its own R process (Rscript), so it starts clean, exactly as when
# the script is run on its own. Prints each step's name and elapsed time.
# Use from the project folder:  source("run_all.R")   or   Rscript run_all.R

steps <- c(
  "scripts/00_setup.R",      # load packages
  "scripts/01_download.R",   # download raw data from California DG Stats (skips files already present)
  "scripts/02_audit.R",      # profile the raw SDG&E file
  "scripts/03_clean.R",      # approved cleaning steps -> data/processed
  "scripts/04_validate.R",   # 17 tests on the processed file
  "scripts/05_explore.R",    # summary tables 1-14
  "scripts/06_checks.R",     # checks 6a, 6c, 7c, 7a and M (missing values)
  "scripts/fig_style.R",     # figure style; writes docs/project_colors.css
  "scripts/07_figures.R",    # figures 1-6
  "scripts/08_models.R",     # models 1-2, equations, checks, scenarios, figures 7-9
  "scripts/09_html_data.R",  # aggregated tables written into docs/index.html
  "scripts/11_report_appendix.R", # key-variable and appendix tables for report/static/main.tex
  "scripts/10_number_audit.R" # checks every number in report/static/main.tex against the outputs
)
# scripts/12_slides.R is not run: presentation/slides.pdf is now the deck designed in the
# Claude coaching chat from output/figures, and running the script would overwrite it.

rscript <- file.path(R.home("bin"), "Rscript")
t_all <- Sys.time()
for (s in steps) {
  if (!file.exists(s)) { cat(sprintf("--- %-24s skipped (not written yet)\n", s)); next }
  cat(sprintf("--- %-24s running ...\n", s)); flush.console()
  t0 <- Sys.time()
  status <- system2(rscript, s)
  secs <- as.numeric(difftime(Sys.time(), t0, units = "secs"))
  if (status != 0) stop(sprintf("%s failed (exit status %d) after %.1f s; later steps not run.", s, status, secs))
  cat(sprintf("--- %-24s done in %.1f s\n", s, secs))
}
cat(sprintf("\nAll steps finished in %.1f minutes.\n", as.numeric(difftime(Sys.time(), t_all, units = "mins"))))
