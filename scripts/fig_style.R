# fig_style.R
# Project figure style and fixed category colors. Every figure script loads it with
#   source(file.path("scripts", "fig_style.R"))
# Running it on its own also rewrites docs/project_colors.css (the same colors as
# CSS variables, for the HTML report) and prints the color-vision check.
#
# Colors: Okabe-Ito palette (blue, orange, reddish purple) plus a dark teal chosen so the
# ownership pair stays apart under simulated colour-vision deficiency (see cvd_check);
# the Okabe-Ito palette is designed to stay distinguishable under
# common color-vision deficiencies. A category keeps the same color in every figure.

suppressMessages(library(ggplot2))

project_colors <- c(
  period_before = "#0072B2",   # blue:            received on or before Apr 14, 2023 (after_cutoff = 0)
  period_after  = "#E69F00",   # orange:          received after Apr 14, 2023 (after_cutoff = 1)
  owner_customer = "#004D40",  # dark teal:       customer-owned (tpo = 0)
  owner_third    = "#CC79A7",  # reddish purple:  third-party owned (tpo = 1)
  neutral        = "#333333",  # dark grey:       single-series marks and the cutoff line
  div_low  = "#2166AC", div_mid = "#FFFFFF", div_high = "#B2182B"   # diverging scale for correlations
)
period_levels <- c("On or before Apr 14, 2023", "After Apr 14, 2023")
owner_levels  <- c("Customer-owned", "Third-party owned")
period_colors <- setNames(unname(project_colors[c("period_before", "period_after")]), period_levels)
owner_colors  <- setNames(unname(project_colors[c("owner_customer", "owner_third")]), owner_levels)
period_label  <- function(after_cutoff) factor(ifelse(after_cutoff == 1, period_levels[2], period_levels[1]), levels = period_levels)
owner_label   <- function(tpo) factor(ifelse(tpo == 1, owner_levels[2], owner_levels[1]), levels = owner_levels)

cutoff_date <- as.Date("2023-04-14")
fig_width_in <- 6.5
source_note <- "Source: California DG Stats, SDG&E Interconnected Applications, Oct. 31, 2026 release."
caption_rows <- function(n, extra = NULL) paste0(source_note, " Rows shown: ", format(n, big.mark = ","), ".",
                                                 if (!is.null(extra)) paste0(" ", extra))

# White background, light gridlines, text sized for slides
theme_project <- function(base_size = 13) {
  theme_minimal(base_size = base_size) +
    theme(plot.background = element_rect(fill = "white", colour = NA),
          panel.background = element_rect(fill = "white", colour = NA),
          panel.grid.major = element_line(colour = "grey88", linewidth = 0.4),
          panel.grid.minor = element_blank(),
          plot.title = element_text(face = "bold", size = rel(1.05)),
          plot.title.position = "plot", plot.caption.position = "plot",
          plot.caption = element_text(size = rel(0.68), colour = "grey30", hjust = 0),
          axis.title = element_text(size = rel(0.9)),
          legend.position = "top", legend.title = element_blank())
}

wrap_text <- function(x, width) paste(strwrap(x, width), collapse = "\n")

# Saves PNG and PDF; wraps the title and caption so they fit the 6.5-inch width
save_fig <- function(p, num, name, height, title_width = 52, caption_width = 105) {
  if (!is.null(p$labels$title))   p$labels$title   <- wrap_text(p$labels$title, title_width)
  if (!is.null(p$labels$caption)) p$labels$caption <- wrap_text(p$labels$caption, caption_width)
  base <- file.path("output", "figures", sprintf("fig_%02d_%s", num, name))
  ggsave(paste0(base, ".png"), p, width = fig_width_in, height = height, units = "in", dpi = 300, bg = "white")
  ggsave(paste0(base, ".pdf"), p, width = fig_width_in, height = height, units = "in", bg = "white", device = grDevices::pdf, encoding = "WinAnsi.enc")
  # The plot object is also kept (gitignored, it holds row-level data) so 12_slides.R can redraw it
  saveRDS(p, paste0(base, ".rds"))
  cat("Saved:", paste0(base, c(".png", ".pdf")), sep = "\n  ")
}

# ---- Color-vision check -----------------------------------------------------------
# Simulates protanopia, deuteranopia and tritanopia (Machado et al. 2009, severity 1.0,
# applied in linear RGB), then measures how far apart each pair of category colors
# stays (CIE76 colour difference in Lab). Also reports the lightness (L*) of each color.
cvd_check <- function(cols = project_colors[c("period_before", "period_after", "owner_customer", "owner_third")]) {
  M <- list(normal = diag(3),
    protanopia   = matrix(c(0.152286, 1.052583, -0.204868, 0.114503, 0.786281, 0.099216, -0.003882, -0.048116, 1.051998), 3, byrow = TRUE),
    deuteranopia = matrix(c(0.367322, 0.860646, -0.227968, 0.280085, 0.672501, 0.047413, -0.011820, 0.042940, 0.968881), 3, byrow = TRUE),
    tritanopia   = matrix(c(1.255528, -0.076749, -0.178779, -0.078411, 0.930809, 0.147602, 0.004733, 0.691367, 0.303900), 3, byrow = TRUE))
  to_lin <- function(v) ifelse(v <= 0.04045, v / 12.92, ((v + 0.055) / 1.055)^2.4)
  to_srgb <- function(v) { v <- pmin(pmax(v, 0), 1); ifelse(v <= 0.0031308, 12.92 * v, 1.055 * v^(1 / 2.4) - 0.055) }
  rgb01 <- t(col2rgb(cols)) / 255
  pairs <- combn(names(cols), 2)
  out <- do.call(rbind, lapply(names(M), function(k) {
    sim <- to_srgb(t(M[[k]] %*% t(to_lin(rgb01))))
    lab <- grDevices::convertColor(sim, from = "sRGB", to = "Lab"); rownames(lab) <- names(cols)
    data.frame(vision = k, pair = paste(pairs[1, ], "vs", pairs[2, ]),
               delta_E = round(apply(pairs, 2, function(p) sqrt(sum((lab[p[1], ] - lab[p[2], ])^2))), 1))
  }))
  out
}

if (sys.nframe() == 0) {   # only when run directly, not when sourced
  css <- c("/* Project category colors. Generated by scripts/fig_style.R; same values as the R figures. */", ":root {",
           sprintf("  --color-%s: %s;", gsub("_", "-", names(project_colors)), project_colors), "}")
  writeLines(css, file.path("docs", "project_colors.css"))
  cat("Saved: docs/project_colors.css\n")
  print(cvd_check(), row.names = FALSE)
  lab <- grDevices::convertColor(t(col2rgb(project_colors[1:4])) / 255, from = "sRGB", to = "Lab")
  print(data.frame(color = names(project_colors)[1:4], hex = project_colors[1:4], lightness_L = round(lab[, 1], 1)), row.names = FALSE)
}
