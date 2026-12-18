# 10_number_audit.R
# Lists every number in report/static/main.tex and checks it against the saved outputs.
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

tex_file <- file.path("report", "static", "main.tex")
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

# Numbers derived from saved outputs rather than stored in them. Their exact values,
# formulas and sources are saved by scripts/08_models.R in
# output/tables/report_derived_numbers.csv; each applies only on report lines matching
# its pattern, and is marked "derived (sourced)" with that table's entry as the note.
drv <- read.csv(file.path("output", "tables", "report_derived_numbers.csv"), check.names = FALSE)
pat <- data.frame(shown = c("28", "17,000", "6.00", "3,000", "90,190", "125,522", "112.07", "95,683", "75.02", "17", "23,500", "3.5", "-0.4398", "73.40", "82,002", "127,363", "1.2", "59"),
  pattern = c("increased by 28|about 28", "\\$17,000 to", "6\\.00 within four months", "around 3,000 per month", "90,190", "125,522", "112\\.07",
              "95,683", "75\\.02", "identifies only 17", "23,500", "about 3.5", "0\\.4398", "73.40", "82,002 of", "127,363 of", "1.2 percentage point decrease", "about 59\\\\% of the variation"),
  key = c("28%", "$17,000", "$6.00", "around 3,000 per month", "90,190", "125,522", "112.07", "95,683", "75.02%", "17%", "roughly $23,500", "about 3.5x", "-0.4398", "73.40%", "82,002 of 90,477 rows shown", "127,363 of 127,548 rows shown", "1.2 percentage point decrease", "about 59% of the variation"))
stopifnot(all(pat$key %in% drv[["Report shows"]]))
derived <- data.frame(shown = pat$shown, pattern = pat$pattern, note = sapply(pat$key, function(k) {
  r <- drv[drv[["Report shows"]] == k, ]
  sprintf("Derived (report_derived_numbers.csv): %s = %s from %s (n = %s); the report shows %s.", r$Formula, format(r$Computed, big.mark = ","), r$Source, format(r[["Rows (n)"]], big.mark = ","), k)
}), stringsAsFactors = FALSE)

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
  nums$status[hit] <- "derived (sourced)"
}
nums$sources <- sapply(res, function(r) { u <- unique(r[[2]]); if (!length(u)) "" else paste0(paste(head(u, 3), collapse = "; "), if (length(u) > 3) paste0("; +", length(u) - 3, " more") else "") })
nums$note <- ""
for (k in seq_len(nrow(derived))) nums$note[nums$shown == derived$shown[k] & grepl(derived$pattern[k], L[nums$line])] <- derived$note[k]
nums$note[!grepl("^FLAGGED", nums$status) & nums$note == "" & abs(nums$value) <= 31 & nums$value == round(nums$value)] <- "Small whole number (count, label, threshold or date part); matches trivially."

# ---- Write the audit -------------------------------------------------------------------
n_all <- nrow(nums); n_flag <- sum(grepl("^FLAGGED", nums$status))
md <- c("# Number audit for report/static/main.tex",
  "",
  sprintf("Written by scripts/10_number_audit.R on %s. Every number in the body of report/static/main.tex is listed with the saved output(s) that contain it.", format(Sys.time(), "%Y-%m-%d %H:%M %Z")),
  "",
  "**Rule.** A number matches when a value in a source file, rounded to the decimals shown, equals it (proportions are also compared as percents). Whole numbers that match only after rounding to the nearest 10, 100 or 1,000 are marked \"rounded\". A match shows the value exists in a saved output; it does not prove it is the value the sentence refers to, so numbers computed from saved outputs (ratios, sums, and values the analyst's sentences round) are marked \"derived (sourced)\" and cite output/tables/report_derived_numbers.csv, which records the exact value, formula and source. Anything else is FLAGGED. Sources: all CSVs in output/tables, plus wrangling_log.md, codebook.md, cleaning_plan.md, data_provenance.md and raw_files_manifest.csv.",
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
