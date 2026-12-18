# 01_download.R
# Downloads the California DG Stats Interconnected Applications data set
# (all three utilities), its Data Key and its Read Me into data/raw under the
# publisher's own file names, unzips the data file (keeping the zip), and
# writes the addresses, download time, file sizes, SHA-256 checksums and the
# rows and columns of each data file to documentation/data_provenance.md.
#
# Rules this script follows:
# - It never edits a file in data/raw. Files are only added, never changed.
# - If a file with the same name is already in data/raw and its checksum
#   matches the one recorded at its last download, it is not downloaded again.
# - No filtering happens here. SDG&E rows are selected later, in cleaning.
#
# Run from the project folder:  Rscript scripts/01_download.R

library(readr)
library(openssl)

raw_dir      <- file.path("data", "raw")
manifest     <- file.path("documentation", "raw_files_manifest.csv")
provenance   <- file.path("documentation", "data_provenance.md")
dir.create(raw_dir, showWarnings = FALSE, recursive = TRUE)
options(timeout = 1800)  # the data file is about 160 MB

sources <- data.frame(
  item = c("Data file", "Data Key", "Read Me"),
  url  = c(
    "https://www.californiadgstats.ca.gov/download/interconnection_rule21_applications/",
    "https://www.californiadgstats.ca.gov/get_file/interconnected_applications_key/",
    "https://www.californiadgstats.ca.gov/get_file/interconnected_applications_readme/"
  ),
  stringsAsFactors = FALSE
)

# ---- Find the publisher's file name without downloading -------------------
# Uses the Content-Disposition header if the server sends one, otherwise the
# last part of the final address after redirects.
original_name <- function(url) {
  h <- curlGetHeaders(url, redirect = TRUE)
  cd <- grep("^content-disposition:", h, ignore.case = TRUE, value = TRUE)
  if (length(cd) > 0) {
    nm <- sub('.*filename="?([^";]+)"?.*', "\\1", cd[length(cd)])
    return(trimws(nm))
  }
  loc <- grep("^location:", h, ignore.case = TRUE, value = TRUE)
  final <- if (length(loc) > 0) trimws(sub("^location:\\s*", "", loc[length(loc)],
                                            ignore.case = TRUE)) else url
  basename(sub("\\?.*$", "", final))
}

sha256_file <- function(path) {
  con <- file(path, "rb")
  on.exit(close(con))
  as.character(openssl::sha256(con))
}

old <- if (file.exists(manifest)) read_csv(manifest, col_types = cols(.default = "c")) else NULL

# ---- Download (or skip) each file ------------------------------------------
records <- list()
for (i in seq_len(nrow(sources))) {
  url  <- sources$url[i]
  name <- original_name(url)
  dest <- file.path(raw_dir, name)
  prev <- if (!is.null(old)) old[old$file == name, ] else NULL

  if (file.exists(dest) && !is.null(prev) && nrow(prev) == 1 &&
      sha256_file(dest) == prev$sha256) {
    message("Already present with the same checksum, not downloaded again: ", name)
    downloaded_at <- prev$downloaded_at
    action <- "kept (same checksum)"
  } else if (file.exists(dest)) {
    stop("A file named ", name, " is already in data/raw but its checksum is ",
         "not on record. It was not overwritten. Check it by hand.")
  } else {
    message("Downloading ", name)
    tmp <- paste0(dest, ".part")
    status <- download.file(url, tmp, mode = "wb", quiet = TRUE, method = "libcurl")
    if (status != 0) stop("Download failed for ", url)
    file.rename(tmp, dest)
    downloaded_at <- format(Sys.time(), "%Y-%m-%d %H:%M:%S %Z")
    action <- "downloaded"
  }

  records[[length(records) + 1]] <- data.frame(
    item = sources$item[i], url = url, file = name,
    downloaded_at = downloaded_at, bytes = as.character(file.size(dest)),
    sha256 = sha256_file(dest), action = action, stringsAsFactors = FALSE
  )
}
files <- do.call(rbind, records)

# ---- Unzip the data file, keeping the zip ----------------------------------
for (z in files$file[grepl("\\.zip$", files$file, ignore.case = TRUE)]) {
  zip_path <- file.path(raw_dir, z)
  inside <- unzip(zip_path, list = TRUE)
  inside <- inside[inside$Length > 0 & !grepl("^__MACOSX/", inside$Name), ]
  for (f in inside$Name) {
    out <- file.path(raw_dir, basename(f))
    already <- file.exists(out)
    if (file.exists(out)) {
      message("Already unzipped, left as is: ", basename(f))
    } else {
      unzip(zip_path, files = f, exdir = raw_dir, junkpaths = TRUE)
      message("Unzipped: ", basename(f))
    }
    prev <- if (!is.null(old)) old[old$file == basename(f), ] else NULL
    files <- rbind(files, data.frame(
      item = paste0("Unzipped from ", z), url = "(inside the zip above)",
      file = basename(f),
      downloaded_at = if (!is.null(prev) && nrow(prev) == 1) prev$downloaded_at
                      else format(Sys.time(), "%Y-%m-%d %H:%M:%S %Z"),
      bytes = as.character(file.size(out)), sha256 = sha256_file(out),
      action = if (already) "already unzipped" else "unzipped", stringsAsFactors = FALSE
    ))
  }
}

# ---- Rows and columns of each data file ------------------------------------
# Reads only the first two columns to count rows, so the whole file is not
# loaded into memory. Quoted line breaks inside fields are handled by readr.
# Each publisher file ends with one footer line such as
# "Generated 2026-12-02T18:25:04...+00:00" that has a value in the first
# column only. Footer lines are counted separately, not as data rows.
# Nothing is removed from any file.
data_files <- files$file[grepl("\\.(csv|txt)$", files$file, ignore.case = TRUE)]
shape <- data.frame(file = character(), rows = character(),
                    footer = character(), columns = character())
for (f in data_files) {
  path <- file.path(raw_dir, f)
  header <- names(read_csv(path, n_max = 0, col_types = cols(.default = "c"),
                           show_col_types = FALSE))
  first_cols <- suppressWarnings(
    read_csv(path, col_select = 1:2, col_types = cols(.default = "c"),
             show_col_types = FALSE, progress = FALSE))
  is_footer <- grepl("^Generated ", first_cols[[1]]) & is.na(first_cols[[2]])
  shape <- rbind(shape, data.frame(
    file    = f,
    rows    = format(sum(!is_footer), big.mark = ","),
    footer  = as.character(sum(is_footer)),
    columns = as.character(length(header))))
}

write_csv(files[, c("item", "url", "file", "downloaded_at", "bytes", "sha256")], manifest)

# ---- Write the download facts into the provenance file ---------------------
# Only the block between the two marker lines is replaced; anything written
# by hand elsewhere in the file is kept.
start_mark <- "<!-- BEGIN 01_download.R -->"
end_mark   <- "<!-- END 01_download.R -->"
fmt_mb <- function(b) {
  b <- as.numeric(b)
  ifelse(b < 1e6, sprintf("%.1f KB", b / 1e3), sprintf("%.1f MB", b / 1e6))
}

block <- c(
  start_mark,
  "## Download record (written by scripts/01_download.R)",
  "",
  paste0("Script last run: ", format(Sys.time(), "%Y-%m-%d %H:%M:%S %Z"), "."),
  "",
  "| Item | Address | File (publisher's name) | Downloaded | Size (bytes) | Size | SHA-256 |",
  "|---|---|---|---|---|---|---|",
  sprintf("| %s | %s | %s | %s | %s | %s | `%s` |",
          files$item, files$url, files$file, files$downloaded_at,
          trimws(format(as.numeric(files$bytes), big.mark = ",", scientific = FALSE)),
          fmt_mb(files$bytes), files$sha256),
  "",
  "| Data file | Data rows (not counting the header or footer) | Footer lines | Columns |",
  "|---|---|---|---|",
  sprintf("| %s | %s | %s | %s |", shape$file, shape$rows, shape$footer, shape$columns),
  "",
  "Checksums are also kept in documentation/raw_files_manifest.csv so a rerun can tell whether a file is unchanged.",
  end_mark
)

if (file.exists(provenance)) {
  txt <- readLines(provenance, warn = FALSE)
  s <- which(txt == start_mark); e <- which(txt == end_mark)
  txt <- if (length(s) == 1 && length(e) == 1) {
    c(txt[seq_len(s - 1)], block, txt[-seq_len(e)])
  } else {
    c(txt, "", block)
  }
} else {
  txt <- c("# Data provenance", "", block)
}
writeLines(txt, provenance)

print(files[, c("file", "bytes", "action")], row.names = FALSE)
print(shape, row.names = FALSE)
