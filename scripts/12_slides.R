# 12_slides.R
# Builds presentation/slides.pdf: a title slide, the three problem statements,
# Figures 1-9 (one per slide, titled with each figure's own title) and the
# recommendation. All wording is copied from proposal.md, report_text.md and the
# report's title page; nothing is written here.
# Reads: output/figures/fig_*.rds (saved by save_fig in 07_figures.R and 08_models.R),
#        documentation/proposal.md, documentation/report_text.md
# Writes: presentation/slides.pdf
# Packages: ggplot2, grid

suppressMessages(library(ggplot2))
library(grid)
source(file.path("scripts", "fig_style.R"))

# Paragraph that follows a markdown heading, as written
section_text <- function(file, heading) {
  L <- readLines(file, warn = FALSE, encoding = "UTF-8")
  i <- which(L == heading); stopifnot(length(i) == 1)
  j <- i + 1
  while (j <= length(L) && L[j] == "") j <- j + 1
  k <- j
  while (k + 1 <= length(L) && L[k + 1] != "" && !startsWith(L[k + 1], "#")) k <- k + 1
  paste(L[j:k], collapse = " ")
}
statements <- c(
  "1. Descriptive"  = section_text("documentation/proposal.md", "### 1. Descriptive"),
  "2. Predictive"   = section_text("documentation/proposal.md", "### 2. Predictive"),
  "3. Prescriptive" = section_text("documentation/proposal.md", "### 3. Prescriptive"))
recommendation <- section_text("documentation/report_text.md", "## Recommendation")

W <- 13.333; H <- 7.5   # 16:9 page, inches
dir.create("presentation", showWarnings = FALSE)
pdf(file.path("presentation", "slides.pdf"), width = W, height = H, encoding = "WinAnsi.enc", useDingbats = FALSE,
    title = "How NEM 3.0 Changed Residential Solar Costs and Ownership in SDG&E Territory")

# Wraps text to a measured width (inches) in the given font
wrap_in <- function(x, width_in, gp) {
  words <- strsplit(x, " ")[[1]]; lines <- character(0); cur <- ""
  for (w in words) {
    try <- if (cur == "") w else paste(cur, w)
    if (convertWidth(stringWidth(try), "in", valueOnly = TRUE) * 1 > width_in && cur != "") {
      lines <- c(lines, cur); cur <- w
    } else cur <- try
  }
  paste(c(lines, cur), collapse = "\n")
}
# R's pdf device draws "-" as a minus sign; the soft-hyphen code (\u00ad) draws the hyphen glyph
hyph <- function(x) gsub("-", "\u00ad", x, fixed = TRUE)
with_gp <- function(gp, expr) { pushViewport(viewport(gp = gp)); on.exit(popViewport()); expr }

slide_title <- function(x, size = 24) {
  gp <- gpar(fontsize = size, fontface = "bold")
  grid.text(hyph(with_gp(gp, wrap_in(x, W - 1.2, gp))), x = unit(0.6, "in"), y = unit(H - 0.55, "in"), just = c("left", "top"),
            gp = gpar(fontsize = size, fontface = "bold", col = "grey10"))
}
wrapped_block <- function(x, top_in, size, width_chars, face = "plain", gap = 0.9) {
  gp <- gpar(fontsize = size, fontface = face)
  txt <- with_gp(gp, wrap_in(x, W - 1.3, gp))
  g <- textGrob(hyph(txt), x = unit(0.6, "in"), y = unit(top_in, "in"), just = c("left", "top"),
                gp = gpar(fontsize = size, fontface = face, lineheight = 1.15, col = "grey15"))
  grid.draw(g)
  top_in - (length(strsplit(txt, "\n")[[1]]) * size * 1.15 + gap * size) / 72
}

# 1. Title slide (wording from the report's title page)
grid.newpage()
tgp <- gpar(fontsize = 30, fontface = "bold", lineheight = 1.15)
grid.text(with_gp(tgp, wrap_in("How NEM 3.0 Changed Residential Solar Costs and Ownership in SDG&E Territory", W - 2, tgp)),
          y = unit(H * 0.68, "in"), gp = tgp)
grid.text("Vince Magsayo", y = unit(H * 0.52, "in"), gp = gpar(fontsize = 20))
grid.text("BUAN 314/370: Analytics Project", y = unit(H * 0.45, "in"), gp = gpar(fontsize = 18))
grid.text(hyph(paste0("Repository: https://github.com/vmagsayo/buan314-370-project-magsayo\n",
                 "Interactive report: https://vmagsayo.github.io/buan314-370-project-magsayo/")),
          y = unit(H * 0.27, "in"), gp = gpar(fontsize = 14, lineheight = 1.3, col = "grey25"))

# 2. Problem statements (verbatim from proposal.md)
grid.newpage()
slide_title("Problem statements")
top <- H - 1.35
for (n in names(statements)) {
  top <- wrapped_block(n, top, 15, 120, "bold", gap = 0.3)
  top <- wrapped_block(statements[[n]], top, 13.5, 150)
}
stopifnot(top > 0.2)

# 3. Figures 1-9, each titled with its own title
figs <- sort(list.files(file.path("output", "figures"), pattern = "^fig_0[1-9]_.*[.]rds$", full.names = TRUE))
stopifnot(length(figs) == 9)
for (f in figs) {
  p <- readRDS(f)
  title <- gsub("\\s*\n\\s*", " ", p$labels$title)
  p$labels$title <- NULL
  num <- as.integer(sub("^fig_(\\d+)_.*", "\\1", basename(f)))
  # Fig 5 lists 89 ZIP rows in a panel about 324 pt tall on this page (3.6 pt per row), so its
  # labels are set to 3.5 pt to avoid overlap (6.5 pt in the full-page report figure)
  if (num == 5) p <- p + theme(axis.text.y = element_text(size = 3.5))
  w <- if (num %in% c(5)) 6.5 else if (num %in% c(6, 7)) 7.5 else 10
  grid.newpage()
  slide_title(title, size = if (nchar(title) > 75) 21 else 24)
  print(p, vp = viewport(x = unit(W / 2, "in"), y = unit(0.3, "in"), width = unit(w, "in"),
                         height = unit(H - 1.75, "in"), just = c("centre", "bottom")))
}

# 4. Recommendation (verbatim from report_text.md)
grid.newpage()
slide_title("Recommendation")
top <- wrapped_block(recommendation, H - 1.6, 20, 95)
stopifnot(top > 0.3)

invisible(dev.off())
cat("Saved: presentation/slides.pdf (", 3 + length(figs), " slides)\n", sep = "")
