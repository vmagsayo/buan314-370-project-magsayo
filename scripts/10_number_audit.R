# 10_number_audit.R
# Lists every number in report/main.tex and checks it against the saved outputs.
# Writes documentation/number_audit.md. Reads only; changes no data.
#
# A number "matches" when some value in a source file, rounded to the number of
# decimals shown in the report, equals it (or equals it after converting a
# proportion to a percent). Sources: every CSV in output/tables, plus the
# wrangling log, codebook, cleaning plan, data provenance and raw-file manifest.
# A whole number that only matches after rounding to the nearest 10, 100 or 1,000
# is marked "rounded". Anything else is FLAGGED, with a note when the number is
# derived from saved outputs (for example a ratio of two of them).
# Run from the project folder:  Rscript scripts/10_number_audit.R

tex_file <- file.path("report", "main.tex")
out_file <- file.path("documentation", "number_audit.md")

# ---- Source values ------------------------------------------------------------------
src_files <- c(list.files(file.path("output", "tables"), pattern = "\\.csv$", full.names = TRUE),
               file.path("documentation", c("wrangling_log.md", "codebook.md", "cleaning_plan.md",
                                            "data_provenance.md", "raw_files_manifest.csv")))
md_re <- "-?(?:[0-9]{1,3}(?:,[0-9]{3})+|[0-9]+)(?:\\.[0-9]+)?(?:e-?[0-9]+)?"   # 1,234.5 style numbers in text
src <- do.call(rbind, lapply(src_files, function(f) {
  txt <- if (grepl("\\.csv$", f)) unlist(read.csv(f, colClasses = "character", check.names = FALSE)) else readLines(f, warn = FALSE)
  tok <- regmatches(txt, gregexpr(md_re, txt, perl = TRUE))
  v <- suppressWarnings(as.numeric(gsub(",", "", unlist(tok))))
  v <- v[!is.na(v)]
  if (length(v)) data.frame(file = sub("^output/tables/|^documentation/", "", f), x = v) else NULL
}))
src <- unique(src)

# ---- Numbers in the report ------------------------------------------------------------
L <- readLines(tex_file, warn = FALSE)
start <- grep("\\\\begin\\{document\\}", L)
lines <- data.frame(n = seq_along(L), text = L)[seq_along(L) > start, ]
clean <- function(s) {
  s <- sub("(?<!\\\\)%.*$", "", s, perl = TRUE)                     # comments
  s <- gsub("\\\\(includegraphics|label|ref|citep|texttt|bibliography|bibliographystyle|graphicspath)(\\[[^]]*\\])?\\{[^}]*\\}", " ", s)
  s <- gsub("\\\\(begin|end)\\{[^}]*\\}(\\{[^}]*\\})?", " ", s)
  s <- gsub("\\\\setlength\\\\itemsep\\{1pt\\}|\\\\addlinespace|\\\\cmidrule\\([lr]+\\)\\{[^}]*\\}|\\\\multicolumn\\{[0-9]+\\}\\{[a-z]\\}", " ", s)
  s <- gsub("\\$-\\$", "-", s); s <- gsub("\\$-", "-", s); s <- gsub("-\\\\\\$", "-", s)
  s <- gsub("--", " to ", s); s <- gsub("D\\.14-11-001", "D.14-11-001(id)", s)
  s <- gsub("\\\\item\\[[0-9]+[a-z]\\.\\]|\\\\item\\[[A-F]\\.\\]", " ", s)   # list labels such as 6a., A.
  s
}
tok_re <- "(?<![A-Za-z0-9.^_\\-])-?[0-9][0-9,]*(\\.[0-9]+)?(?![A-Za-z0-9])|(?<=[a-z])-[0-9]{4}"
rows <- list()
for (i in seq_len(nrow(lines))) {
  s <- clean(lines$text[i]); if (grepl("D\\.14-11-001\\(id\\)", s)) s <- gsub("D\\.14-11-001\\(id\\)", "", s)
  m <- regmatches(s, gregexpr(tok_re, s, perl = TRUE))[[1]]
  m <- sub(",$", "", m); m <- sub("^-(?=[0-9]{4}$)", "", m, perl = TRUE)
  for (t in m) rows[[length(rows) + 1]] <- data.frame(line = lines$n[i], shown = t)
}
nums <- do.call(rbind, rows)
nums$value <- as.numeric(gsub(",", "", nums$shown))
nums$decimals <- ifelse(grepl("\\.", nums$shown), nchar(sub(".*\\.", "", nums$shown)), 0)

# Notes for numbers that are derived from saved outputs rather than stored in them.
# Each applies only on report lines matching its pattern; these are always flagged
# (a coincidental match elsewhere in the outputs does not count).
derived <- data.frame(shown = character(), pattern = character(), note = character())
add_d <- function(shown, pattern, note) derived[nrow(derived) + 1, ] <<- list(shown, pattern, note)
add_d("28", "increased by 28|about 28", "Derived: (5.62 - 4.40) / 4.40 = 27.7%, from table_06 medians; the analyst's sentence rounds to 28%.")
add_d("17", "identifies only 17", "Derived: 5,759 / 33,923 = 16.98% of third-party rows predicted third-party (model_2_classification_0_5.csv); rounds to 17%.")
add_d("23,500", "23,500", "Derived: Model 1 95% prediction-interval half-widths are 23,448, 23,454 and 23,459 (model_scenarios.csv); the analyst's sentence says roughly $23,500.")
add_d("3.5", "about 3.5", "Derived: 45.28 / 12.90 = 3.51 (robust vs usual SE on size, model_1 coefficients).")
add_d("73.40", "73.40", "Derived: 93,625 / 127,548 = 73.40% (customer-owned share; counts in model_2_classification_0_5.csv and table_04).")
add_d("17,000", "\\$17,000 to", paste("Sentence in main.tex (Exploratory findings, item 1): 'The median system cost was $25,333, with the middle half ranging from $17,000 to $36,000, which matched my expectations.'",
  "Source document: documentation/eda_plan.md, What I found, sub-question 1 (analyst's wording).",
  "Derived from: output/tables/table_01_total_system_cost_spread.csv, 25th percentile of customer-owned total system cost = $17,213 (n = 90,477); the sentence rounds it to $17,000."))
add_d("3,000", "around 3,000 per month", "Analyst's 'around 3,000 per month': monthly applications before 2023 ranged 2,046 to 3,665 (table_09).")
add_d("6.00", "6\\.00 within four months", paste("Sentence in main.tex (Exploratory findings, item 8): 'I expected a gradual increase in cost per watt, but it rose from around $4.40 to $6.00 within four months of the cutoff, although early application counts were low.'",
  "Source document: documentation/eda_plan.md, What I found, sub-question 8 (analyst's wording).",
  "Derived from: output/tables/table_08_cost_per_watt_ac_by_month.csv, monthly median cost per watt AC for customer-owned systems = $5.99 in August 2023 (n = 326), the fourth full month after the cutoff; $4.40 is the before-period median (table_06_cost_per_watt_ac_by_period.csv, n = 70,767). The sentence rounds 5.99 to $6.00."))
add_d("-0.4398", "0\\.4398", "Minimum Model 2 fitted value, printed by scripts/08_models.R ('Fitted range: -0.4398 to 0.8676') but not saved in a table.")
add_d("90,190", "90,190", "Derived: sum of before and after rows in the 12 bands with 30+ rows in both periods (check_6a_cost_per_watt_by_size_band_period.csv); also printed by 06_checks.R.")
add_d("125,522", "125,522", "Derived: sum of before and after rows for the 89 unflagged ZIPs (table_12_by_zip_and_period.csv).")
add_d("112.07", "112\\.07", "Robust SE is 112.0654 (recomputed); model_1 coefficients CSV stores it to 6 significant figures (112.065). Note: model_expectations_vs_estimates.csv shows 112.06 because 08_models.R rounds twice.")
add_d("95,683", "95,683", "Derived: 89,924 + 5,759 correctly classified rows (model_2_classification_0_5.csv); printed by 08_models.R.")
add_d("75.02", "75\\.02", "Derived: 95,683 / 127,548 = 75.02% (model_2_classification_0_5.csv); printed by 08_models.R.")

check <- function(v, d) {
  hit <- src$file[round(src$x, d) == v | round(100 * src$x, d) == v]
  if (length(hit)) return(list("match", hit))
  if (d == 0 && v != 0) for (k in 1:3) if (v %% 10^k == 0) {
    hit <- src$file[round(src$x, -k) == v]
    if (length(hit)) return(list(paste0("rounded (nearest ", format(10^k, big.mark = ","), ")"), hit))
  }
  list("FLAGGED", character(0))
}
res <- lapply(seq_len(nrow(nums)), function(i) check(nums$value[i], nums$decimals[i]))
nums$status <- sapply(res, `[[`, 1)
for (k in seq_len(nrow(derived))) {
  hit <- nums$shown == derived$shown[k] & grepl(derived$pattern[k], L[nums$line])
  nums$status[hit] <- "FLAGGED (derived)"
}
nums$sources <- sapply(res, function(r) { u <- unique(r[[2]]); if (!length(u)) "" else paste0(paste(head(u, 3), collapse = "; "), if (length(u) > 3) paste0("; +", length(u) - 3, " more") else "") })
nums$note <- ""
for (k in seq_len(nrow(derived))) nums$note[nums$shown == derived$shown[k] & grepl(derived$pattern[k], L[nums$line])] <- derived$note[k]
nums$note[!grepl("^FLAGGED", nums$status) & nums$note == "" & abs(nums$value) <= 31 & nums$value == round(nums$value)] <- "Small whole number (count, label, threshold or date part); matches trivially."

# ---- Write the audit -------------------------------------------------------------------
n_all <- nrow(nums); n_flag <- sum(grepl("^FLAGGED", nums$status))
md <- c("# Number audit for report/main.tex",
  "",
  sprintf("Written by scripts/10_number_audit.R on %s. Every number in the body of report/main.tex is listed with the saved output(s) that contain it.", format(Sys.time(), "%Y-%m-%d %H:%M %Z")),
  "",
  "**Rule.** A number matches when a value in a source file, rounded to the decimals shown, equals it (proportions are also compared as percents). Whole numbers that match only after rounding to the nearest 10, 100 or 1,000 are marked \"rounded\". A match shows the value exists in a saved output; it does not prove it is the value the sentence refers to, so approximate wording in the analyst's sentences is flagged with a note instead. Anything else is FLAGGED. Sources: all CSVs in output/tables, plus wrangling_log.md, codebook.md, cleaning_plan.md, data_provenance.md and raw_files_manifest.csv.",
  "",
  "## Summary", "",
  "| Status | Count |", "|---|---|",
  sprintf("| %s | %d |", names(table(nums$status)), as.integer(table(nums$status))),
  sprintf("| **Total checked** | **%d** |", n_all),
  "",
  sprintf("Flagged: %d. Each flagged number is listed below with an explanation where it is derived from saved outputs.", n_flag),
  "", "## Flagged numbers", "",
  "| Line | Number | Note |", "|---|---|---|",
  if (n_flag) sprintf("| %d | %s | %s |", nums$line[grepl("^FLAGGED", nums$status)], nums$shown[grepl("^FLAGGED", nums$status)],
                      ifelse(nums$note[grepl("^FLAGGED", nums$status)] == "", "No derivation recorded; check by hand.", nums$note[grepl("^FLAGGED", nums$status)])) else "| | none | |",
  "", "## All numbers", "",
  "| Line | Number | Status | Found in | Note |", "|---|---|---|---|---|",
  sprintf("| %d | %s | %s | %s | %s |", nums$line, nums$shown, nums$status, nums$sources, nums$note))
writeLines(md, out_file)
cat(sprintf("Numbers checked: %d; flagged: %d\nSaved: %s\n", n_all, n_flag, out_file))
print(table(nums$status))
if (n_flag) print(nums[grepl("^FLAGGED", nums$status), c("line", "shown", "status")], row.names = FALSE, right = FALSE)
