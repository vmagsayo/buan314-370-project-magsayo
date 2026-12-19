# 11_report_appendix.R
# Writes the LaTeX tables that the static report reads with \input, built from the
# project's documentation so the report cannot drift from it:
#   report/static/key_variables.tex        key-variable table (Section 2), from documentation/codebook.md
#   report/static/appendix_codebook.tex     Appendix A, the full codebook table
#   report/static/appendix_wrangling.tex    Appendix B, the wrangling log table
# Reads only documentation; changes no data. Output is deterministic.
# Run from the project folder:  Rscript scripts/11_report_appendix.R

out_dir <- file.path("report", "static")

md_table <- function(file) {
  L <- readLines(file, warn = FALSE, encoding = "UTF-8")
  i <- which(grepl("^\\|", L))
  i <- i[seq_len(which(diff(c(i, Inf)) != 1)[1])]            # first table only
  cells <- lapply(L[i], function(x) trimws(strsplit(sub("^\\|", "", sub("\\|\\s*$", "", x)), "\\|")[[1]]))
  hdr <- cells[[1]]; body <- cells[-(1:2)]
  df <- as.data.frame(do.call(rbind, body), stringsAsFactors = FALSE); names(df) <- hdr; df
}

# Plain text -> LaTeX: escape specials and replace the few non-ASCII characters used.
tex <- function(x) {
  x <- gsub("`", "", x)
  x <- gsub("\\\\", "\\\\textbackslash{}", x)
  x <- gsub("([&%$#_{}])", "\\\\\\1", x)
  x <- gsub("~", "\\\\textasciitilde{}", x); x <- gsub("\\^", "\\\\textasciicircum{}", x)
  rep <- c("\u00d7" = "$\\\\times$", "\u00f7" = "$\\\\div$", "\u2013" = "--", "\u2014" = "---", "\u2192" = "$\\\\rightarrow$",
           "\u2264" = "$\\\\le$", "\u2265" = "$\\\\ge$", "\u201c" = "``", "\u201d" = "''", "\u2018" = "`", "\u2019" = "'", "\u2026" = "\\\\ldots{}", "\u2212" = "$-$")
  for (k in names(rep)) x <- gsub(k, rep[[k]], x, fixed = FALSE)
  x <- gsub("->", "$\\rightarrow$", x, fixed = TRUE)   # fixed = TRUE: the replacement is literal, so one backslash
  bad <- grepl("[^\\x01-\\x7F]", x, perl = TRUE)
  if (any(bad)) stop("Non-ASCII character left in: ", x[bad][1])
  x
}

write_tex <- function(lines, name) {
  f <- file.path(out_dir, name)
  con <- file(f, open = "wb"); writeLines(c(paste("% Written by scripts/11_report_appendix.R from the project documentation; do not edit by hand."), lines), con, useBytes = TRUE); close(con)
  cat("Saved:", f, "\n")
}

longtab <- function(spec, head, rows, caption, label) {
  c(sprintf("\\begin{longtable}{%s}", spec),
    sprintf("\\caption{%s}\\label{%s}\\\\", caption, label), "\\toprule", head, "\\midrule", "\\endfirsthead",
    "\\toprule", head, "\\midrule", "\\endhead", "\\bottomrule", "\\endlastfoot",
    rows, "\\end{longtable}")
}

# ---- Codebook -------------------------------------------------------------------------
cb <- md_table(file.path("documentation", "codebook.md"))
stopifnot(nrow(cb) == 11, all(c("Name", "Label", "Type", "Units", "Allowed values or range", "Share missing", "Transformation") %in% names(cb)))
short_units <- sub(" \\(.*$", "", cb$Units)                     # unit before any parenthetical note

# Key variables: the two targets and the predictors used by the models (documentation/model_plan.md).
role <- c(total_system_cost = "Model 1 outcome; descriptive comparison", tpo = "Model 2 outcome (yes/no); descriptive comparison",
          system_size_ac_kw = "Predictor in both models", after_cutoff = "Predictor in both models; defines the two periods",
          service_zip = "Predictor in both models (ZIP code dummies)", cost_per_watt_ac = "Descriptive comparison")
kv <- cb[match(names(role), cb$Name), ]
stopifnot(!anyNA(kv$Name))
write_tex(c("\\begin{table}[H]", "\\centering\\small",
  "\\caption{Key variables (definitions and units from the codebook, Appendix~\\ref{app:codebook}; missing shares out of 127,548 rows).}\\label{tab:keyvars}",
  "\\begin{tabularx}{\\textwidth}{@{}l Y l r Y@{}}", "\\toprule",
  "Variable & Label & Units & Missing & Role \\\\", "\\midrule",
  sprintf("\\texttt{%s} & %s & %s & %s & %s \\\\", tex(kv$Name), tex(kv$Label), tex(short_units[match(kv$Name, cb$Name)]), tex(kv$`Share missing`), tex(unname(role))),
  "\\bottomrule", "\\end{tabularx}", "\\end{table}"), "key_variables.tex")

head_cb <- "Name & Label & Type & Units & Allowed values or range & Missing & Transformation \\\\"
# Names may break after an underscore so they never run into the Label column.
rows_cb <- sprintf("\\texttt{%s} & %s & %s & %s & %s & %s & %s \\\\", gsub("\\_", "\\_\\allowbreak{}", tex(cb$Name), fixed = TRUE),
                   tex(cb$Label), tex(cb$Type), tex(cb$Units), tex(cb$`Allowed values or range`), tex(cb$`Share missing`), tex(cb$Transformation))
write_tex(c("{\\scriptsize\\setlength{\\tabcolsep}{3pt}",
  longtab("@{}p{0.15\\textwidth}p{0.12\\textwidth}p{0.07\\textwidth}p{0.15\\textwidth}p{0.17\\textwidth}p{0.07\\textwidth}p{0.17\\textwidth}@{}",
          head_cb, rows_cb, "Codebook for the processed file (127,548 rows, 11 columns), from \\texttt{documentation/codebook.md}. Definitions quoted from the Data Key, with sheet rows, are in that file's Notes column.", "tab:codebook"),
  "}"), "appendix_codebook.tex")

# ---- Wrangling log ---------------------------------------------------------------------
wl <- md_table(file.path("documentation", "wrangling_log.md"))
stopifnot(nrow(wl) == 19, identical(names(wl), c("Step", "What changed", "Why", "Rows before", "Rows after", "Script")))
head_wl <- "Step & What changed & Why (decision) & \\hd{Rows\\\\before} & \\hd{Rows\\\\after} \\\\"
rows_wl <- sprintf("%s & %s & %s & %s & %s \\\\", tex(wl$Step), tex(wl$`What changed`), tex(wl$Why), tex(wl$`Rows before`), tex(wl$`Rows after`))
write_tex(c("{\\scriptsize\\setlength{\\tabcolsep}{4pt}",
  longtab("@{}r p{0.37\\textwidth} p{0.31\\textwidth} r r@{}", head_wl, rows_wl,
          "Wrangling log, from \\texttt{documentation/wrangling\\_log.md}. Every step was run by \\texttt{scripts/03\\_clean.R}.", "tab:wrangling"),
  "}"), "appendix_wrangling.tex")
