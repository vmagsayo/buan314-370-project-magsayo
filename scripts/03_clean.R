# 03_clean.R
# Applies the approved cleaning plan (documentation/cleaning_plan.md, "My
# decision" column) to the raw SDG&E file, in order, and writes the result
# to data/processed. After each step it reports rows before and after and
# checks the count against the plan. If a count differs from the plan, the
# script stops without writing anything.
#
# Reads data/raw only; never changes it.
# Writes: data/processed/sdge_residential_nem_pv_clean.csv
#         documentation/wrangling_log.md
#
# Run from the project folder:  Rscript scripts/03_clean.R

suppressMessages({
  library(readr)
  library(dplyr)
})

raw_file <- file.path("data", "raw", "SDGE_Interconnection_Applications_Dataset_Historical-Oct2026.csv")
out_file <- file.path("data", "processed", "sdge_residential_nem_pv_clean.csv")
log_file <- file.path("documentation", "wrangling_log.md")
script   <- "scripts/03_clean.R"

# Counts the plan predicts (cleaning_plan.md, combined table, steps applied
# in the approved order). Step 3 is 74, not the 80 in its own plan row,
# because 6 of those 80 rows were received in August 2026 and leave in step 2.
expect <- list(raw_rows = 414579, step1 = 414578, step2 = 128669,
               step3_values = 74, step4_values = 53, step5 = 128490,
               step6 = 127548, co_with_cost = 90477,
               step19_low = 1862, step19_high = 959,
               before_cutoff = 91056, after_cutoff = 36492)

log_rows <- list()
check <- function(label, actual, expected) {
  if (!isTRUE(all.equal(actual, expected))) {
    stop("STOPPED at ", label, ": got ", actual, " but the plan predicted ", expected,
         ". Nothing was written.", call. = FALSE)
  }
}
record <- function(step, what, why, before, after) {
  message(sprintf("Step %-3s rows before %s, after %s | %s", step,
                  format(before, big.mark = ","), format(after, big.mark = ","), what))
  log_rows[[length(log_rows) + 1]] <<- data.frame(step = step, what = what, why = why,
                                                  before = before, after = after)
}

# ---- Read, with types set at reading (plan step 13, option A) ---------------
# Your variables get their types here; every other column is read as text.
# Only empty cells count as missing.
d <- read_csv(raw_file, na = "", show_col_types = FALSE, progress = FALSE,
              col_types = cols(.default = col_character(),
                               `Total System Cost` = col_double(),
                               `Cost/Watt`         = col_double(),
                               `System Size AC`    = col_double(),
                               `App Received Date` = col_date(format = "%Y-%m-%d")))
check("reading", nrow(d), expect$raw_rows)
p <- problems(d)
# The only reading problem allowed is the footer line (one value instead of 122).
if (nrow(p) != 1 || p$row != nrow(d) + 1) stop("Unexpected reading problems:\n",
                                              paste(capture.output(print(p)), collapse = "\n"))

# ---- Step 1: remove the footer line by name (1A) ---------------------------
n0 <- nrow(d)
footer <- grepl("^Generated ", d$`Application Id`) & rowSums(!is.na(d[, -1])) == 0
d <- d[!footer, ]
check("step 1", nrow(d), expect$step1)
record("1", "Removed the footer line (\"Generated 2026-12-02T18:25:04...\")",
       "Approved (1A): it is not an application.", n0, nrow(d))

# ---- Step 2: keep Residential, Photovoltaic, SDG&E, received Sep 2021 - Jul 2026 (2B)
n0 <- nrow(d)
d <- d %>% filter(`Customer Sector` == "Residential",
                  `Technology Type` == "Photovoltaic",
                  Utility == "SDGE",
                  !is.na(`App Received Date`),
                  `App Received Date` >= as.Date("2021-09-01"),
                  `App Received Date` <= as.Date("2026-07-31"))
check("step 2", nrow(d), expect$step2)
record("2", "Kept rows with Customer Sector = Residential, Technology Type = Photovoltaic, Utility = SDGE and App Received Date 2021-09-01 to 2026-07-31",
       "Approved (2B): incomplete August data could skew the results.", n0, nrow(d))

# ---- Step 3: Total System Cost at or below $100 -> missing, keep row (3A) ---
n0 <- nrow(d)
hit <- !is.na(d$`Total System Cost`) & d$`Total System Cost` <= 100
check("step 3 (values changed)", sum(hit), expect$step3_values)
d$`Total System Cost`[hit] <- NA
record("3", paste0("Set Total System Cost to missing where it was at or below $100 (", sum(hit), " values); rows kept"),
       "Approved (3A): the ownership data can still be useful.", n0, nrow(d))

# ---- Step 4: Total System Cost above $1 million -> missing, keep row (4A) ---
n0 <- nrow(d)
hit <- !is.na(d$`Total System Cost`) & d$`Total System Cost` > 1e6
check("step 4 (values changed)", sum(hit), expect$step4_values)
d$`Total System Cost`[hit] <- NA
record("4", paste0("Set Total System Cost to missing where it was above $1,000,000 (", sum(hit), " values); rows kept"),
       "Approved (4A): same as 3; the other fields look valid.", n0, nrow(d))

# ---- Step 5: drop residential systems above 50 kW AC (5B) -------------------
n0 <- nrow(d)
d <- d %>% filter(!(`System Size AC` > 50))
check("step 5", nrow(d), expect$step5)
record("5", "Dropped rows with System Size AC above 50 kW",
       "Approved (5B): focusing on homeowners, not apartment buildings.", n0, nrow(d))

# ---- Step 6: drop blank Third Party Owned (non-NEM) rows (6B) ---------------
n0 <- nrow(d)
blank <- is.na(d$`Third Party Owned`)
if (!all(d$`NEMPV or nonNEMPV`[blank] == "nonNEMPV")) stop("STOPPED at step 6: some blank rows are not nonNEMPV, unlike the plan.")
d <- d[!blank, ]
check("step 6", nrow(d), expect$step6)
if (any(d$`NEMPV or nonNEMPV` != "NEMPV")) stop("STOPPED at step 6: nonNEMPV rows remain, unlike the plan.")
record("6", "Dropped rows with blank Third Party Owned (all nonNEMPV)",
       "Approved (6B): they don't have the information needed for my analysis.", n0, nrow(d))

# ---- Step 7: placeholder text (7C) -------------------------------------------
# Approved option C: no action; the columns holding placeholder text are not
# kept (step 10). Checked: none of the kept columns contains placeholder text.
keep_raw <- c("Application Id", "Total System Cost", "Cost/Watt", "Third Party Owned",
              "System Size AC", "App Received Date", "Service Zip")
ph <- c("None", "NONE", "N/A", "n/a", "NA", "Unknown", "UNKNOWN", "UNK", "null", "-")
if (any(sapply(d[keep_raw], function(x) any(as.character(x) %in% ph)))) stop("STOPPED at step 7: placeholder text found in a kept column.")
record("7", "No change: placeholder text exists only in columns that step 10 removes",
       "Approved (7C), recommended option.", nrow(d), nrow(d))

# ---- Step 8: Installer Name spellings (8C) ------------------------------------
record("8", "No change to values: Installer Name is removed in step 10 rather than standardized",
       "Approved (8C), recommended option: not used by any statement or model.", nrow(d), nrow(d))

# ---- Step 9: drop installer phone, city, zip and CSLB number (9A) -------------
n0c <- ncol(d)
d <- d %>% select(-`Installer Phone`, -`Installer City`, -`Installer Zip`, -`CSLB Number`)
record("9", paste0("Dropped 4 columns: Installer Phone, Installer City, Installer Zip, CSLB Number (columns ", n0c, " -> ", ncol(d), ")"),
       "Approved (9A), recommended option: privacy plan from the scorecard.", nrow(d), nrow(d))

# ---- Step 10: keep only the 7 columns used (10A) --------------------------------
n0c <- ncol(d)
d <- d %>% select(all_of(keep_raw))
record("10", paste0("Kept 7 columns: ", paste(keep_raw, collapse = ", "), " (columns ", n0c, " -> ", ncol(d), ")"),
       "Approved (10A), recommended option.", nrow(d), nrow(d))

# ---- Step 11 and 12: Service Zip as a category; snake_case names (11A, 12A) ---
d <- d %>% rename(application_id    = `Application Id`,
                  total_system_cost = `Total System Cost`,
                  cost_per_watt     = `Cost/Watt`,
                  third_party_owned = `Third Party Owned`,
                  system_size_ac_kw = `System Size AC`,
                  app_received_date = `App Received Date`,
                  service_zip       = `Service Zip`)
if (any(!grepl("^[0-9]{5}$", d$service_zip))) stop("STOPPED at step 11: a Service Zip is not 5 digits or is missing.")
d$service_zip <- factor(d$service_zip)
record("11", paste0("Stored Service Zip as a category (factor, ", nlevels(d$service_zip), " ZIP codes)"),
       "Approved (11A), recommended option.", nrow(d), nrow(d))
record("12", "Renamed the 7 columns to snake_case (see codebook)",
       "Approved (12A), recommended option.", nrow(d), nrow(d))

# ---- Step 13: types (13A) -------------------------------------------------------
# Set at reading (top of script); service_zip set to factor in step 11.
record("13", "Types set: application_id and third_party_owned text; total_system_cost, cost_per_watt and system_size_ac_kw numeric; app_received_date date; service_zip factor",
       "Approved (13A), recommended option.", nrow(d), nrow(d))

# ---- Steps 14-17: new variables ---------------------------------------------------
d <- d %>% mutate(
  after_cutoff     = as.integer(app_received_date > as.Date("2023-04-14")),                 # 14A
  tpo              = case_when(third_party_owned == "Yes" ~ 1L,
                               third_party_owned == "No"  ~ 0L, TRUE ~ NA_integer_),         # 15A
  cost_per_watt_ac = total_system_cost / (system_size_ac_kw * 1000),                         # 16A
  received_year    = as.integer(format(app_received_date, "%Y")),                            # 17A
  received_month   = as.integer(format(app_received_date, "%m")))
check("step 14 (before cutoff)", sum(d$after_cutoff == 0), expect$before_cutoff)
check("step 14 (after cutoff)",  sum(d$after_cutoff == 1), expect$after_cutoff)
if (any(is.na(d$tpo))) stop("STOPPED at step 15: tpo has missing values, unlike the plan.")
record("14", "Created after_cutoff (1 if received after 2023-04-14, else 0)", "Approved (14A), recommended option.", nrow(d), nrow(d))
record("15", "Created tpo (1 if Third Party Owned = Yes, 0 if No)", "Approved (15A), recommended option.", nrow(d), nrow(d))
record("16", "Created cost_per_watt_ac = total_system_cost / (system_size_ac_kw x 1,000), dollars per watt AC", "Approved (16A), recommended option.", nrow(d), nrow(d))
record("17", "Created received_year and received_month from app_received_date", "Approved (17A), recommended option.", nrow(d), nrow(d))

# ---- Step 18: drop the publisher's cost_per_watt column (18A) -----------------
n0c <- ncol(d)
d <- d %>% select(-cost_per_watt)
record("18", paste0("Dropped the publisher's cost_per_watt column (columns ", n0c, " -> ", ncol(d), ")"),
       "Approved (18A): redundant with cost_per_watt_ac, and it includes values computed from costs I rejected and, for third-party rows, from the tax-credit cost basis.",
       nrow(d), nrow(d))

# ---- Step 19: customer-owned cost per watt AC outside $1-$15 -> missing (19A) --
n0 <- nrow(d)
low  <- d$tpo == 0 & !is.na(d$cost_per_watt_ac) & d$cost_per_watt_ac < 1
high <- d$tpo == 0 & !is.na(d$cost_per_watt_ac) & d$cost_per_watt_ac > 15
check("step 19 (below $1 per watt)", sum(low), expect$step19_low)
check("step 19 (above $15 per watt)", sum(high), expect$step19_high)
d$total_system_cost[low | high] <- NA
d$cost_per_watt_ac[low | high]  <- NA
record("19", paste0("Set total_system_cost and cost_per_watt_ac to missing on customer-owned rows with cost per watt AC below $1 (",
                    sum(low), ") or above $15 (", sum(high), "); rows kept"),
       "Approved (19A): unrealistic prices could skew my regression, but the ownership data is still useful.", n0, nrow(d))

co_with_cost <- sum(d$tpo == 0 & !is.na(d$total_system_cost))
check("final customer-owned rows with a cost", co_with_cost, expect$co_with_cost)

# ---- Write outputs (only reached if every check passed) -------------------------
dir.create(dirname(out_file), showWarnings = FALSE, recursive = TRUE)
write_csv(d, out_file, na = "")

log <- do.call(rbind, log_rows)
lines <- c("# Wrangling log", "",
  paste0("Written by ", script, " on ", format(Sys.time(), "%Y-%m-%d %H:%M %Z"),
         ". Raw file: `", raw_file, "` (", format(expect$raw_rows, big.mark = ","),
         " lines read = 414,578 data rows + 1 footer). Processed file: `", out_file, "`."), "",
  "| Step | What changed | Why | Rows before | Rows after | Script |",
  "|---|---|---|---|---|---|",
  sprintf("| %s | %s | %s | %s | %s | %s |", log$step, log$what, log$why,
          format(log$before, big.mark = ","), format(log$after, big.mark = ","), script), "",
  paste0("Final file: ", format(nrow(d), big.mark = ","), " rows, ", ncol(d), " columns; ",
         format(co_with_cost, big.mark = ","), " customer-owned rows (tpo = 0) with a Total System Cost."),
  "", "## Review notes (no change to the data)", "",
  "- 2026-12-17, scripts/06_checks.R (checks 6c and 7c): rush-filter bug found in review. The March-April 2023 flags also caught April 15-30 rows, which are after the cutoff (41 rows in 6c, 48 in 7c), so the \"March and April 2023 only\" rows mixed periods and \"Before, all months\" did not equal \"excluding\" plus \"only\". Fixed by restricting both flags to after_cutoff = 0; the \"excluding\" rows were unaffected. The processed data file was not changed.")
writeLines(lines, log_file)

cat("\nAccounting:\n")
cat(sprintf("  %-40s %9s\n", "Lines read from raw file", format(expect$raw_rows, big.mark = ",")))
for (i in seq_len(nrow(log))) if (log$before[i] != log$after[i])
  cat(sprintf("  %-40s %9s\n", paste0("minus step ", log$step[i]), format(log$after[i] - log$before[i], big.mark = ",")))
cat(sprintf("  %-40s %9s\n", "= rows in processed file", format(nrow(d), big.mark = ",")))
cat("Customer-owned rows with a cost:", format(co_with_cost, big.mark = ","), "\n")
cat("Wrote", out_file, "and", log_file, "\n")
