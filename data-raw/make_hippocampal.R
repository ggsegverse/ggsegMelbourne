# Create Melbourne Subcortex Hippocampal Flatmap Atlases
#
# Source: https://github.com/yetianmed/subcortex
# Reference: Tian Y, et al. (2020). Nature Neuroscience, 23:1421-1432.
#
# The published volumes are in MNI152NLin6Asym, one of the templates
# HippUnfold publishes a surface for, so the hippocampal parcels are sampled
# in their own space and no registration is involved. That is why these read
# the untouched source volumes rather than the registered ones
# data-raw/make_melbourne.R builds.
#
# Run with: Rscript data-raw/make_hippocampal.R

library(ggseg.extra)
library(ggseg.formats)

# create_hippocampal_from_volume()
stopifnot(packageVersion("ggseg.extra") >= "1.9.9.9209")

source_dir <- here::here("data-raw", "source")
sysdata_path <- here::here("R", "sysdata.rda")
load(sysdata_path)

# Scale I has one undivided hippocampus per hemisphere, and the 7T volumes
# sit on a 1.6 mm grid that leaves a fifth of the sheet unsampled, so neither
# earns a sheet of its own.
scales <- c("S2", "S3", "S4")

capitalise_token <- function(x) {
  lowercase_only <- x == tolower(x)
  x[lowercase_only] <- sub("^(.)", "\\U\\1", x[lowercase_only], perl = TRUE)
  x
}

# The hemisphere suffix is left on, because the pipeline reads it to refuse a
# parcel that one hemisphere's surface sampled from the other's.
titled_source_name <- function(x) {
  structure <- sub("(_[LR]|-[lr]h)$", "", x)
  titled <- vapply(
    strsplit(structure, "_", fixed = TRUE),
    function(tokens) paste(capitalise_token(tokens), collapse = "_"),
    character(1)
  )
  paste0(titled, sub("^.*(-[lr]h)$", "\\1", x))
}

build_scale <- function(scale) {
  lookup <- utils::read.csv(
    file.path(source_dir, sprintf("Melbourne_%s_lookup.csv", scale)),
    header = FALSE,
    col.names = c("idx", "name"),
    fileEncoding = "UTF-8-BOM"
  )

  # Colour is taken from the subcortical atlas of the same scale rather than
  # recomputed, so a parcel is the same colour on the sheet as in the volume.
  palette <- atlas_palette(get(paste0(".melbourne_", tolower(scale))))
  hemi <- ifelse(grepl("-lh$", lookup$name), "Left", "Right")
  subcortical_label <- paste(
    sub("(-[lr]h)$", "", titled_source_name(lookup$name)),
    hemi,
    sep = "_"
  )
  rgb <- grDevices::col2rgb(palette[subcortical_label])

  lut <- data.frame(
    idx = lookup$idx,
    label = titled_source_name(lookup$name),
    R = as.integer(rgb[1, ]),
    G = as.integer(rgb[2, ]),
    B = as.integer(rgb[3, ]),
    stringsAsFactors = FALSE
  )

  create_hippocampal_from_volume(
    input_volume = file.path(source_dir, sprintf("Melbourne_%s.nii.gz", scale)),
    input_lut = lut,
    template = "MNI152NLin6Asym",
    pattern = "^Hippocampus",
    atlas_name = paste0("melbourne_", tolower(scale), "_hippocampal")
  ) |>
    atlas_polish(keep = 0.25, smoothness = 0.4)
}

for (scale in scales) {
  atlas <- build_scale(scale)
  assign(paste0(".melbourne_", tolower(scale), "_hippocampal"), atlas)
  cli::cli_alert_info(
    "{scale}: {length(atlas_labels(atlas))} parcels on the sheet"
  )
}

built <- ls(all.names = TRUE, pattern = "^\\.melbourne_")
save(list = built, file = sysdata_path, compress = "xz", version = 3)
cli::cli_alert_success(
  "Saved {length(built)} atlases to {.path {sysdata_path}}"
)
