# 04_validate.R
# Prompt 5.5: checks the processed file against the codebook and the
# wrangling log. It only reads; it changes nothing.
# Every test is run and reported. If any test fails, the script stops with
# a message that names the failed tests.
#
# Run from the project folder:  Rscript scripts/04_validate.R

suppressMessages(library(readr))

data_file     <- file.path("data", "processed", "sdge_residential_nem_pv_clean.csv")
codebook_file <- file.path("documentation", "codebook.md")
log_file      <- file.path("documentation", "wrangling_log.md")
expected_rows <- 127548
raw_lines     <- 414579   # lines read from the raw file (data rows + footer)

# Read every column as text so nothing is converted silently; each test
# converts what it needs and counts values that will not convert.
d <- read_csv(data_file, col_types = cols(.default = col_character()), na = "",
              show_col_types = FALSE, progress = FALSE)

# ---- Read the codebook table ---------------------------------------------------
md_table <- function(lines) {
  rows <- lines[grepl("^\\|", lines) & !grepl("^\\|\\s*-", lines)]
  cells <- lapply(rows, function(r) trimws(strsplit(sub("^\\|", "", sub("\\|\\s*$", "", r)), "(?<!\\\\)\\|", perl = TRUE)[[1]]))
  hdr <- cells[[1]]
  out <- as.data.frame(do.call(rbind, cells[-1]), stringsAsFactors = FALSE)
  names(out) <- hdr
  out
}
cb_lines <- readLines(codebook_file, warn = FALSE)
cb <- md_table(cb_lines[seq_len(which(grepl("^## service_zip values", cb_lines)) - 1)])
zip_line <- cb_lines[which(grepl("^## service_zip values", cb_lines)) + 2]
zip_values <- trimws(strsplit(zip_line, ",")[[1]])

rule_of <- function(v) sub("\\s*\\(.*$", "", cb$`Allowed values or range`[cb$Name == v])

results <- data.frame(test = character(), result = character(), detail = character(),
                      stringsAsFactors = FALSE)
add <- function(test, ok, detail) {
  results[nrow(results) + 1, ] <<- list(test, if (ok) "PASS" else "FAIL", detail)
}

# ---- Test 1: application_id is unique --------------------------------------------
dups <- sum(duplicated(d$application_id))
add("application_id is unique", dups == 0 && !anyNA(d$application_id),
    paste0(dups, " duplicated, ", sum(is.na(d$application_id)), " missing"))

# ---- Test 2: row count -------------------------------------------------------------
add("Row count equals 127,548", nrow(d) == expected_rows,
    paste0(format(nrow(d), big.mark = ","), " rows"))

# ---- Test 3: one codebook row per column ---------------------------------------------
add("Codebook has one row per column, same names", identical(sort(cb$Name), sort(names(d))) && nrow(cb) == ncol(d),
    paste0(nrow(cb), " codebook rows, ", ncol(d), " columns; not in codebook: ",
           paste(setdiff(names(d), cb$Name), collapse = ", "), "; not in data: ",
           paste(setdiff(cb$Name, names(d)), collapse = ", ")))

# ---- Test 4: numeric and date variables inside their codebook range ------------------
num_vars <- cb$Name[grepl("^Range:", sapply(cb$Name, rule_of))]
for (v in num_vars) {
  rule <- rule_of(v); x <- d[[v]]; present <- x[!is.na(x)]
  if (grepl("^Range: from", rule)) {                       # dates
    lims <- as.Date(regmatches(rule, gregexpr("\\d{4}-\\d{2}-\\d{2}", rule))[[1]])
    y <- as.Date(present, format = "%Y-%m-%d")
    bad <- sum(is.na(y)) + sum(y < lims[1] | y > lims[2], na.rm = TRUE)
  } else {                                                 # numbers
    y <- suppressWarnings(as.numeric(present))
    bad <- sum(is.na(y))
    num_after <- function(word) {
      m <- regmatches(rule, regexpr(paste0(word, " [0-9,.]+"), rule))
      if (length(m)) as.numeric(gsub(",", "", sub(paste0(word, " "), "", m))) else NA
    }
    gt <- num_after("more than"); ge <- num_after("at least")
    le <- num_after("up to");     lt <- num_after("less than")
    if (!is.na(gt)) bad <- bad + sum(y <= gt, na.rm = TRUE)
    if (!is.na(ge)) bad <- bad + sum(y <  ge, na.rm = TRUE)
    if (!is.na(le)) bad <- bad + sum(y >  le, na.rm = TRUE)
    if (!is.na(lt)) bad <- bad + sum(y >= lt, na.rm = TRUE)
  }
  add(paste0(v, " inside its codebook range"), bad == 0,
      paste0("rule \"", sub("^Range: ", "", rule), "\"; ", bad, " values outside or not readable"))
}

# ---- Test 5: categorical variables take only their codebook values -------------------
cat_vars <- cb$Name[grepl("^Values:", sapply(cb$Name, rule_of))]
for (v in cat_vars) {
  rule <- rule_of(v)
  allowed <- if (grepl("listed below the table", rule)) zip_values else
             trimws(strsplit(sub("^Values:\\s*", "", rule), ",")[[1]])
  present <- d[[v]][!is.na(d[[v]])]
  bad <- setdiff(unique(present), allowed)
  add(paste0(v, " takes only its codebook values"), length(bad) == 0,
      paste0(length(allowed), " allowed; ", sum(present %in% bad), " values not allowed",
             if (length(bad)) paste0(" (e.g. ", paste(head(bad, 3), collapse = ", "), ")") else ""))
}
id_bad <- sum(!grepl("^SDGE-INT-[0-9]+$", d$application_id))
add("application_id matches its codebook pattern", id_bad == 0, paste0(id_bad, " values do not match SDGE-INT-<digits>"))

# ---- Test 6: missing values only where the codebook allows them -----------------------
for (v in names(d)) {
  share <- cb$`Share missing`[cb$Name == v]
  stated <- as.numeric(gsub("[^0-9]", "", sub("^.*\\((.*)\\).*$", "\\1", share)))
  actual <- sum(is.na(d[[v]]))
  if (actual != stated) add(paste0(v, " missing count matches codebook"), FALSE,
                            paste0("codebook ", stated, ", data ", actual))
}
mismatch <- results$test[grepl("missing count matches", results$test)]
if (!length(mismatch)) add("Missing counts match the codebook for every column", TRUE, "all 11 columns match")

# ---- Test 6b: cost and cost per watt are missing on the same rows (step 19) ---------
pair_bad <- sum(is.na(d$total_system_cost) != is.na(d$cost_per_watt_ac))
add("total_system_cost and cost_per_watt_ac missing on the same rows", pair_bad == 0,
    paste0(pair_bad, " rows where only one of the two is missing"))

# ---- Test 7: wrangling log accounting adds up -------------------------------------------
wl <- md_table(readLines(log_file, warn = FALSE))
before <- as.numeric(gsub(",", "", wl$`Rows before`)); after <- as.numeric(gsub(",", "", wl$`Rows after`))
chain_ok <- all(before[-1] == after[-length(after)])
removed <- sum(before - after)
acc_ok <- before[1] == raw_lines && after[length(after)] == nrow(d) && raw_lines - removed == nrow(d) && chain_ok
add("Wrangling log row accounting adds up", acc_ok,
    paste0(format(before[1], big.mark = ","), " read - ", format(removed, big.mark = ","),
           " removed over ", nrow(wl), " steps = ", format(before[1] - removed, big.mark = ","),
           "; file has ", format(nrow(d), big.mark = ","), "; each step starts where the last ended: ", chain_ok))

# ---- Report --------------------------------------------------------------------------
cat("\nValidation of", data_file, "\n\n")
for (i in seq_len(nrow(results))) cat(sprintf("%-4s  %-52s %s\n", results$result[i], results$test[i], results$detail[i]))
failed <- results$test[results$result == "FAIL"]
if (length(failed)) {
  stop("\nVALIDATION FAILED (", length(failed), " of ", nrow(results), " tests): ",
       paste(failed, collapse = "; "), call. = FALSE)
}
cat("\nAll", nrow(results), "tests passed.\n")
