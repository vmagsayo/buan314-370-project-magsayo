# 02_audit.R
# Prompt 5.1: audit the raw SDG&E file before anything is changed.
# Profiles every column and lists problems with counts and example rows.
# Writes documentation/data_audit.md. Reads data/raw only; changes nothing,
# drops nothing and saves no data file.
#
# Run from the project folder:  Rscript scripts/02_audit.R

suppressMessages({
  library(readr)
  library(readxl)
  library(dplyr)
})

raw_file <- file.path("data", "raw", "SDGE_Interconnection_Applications_Dataset_Historical-Oct2026.csv")
key_file <- file.path("data", "raw", "Interconnected_Applications_DataKey_12-03-2026_2.xlsx")
out_file <- file.path("documentation", "data_audit.md")

# Scope from the problem statements, used only to count problems in scope.
period_start <- as.Date("2021-09-01")
period_end   <- as.Date("2026-08-31")
download_day <- as.Date("2026-12-17")

# Values of these business-contact columns are not printed (privacy plan:
# they are dropped at load). Their counts are still profiled.
withheld <- c("Installer Phone", "Installer City", "Installer Zip", "CSLB Number")

# ---- Read everything as text, so nothing is converted or lost --------------
# Only empty cells count as missing. Spaces are kept so they can be checked.
raw <- suppressWarnings(read_csv(raw_file, col_types = cols(.default = "c"), na = "",
                                 trim_ws = FALSE, show_col_types = FALSE, progress = FALSE))
rows_read <- nrow(raw)
is_footer <- grepl("^Generated ", raw[[1]]) & rowSums(!is.na(raw[, -1])) == 0
footer_text <- raw[[1]][is_footer]
d <- raw[!is_footer, ]
n <- nrow(d)

num_re  <- "^\\s*-?[0-9]*\\.?[0-9]+([eE][-+]?[0-9]+)?\\s*$"
date_re <- "^\\d{4}-\\d{2}-\\d{2}$"
as_num  <- function(x) suppressWarnings(as.numeric(ifelse(grepl(num_re, x), x, NA)))
as_day  <- function(x) as.Date(ifelse(grepl(date_re, x), x, NA))
fmt     <- function(x, digits = 2) format(round(x, digits), big.mark = ",", scientific = FALSE, trim = TRUE)
cnt     <- function(x) format(x, big.mark = ",", trim = TRUE)
pct     <- function(k, total = n) sprintf("%.1f%%", 100 * k / total)
esc     <- function(x) gsub("\\|", "\\\\|", x)

# What readr would guess with its default settings (first 1,000 rows).
spec_default <- spec_csv(raw_file, show_col_types = FALSE)
default_guess <- vapply(spec_default$cols, function(z) sub("^collector_", "", class(z)[1]), "")

# ---- Data Key field names --------------------------------------------------
key <- suppressMessages(read_excel(key_file, sheet = 1, col_names = FALSE, col_types = "text"))
key_fields <- key[[2]][!is.na(key[[2]]) & key[[2]] != "Field"]
norm_name <- function(x) gsub("[^a-z]", "", tolower(sub("\\s+[0-9]+$", "", x)))
key_match <- function(col) {
  if (col %in% key_fields) return(list(status = "exact", field = col))
  hit <- key_fields[norm_name(key_fields) == norm_name(col)]
  if (length(hit) > 0) return(list(status = "different spelling", field = hit[1]))
  close <- key_fields[adist(norm_name(col), norm_name(key_fields))[1, ] <= 2]
  if (length(close) > 0) return(list(status = "different spelling", field = close[1]))
  pre <- key_fields[startsWith(norm_name(col), norm_name(key_fields)) & nchar(norm_name(key_fields)) >= 8]
  if (length(pre) > 0) return(list(status = "shortened name in Data Key", field = pre[1]))
  list(status = "not in Data Key", field = NA)
}

# ---- Profile every column --------------------------------------------------
id_like <- grepl("Id$|ID$|Zip|Phone|CSLB|Number", names(d))
profile <- list()
col_type <- c()
for (v in names(d)) {
  x <- d[[v]]
  present <- x[!is.na(x)]
  k_miss <- sum(is.na(x))
  share_num  <- if (length(present)) mean(grepl(num_re, present)) else NA
  share_date <- if (length(present)) mean(grepl(date_re, present)) else NA
  type <- if (!length(present)) "empty" else if (share_date == 1) "date" else
          if (share_num == 1 && !id_like[names(d) == v]) "numeric" else
          if (share_num == 1) "code (digits only)" else "text"
  col_type[v] <- type

  stats <- ""; common <- ""
  if (type == "numeric") {
    y <- as.numeric(present)
    stats <- paste(fmt(min(y)), fmt(median(y)), fmt(mean(y)), fmt(max(y)), sep = " / ")
  } else if (type == "date") {
    y <- as.Date(present)
    stats <- paste0(min(y), " / ", median(y), " / – / ", max(y))
  }
  if (type != "numeric" && length(present)) {
    if (v %in% withheld) {
      common <- "values withheld (privacy; dropped at load)"
    } else {
      tb <- sort(table(present), decreasing = TRUE)[1:min(3, length(unique(present)))]
      common <- paste0(esc(names(tb)), " (", cnt(as.integer(tb)), ")", collapse = "; ")
    }
  }
  profile[[v]] <- data.frame(
    column = v, type = type, readr_guess = default_guess[[v]],
    share_missing = pct(k_miss), missing = k_miss,
    distinct = length(unique(present)), stats = stats, common = common,
    stringsAsFactors = FALSE)
}
profile <- do.call(rbind, profile)

# ---- Problem checks --------------------------------------------------------
problems <- list()   # each: title, count text, detail, examples data frame
add_problem <- function(title, counts, detail = "", examples = NULL) {
  problems[[length(problems) + 1]] <<- list(title = title, counts = counts,
                                            detail = detail, examples = examples)
}
col_notes <- setNames(vector("list", ncol(d)), names(d))
note <- function(v, txt) col_notes[[v]] <<- c(col_notes[[v]], txt)
ex <- function(idx, cols, k = 3, fallback = NULL) {
  idx <- idx[!is.na(idx)]
  if (!length(idx) && !is.null(fallback)) idx <- fallback[!is.na(fallback)]
  idx <- head(idx, k)
  if (!length(idx)) return(NULL)
  cols <- setdiff(unique(c("Application Id", cols)), withheld)
  out <- d[idx, cols, drop = FALSE]
  out <- cbind(data.frame(`File row` = idx + 1, check.names = FALSE), out)  # +1 for header line
  out
}

sector <- d[["Customer Sector"]]; tech <- d[["Technology Type"]]
received <- as_day(d[["App Received Date"]])
approved <- as_day(d[["App Approved Date"]])
res_pv <- !is.na(sector) & sector == "Residential" & !is.na(tech) & tech == "Photovoltaic"
in_period <- !is.na(received) & received >= period_start & received <= period_end
in_scope <- res_pv & in_period
cost <- as_num(d[["Total System Cost"]]); ac <- as_num(d[["System Size AC"]])

# 1 Duplicated identifiers
dup <- duplicated(d[["Application Id"]]) | duplicated(d[["Application Id"]], fromLast = TRUE)
add_problem("Duplicated Application Id",
            paste0(cnt(sum(duplicated(d[["Application Id"]]))), " duplicated Ids (",
                   cnt(sum(dup)), " rows involved); ", cnt(sum(is.na(d[["Application Id"]]))),
                   " rows with no Application Id"),
            "", ex(which(dup | is.na(d[["Application Id"]])), c("Application Status", "Technology Type")))

# 2 Footer line
add_problem("Footer line at the end of the file",
            paste0(cnt(sum(is_footer)), " line, file line ", cnt(which(is_footer) + 1),
                   " of ", cnt(rows_read + 1)),
            paste0("Text: `", esc(footer_text), "`. It has a value in the first column only. ",
                   "It is not counted in the profile above, which uses the ", cnt(n), " data rows."),
            data.frame(`File row` = which(is_footer) + 1, `Application Id (first column)` = footer_text,
                       `Every other column` = "(blank)", check.names = FALSE))

# 3–4 Total System Cost out of range
lo <- !is.na(cost) & cost <= 100; hi <- !is.na(cost) & cost > 1e6
cost_cols <- c("Customer Sector", "Technology Type", "System Size AC", "Total System Cost",
               "Cost/Watt", "Third Party Owned", "App Received Date")
add_problem("Total System Cost at or below $100",
            paste0(cnt(sum(lo)), " rows in the whole file; ", cnt(sum(lo & in_scope)),
                   " residential PV rows received Sep 2021–Aug 2026"),
            paste0("Smallest value: $", fmt(min(cost, na.rm = TRUE)), "."),
            ex(which(lo & in_scope), cost_cols))
add_problem("Total System Cost above $1 million",
            paste0(cnt(sum(hi)), " rows in the whole file; ", cnt(sum(hi & in_scope)),
                   " residential PV rows received Sep 2021–Aug 2026"),
            paste0("Largest value: $", fmt(max(cost, na.rm = TRUE)), "."),
            ex(which(hi & in_scope), cost_cols))
note("Total System Cost", paste0(cnt(sum(lo)), " at or below $100; ", cnt(sum(hi)), " above $1M"))

# 5 Residential systems above 50 kW AC
big <- !is.na(sector) & sector == "Residential" & !is.na(ac) & ac > 50
add_problem("Residential systems above 50 kW AC",
            paste0(cnt(sum(big)), " residential rows (all technologies); ", cnt(sum(big & res_pv)),
                   " residential PV; ", cnt(sum(big & in_scope)), " residential PV received Sep 2021–Aug 2026"),
            paste0("Largest residential System Size AC: ", fmt(max(ac[!is.na(sector) & sector == "Residential"], na.rm = TRUE)), " kW."),
            ex(which(big & in_scope), c("Customer Sector", "Technology Type", "System Size DC",
                                        "System Size AC", "Inverter Size (kW AC)", "Total System Cost")))
note("System Size AC", paste0(cnt(sum(big)), " residential rows above 50 kW"))

# 6 Other impossible or implausible values
inv <- as_num(d[["Inverter Size (kW AC)"]])
tilt <- as_num(d[["Tilt"]]); az <- as_num(d[["Azimuth"]])
zero_ac <- !is.na(ac) & ac <= 0
big_inv <- !is.na(sector) & sector == "Residential" & !is.na(inv) & inv > 50
bad_tilt <- !is.na(tilt) & (tilt < 0 | tilt > 90)
bad_az <- !is.na(az) & (az < 0 | az >= 360)
appr_before <- !is.na(approved) & !is.na(received) & approved < received
future <- rep(FALSE, n)
for (v in names(d)[col_type == "date"]) future <- future | (!is.na(as_day(d[[v]])) & as_day(d[[v]]) > download_day)
add_problem("System Size AC at or below 0",
            paste0(cnt(sum(zero_ac)), " rows; ", cnt(sum(zero_ac & in_scope)), " in scope"),
            "The Data Key says some SDG&E applications before 2011 that were decommissioned may show 0.",
            ex(which(zero_ac), c("Application Status", "Technology Type", "System Size AC", "App Approved Date", "Decommissioned Date")))
add_problem("Residential Inverter Size (kW AC) above 50",
            paste0(cnt(sum(big_inv)), " rows; ", cnt(sum(big_inv & in_scope)), " in scope"),
            paste0("Largest: ", fmt(max(inv, na.rm = TRUE)), ". Compare with System Size AC in the examples."),
            ex(which(big_inv & in_scope), c("Customer Sector", "Technology Type", "System Size AC", "Inverter Size (kW AC)", "Inverter Quantity 1", "App Received Date"),
               fallback = which(big_inv)))
small_inv <- res_pv & !is.na(inv) & inv > 0 & !is.na(ac) & ac >= 1 & inv < ac / 10
add_problem("Residential PV Inverter Size (kW AC) less than one tenth of System Size AC",
            paste0(cnt(sum(small_inv)), " rows; ", cnt(sum(small_inv & in_scope)), " in scope"),
            "Values like these may be in a different unit or per-inverter rather than total; the Data Key does not say. Reported only, not interpreted.",
            ex(which(small_inv & in_scope), c("System Size AC", "Inverter Size (kW AC)", "Inverter Quantity 1", "Inverter Model 1")))
add_problem("Tilt outside 0–90 degrees or Azimuth outside 0–359 degrees",
            paste0(cnt(sum(bad_tilt)), " rows with Tilt out of range; ", cnt(sum(bad_az)), " rows with Azimuth out of range"),
            "Ranges taken from the Data Key's description of the application forms (tilt 0 to 90, azimuth 0 to 359).",
            ex(which(bad_tilt | bad_az), c("Technology Type", "Tilt", "Azimuth")))
add_problem("App Approved Date earlier than App Received Date",
            paste0(cnt(sum(appr_before)), " rows; ", cnt(sum(appr_before & in_scope)), " in scope"),
            "", ex(which(appr_before & in_scope), c("App Received Date", "App Complete Date", "App Approved Date")))
add_problem("Dates after the download date (2026-12-17)",
            paste0(cnt(sum(future)), " rows"), "",
            ex(which(future), names(d)[col_type == "date"]))
note("Inverter Size (kW AC)", paste0(cnt(sum(big_inv)), " residential rows above 50; ", cnt(sum(small_inv)), " residential PV rows below a tenth of System Size AC"))
note("Tilt", paste0(cnt(sum(bad_tilt)), " outside 0–90"))
note("Azimuth", paste0(cnt(sum(bad_az)), " outside 0–359"))

# 7 Categories spelled more than one way
# Two values count as the same category if they match after ignoring
# upper/lower case, spaces and punctuation.
skip_spell <- c(names(d)[col_type %in% c("numeric", "date", "code (digits only)", "empty")],
                withheld, "Application Id", "Preceding Id", "Superceding Id")
spell <- list(); spell_rows <- c()
for (v in setdiff(names(d), skip_spell)) {
  x <- d[[v]]; ok <- !is.na(x)
  key_v <- gsub("[^A-Z0-9]", "", toupper(x[ok]))
  tb <- table(key = key_v, raw = x[ok])
  tb <- as.data.frame(tb, stringsAsFactors = FALSE); tb <- tb[tb$Freq > 0, ]
  multi <- tb %>% group_by(key) %>% filter(n() > 1) %>% arrange(key, desc(Freq)) %>% ungroup()
  if (nrow(multi)) {
    minority <- multi %>% group_by(key) %>% slice(-1) %>% ungroup()
    spell[[v]] <- list(groups = length(unique(multi$key)), rows = sum(minority$Freq), multi = multi)
    note(v, paste0(cnt(length(unique(multi$key))), " categories spelled more than one way"))
    spell_rows <- c(spell_rows, head(which(x %in% minority$raw), 1))
  }
}
spell_tab <- if (length(spell)) data.frame(
  Column = names(spell),
  `Categories with more than one spelling` = sapply(spell, `[[`, "groups"),
  `Rows using a less common spelling` = sapply(spell, `[[`, "rows"), check.names = FALSE) else NULL
if (!is.null(spell_tab)) spell_tab <- spell_tab[order(-spell_tab[[3]]), ]
spell_detail <- c()
for (v in head(spell_tab$Column, 8)) {
  m <- spell[[v]]$multi
  top_keys <- m %>% group_by(key) %>% summarise(t = sum(Freq)) %>% arrange(desc(t)) %>% head(3)
  for (k in top_keys$key) {
    g <- m[m$key == k, ]
    spell_detail <- c(spell_detail, paste0("- **", esc(v), "**: ",
                      paste0("\"", esc(g$raw), "\" (", cnt(g$Freq), ")", collapse = " vs ")))
  }
}
spell_ex <- NULL
if ("Third Party Name" %in% names(spell)) {
  m <- spell[["Third Party Name"]]$multi
  k <- (m %>% group_by(key) %>% summarise(t = sum(Freq)) %>% arrange(desc(t)))$key[1]
  sp <- head(m$raw[m$key == k], 3)
  spell_ex <- ex(sapply(sp, function(z) which(d[["Third Party Name"]] == z)[1]),
                 c("Third Party Owned", "Third Party Name", "App Received Date"))
}
add_problem("Categories spelled more than one way",
            paste0(cnt(length(spell)), " columns; ", cnt(sum(sapply(spell, `[[`, "groups"))),
                   " categories; ", cnt(sum(sapply(spell, `[[`, "rows"))), " rows use a less common spelling"),
            "Matched ignoring case, spaces and punctuation. Example rows: three spellings of the most common Third Party Name.",
            spell_ex)

# 8 Dates outside the stated period (residential PV only)
before <- res_pv & !is.na(received) & received < period_start
after  <- res_pv & !is.na(received) & received > period_end
no_rec <- res_pv & is.na(received)
add_problem("Residential PV rows received outside September 2021 – August 2026",
            paste0("Of ", cnt(sum(res_pv)), " residential PV rows: ", cnt(sum(before)), " received before 2021-09-01; ",
                   cnt(sum(after)), " after 2026-08-31; ", cnt(sum(no_rec)), " with no received date; ",
                   cnt(sum(in_scope)), " inside the period"),
            "The file covers all years, so most out-of-period rows are older applications, not errors.",
            ex(c(head(which(before), 1), head(which(after), 1), head(which(no_rec), 1)),
               c("Customer Sector", "Technology Type", "App Received Date", "App Approved Date")))

# 9 Columns stored as the wrong type
wrong <- profile %>%
  mutate(issue = case_when(
    type == "code (digits only)" ~ "identifier or code made of digits; would be read as a number (leading zeros and exact digits can be lost)",
    type == "numeric" & readr_guess != "double" ~ paste0("all values are numbers but readr's default guess is ", readr_guess),
    type == "date" & readr_guess != "date" ~ paste0("all values are dates but readr's default guess is ", readr_guess),
    type == "text" & readr_guess %in% c("logical") ~ "readr's default guess is logical because the first 1,000 rows are blank",
    TRUE ~ NA_character_)) %>% filter(!is.na(issue))
mixed <- c()
for (v in names(d)[col_type == "text"]) {
  p <- d[[v]][!is.na(d[[v]])]; s <- mean(grepl(num_re, p))
  if (s >= 0.9) mixed <- rbind(mixed, data.frame(column = v, issue = paste0(sprintf("%.1f%%", 100 * s),
                     " of values are numbers; ", cnt(sum(!grepl(num_re, p))), " are not")))
}
wrong_all <- rbind(wrong[, c("column", "issue")], mixed)
for (i in seq_len(nrow(wrong_all))) note(wrong_all$column[i], "wrong type (see problem list)")
first_bad <- c(which(!is.na(d[["Service Zip"]]))[1], which(!is.na(d[["Match Somah Application"]]))[1],
               which(!is.na(d[["Generator Quantity 3"]]))[1])
add_problem("Columns stored as the wrong type",
            paste0(cnt(nrow(wrong_all)), " columns"),
            paste0("readr's default reading guesses each column's type from its first 1,000 rows. ",
                   "The type in the profile comes from all rows."),
            ex(first_bad, c("Service Zip", "Match Somah Application", "Generator Quantity 3")))

# 10 Blank Third Party Owned
tpo_blank <- is.na(d[["Third Party Owned"]])
add_problem("Blank Third Party Owned",
            paste0(cnt(sum(tpo_blank)), " rows in the whole file; ", cnt(sum(tpo_blank & res_pv)),
                   " residential PV; ", cnt(sum(tpo_blank & in_scope)),
                   " residential PV received Sep 2021–Aug 2026 (of ", cnt(sum(in_scope)), ")"),
            paste0("In scope, blanks by received date: ", cnt(sum(tpo_blank & in_scope & received <= as.Date("2023-04-14"))),
                   " on or before 2023-04-14 and ", cnt(sum(tpo_blank & in_scope & received > as.Date("2023-04-14"))), " after."),
            ex(which(tpo_blank & in_scope), c("Customer Sector", "Technology Type", "Third Party Owned",
                                              "Third Party Owned Type", "Total System Cost", "App Received Date")))

# 11 Columns the Data Key does not explain
km <- lapply(names(d), key_match)
km <- data.frame(column = names(d), status = sapply(km, `[[`, "status"),
                 field = sapply(km, function(z) ifelse(is.na(z$field), "", z$field)), stringsAsFactors = FALSE)
for (i in which(km$status != "exact")) note(km$column[i], if (km$status[i] == "not in Data Key")
  "not in Data Key" else paste0("Data Key calls it \"", km$field[i], "\""))
key_missing <- setdiff(key_fields, unique(c(names(d), km$field)))
add_problem("Columns the Data Key does not explain",
            paste0(cnt(sum(km$status == "not in Data Key")), " columns have no Data Key entry under any spelling; ",
                   cnt(sum(km$status != "exact" & km$status != "not in Data Key")), " columns match a Data Key field only under a different spelling, a shortened name or without their number; ",
                   cnt(length(key_missing)), " Data Key fields are not in the file"),
            paste0("Different spelling, e.g.: ",
                   paste0(head(paste0(km$column[!km$status %in% c("exact", "not in Data Key")], " → ",
                                      km$field[!km$status %in% c("exact", "not in Data Key")]), 4), collapse = "; "),
                   ". Data Key fields not in the file: ", ifelse(length(key_missing), paste(key_missing, collapse = "; "), "none"), ". ",
                   "Column names are covered, but some values are not: the NEM Tariff value \"NBT\" and the Interconnection Program codes ",
                   "are not defined in the Data Key (", cnt(length(unique(na.omit(d[["Interconnection Program"]])))), " distinct codes in this file)."),
            NULL)

# 12 Placeholder text in place of a value
ph <- c("None", "NONE", "none", "N/A", "n/a", "NA", "Unknown", "UNKNOWN", "UNK", "null", "NULL", "-", "0")
ph_tab <- c(); ph_rows <- c()
for (v in names(d)[col_type == "text"]) {
  hits <- d[[v]] %in% setdiff(ph, "0")
  if (any(hits)) {
    vals <- table(d[[v]][hits])
    ph_tab <- rbind(ph_tab, data.frame(column = v, values = paste0("\"", names(vals), "\" (", cnt(as.integer(vals)), ")", collapse = "; ")))
    note(v, "placeholder text such as \"None\"")
    ph_rows <- c(ph_rows, which(hits)[1])
  }
}
add_problem("Placeholder text used instead of a blank",
            paste0(cnt(if (is.null(ph_tab)) 0 else nrow(ph_tab)), " columns"),
            "Values such as \"None\", \"N/A\" or \"Unknown\" are stored as text, so they are not counted as missing above.",
            ex(head(ph_rows, 3), head(ph_tab$column, 3)))

# 13 Leading or trailing spaces
sp_cols <- c(); sp_rows <- c()
for (v in names(d)) { s <- grepl("^\\s|\\s$", d[[v]]); if (any(s)) { sp_cols <- rbind(sp_cols, data.frame(column = v, rows = sum(s))); sp_rows <- c(sp_rows, which(s)[1]) } }
add_problem("Leading or trailing spaces",
            paste0(cnt(if (is.null(sp_cols)) 0 else nrow(sp_cols)), " columns; ",
                   cnt(if (is.null(sp_cols)) 0 else sum(sp_cols$rows)), " cells"),
            if (!is.null(sp_cols)) paste0("Columns: ", paste0(sp_cols$column, " (", cnt(sp_cols$rows), ")", collapse = "; "), ".") else "",
            ex(head(sp_rows, 3), head(sp_cols$column, 3)))
for (v in sp_cols$column) note(v, "leading or trailing spaces")

for (v in names(d)) if (profile$missing[profile$column == v] == n) note(v, "always blank")

# ---- Monthly counts of residential PV by received month --------------------
month_tab <- data.frame(month = format(received[res_pv & !is.na(received) & received >= as.Date("2025-01-01")], "%Y-%m")) %>%
  count(month) %>% arrange(month)

# ---- Write the markdown ----------------------------------------------------
md <- c("# Data audit", "",
  paste0("File audited: `", raw_file, "` (downloaded 2026-12-17 by scripts/01_download.R). Written by scripts/02_audit.R on ",
         format(Sys.time(), "%Y-%m-%d %H:%M %Z"), ". Nothing was changed, dropped or saved as data."), "",
  paste0("Rows read: ", cnt(rows_read), " = ", cnt(n), " data rows + ", cnt(sum(is_footer)),
         " footer line. Columns: ", ncol(d), ". The profile uses the ", cnt(n), " data rows."), "",
  paste0("**Scope used for problem counts:** residential PV rows (Customer Sector = Residential and Technology Type = Photovoltaic) ",
         "received 2021-09-01 to 2026-08-31: ", cnt(sum(in_scope)), " rows. All residential PV rows: ", cnt(sum(res_pv)), "."), "",
  "**How to read the profile:** *Type* comes from all non-blank values: numeric = every value is a number; date = every value is YYYY-MM-DD; code (digits only) = an identifier or code made only of digits; text = anything else. Share missing counts empty cells only. Numeric columns show minimum / median / mean / maximum; date columns show earliest / median / – / latest. Text columns show the three most common values with counts. Values of installer phone, city, zip and CSLB number are withheld because those columns will be dropped at load.", "",
  "## Column profile", "",
  "| Column | Type | Share missing | Distinct values | Min / Median / Mean / Max (numeric) | Most common values (categorical) | Problems found |",
  "|---|---|---|---|---|---|---|",
  sprintf("| %s | %s | %s (%s) | %s | %s | %s | %s |", esc(profile$column), profile$type, profile$share_missing,
          cnt(profile$missing), cnt(profile$distinct), profile$stats, profile$common,
          sapply(profile$column, function(v) esc(paste(col_notes[[v]], collapse = "; ")))),
  "", "## Problems found", "",
  "Counts are for the whole file unless the scope above is named. Each problem shows up to three example rows; *File row* is the line number in the CSV (line 1 is the header). Nothing has been fixed.", "")

table_md <- function(df) {
  if (is.null(df) || !nrow(df)) return("No example rows (count is 0 or the problem is not about rows).")
  df[] <- lapply(df, function(z) { z <- as.character(z); z[is.na(z)] <- "(blank)"; esc(z) })
  c(paste0("| ", paste(esc(names(df)), collapse = " | "), " |"),
    paste0("|", paste(rep("---", ncol(df)), collapse = "|"), "|"),
    apply(df, 1, function(r) paste0("| ", paste(r, collapse = " | "), " |")))
}
for (i in seq_along(problems)) {
  p <- problems[[i]]
  md <- c(md, paste0("### ", i, ". ", p$title), "", paste0("**Count:** ", p$counts), "")
  if (nzchar(p$detail)) md <- c(md, p$detail, "")
  if (p$title == "Categories spelled more than one way" && !is.null(spell_tab))
    md <- c(md, table_md(spell_tab), "", "Examples of the variants (up to three per column, for the eight columns with the most rows affected):", "", spell_detail, "")
  if (p$title == "Columns stored as the wrong type") md <- c(md, table_md(wrong_all), "")
  if (p$title == "Columns the Data Key does not explain")
    md <- c(md, table_md(km[km$status != "exact", c("column", "status", "field")]), "")
  if (p$title == "Placeholder text used instead of a blank" && !is.null(ph_tab)) md <- c(md, table_md(ph_tab), "")
  md <- c(md, "Example rows:", "", table_md(p$examples), "")
}
md <- c(md, "## Residential PV applications by received month (2025–2026)", "",
  "Residential PV rows (all received dates in these months, no period filter). Shown so recent months can be compared with earlier ones; the data set is current as of Oct. 31, 2026.", "",
  "| Received month | Residential PV applications |", "|---|---|",
  sprintf("| %s | %s |", month_tab$month, cnt(month_tab$n)), "")
writeLines(md, out_file)
cat("Wrote", out_file, "\n")
cat("data rows:", n, " scope rows:", sum(in_scope), "\n")
