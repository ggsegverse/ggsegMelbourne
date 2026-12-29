#' Melbourne Subcortex Atlas
#'
#' The Melbourne Subcortex Atlas parcellates the human subcortex from
#' resting-state functional connectivity gradients, at four nested scales.
#' Each atlas is drawn in four views, two coronal and two axial, with the
#' surrounding brain in grey for anatomical context. All contain 2D polygon
#' geometry for [ggseg::geom_brain()] and 3D mesh data for
#' [ggseg3d::ggseg3d()].
#'
#' The scales are hierarchical: every parcel at a finer scale nests inside one
#' parcel of the scale above, so `melbourne_s1()` regions are unions of
#' `melbourne_s2()` regions and so on. Colour follows that hierarchy, one hue
#' per parent structure with its subdivisions in shades of that hue, so a
#' structure is recognisable at every scale.
#'
#' The `*_7t()` atlases are the 7 Tesla variants, derived from higher
#' resolution data and parcellated slightly more finely than their 3 Tesla
#' counterparts at the same scale.
#'
#' @section Structures per hemisphere:
#'
#' | Scale | 3T | 7T |
#' |---|---|---|
#' | I | 8 | 8 |
#' | II | 16 | 17 |
#' | III | 25 | 27 |
#' | IV | 27 | 31 |
#'
#' @family ggseg_atlases
#' @family subcortical_atlases
#' @name melbourne
#'
#' @references Tian Y, Margulies DS, Breakspear M, Zalesky A (2020).
#'   Topographic organization of the human subcortex unveiled with functional
#'   connectivity gradients. Nature Neuroscience 23:1421-1432.
#'   (\doi{10.1038/s41593-020-00711-6})
#'
#' @return A [ggseg.formats::ggseg_atlas] object (subcortical).
#' @examples
#' melbourne_s1()
#' plot(melbourne_s1())
NULL


#' @describeIn melbourne Scale I, 8 structures per hemisphere: hippocampus,
#'   amygdala, nucleus accumbens, pallidum, putamen, caudate, and the
#'   thalamus split into an anterior and a posterior division.
#' @export
melbourne_s1 <- function() .melbourne_s1

#' @describeIn melbourne Scale II, 16 structures per hemisphere. Each scale I
#'   structure splits in two, along an anterior-posterior, medial-lateral or
#'   core-shell axis.
#' @export
melbourne_s2 <- function() .melbourne_s2

#' @describeIn melbourne Scale III, 25 structures per hemisphere.
#' @export
melbourne_s3 <- function() .melbourne_s3

#' @describeIn melbourne Scale IV, 27 structures per hemisphere, the finest
#'   parcellation published for 3 Tesla data.
#' @export
melbourne_s4 <- function() .melbourne_s4

#' @describeIn melbourne Scale I from 7 Tesla data, 8 structures per
#'   hemisphere.
#' @export
melbourne_s1_7t <- function() .melbourne_s1_7t

#' @describeIn melbourne Scale II from 7 Tesla data, 17 structures per
#'   hemisphere.
#' @export
melbourne_s2_7t <- function() .melbourne_s2_7t

#' @describeIn melbourne Scale III from 7 Tesla data, 27 structures per
#'   hemisphere.
#' @export
melbourne_s3_7t <- function() .melbourne_s3_7t

#' @describeIn melbourne Scale IV from 7 Tesla data, 31 structures per
#'   hemisphere.
#' @export
melbourne_s4_7t <- function() .melbourne_s4_7t


#' Melbourne Subcortex Hippocampal Flatmap Atlases
#'
#' The hippocampal parcels of the Melbourne Subcortex Atlas, drawn on
#' HippUnfold's unfolded hippocampal sheet instead of in slices through the
#' volume. The parcels are sampled on the MNI152NLin6Asym surface, the space
#' the published volumes are already in, so no registration stands between
#' the source and the sheet.
#'
#' Melbourne divides the hippocampus along its long axis, so on the unfolded
#' sheet the parcels read as bands running from head to tail. Each keeps the
#' colour it has in the subcortical atlas of the same scale. Sheet the source
#' does not label is drawn as backdrop rather than filled in.
#'
#' Scale I leaves the hippocampus undivided, and the 7 Tesla volumes are
#' published on a 1.6 mm grid that leaves roughly a fifth of the sheet
#' unsampled, so neither is given a sheet.
#'
#' @family ggseg_atlases
#' @family hippocampal_atlases
#' @name melbourne_hippocampal
#'
#' @references Tian Y, Margulies DS, Breakspear M, Zalesky A (2020).
#'   Topographic organization of the human subcortex unveiled with functional
#'   connectivity gradients. Nature Neuroscience 23:1421-1432.
#'   (\doi{10.1038/s41593-020-00711-6})
#' @references DeKraker J, et al. (2022). Automated hippocampal unfolding for
#'   morphometry and subfield segmentation with HippUnfold. *eLife*, 11:e77945.
#'   \doi{10.7554/eLife.77945}
#'
#' @return A [ggseg.formats::ggseg_atlas] object (hippocampal).
#' @examples
#' melbourne_s3_hippocampal()
#' plot(melbourne_s3_hippocampal())
NULL

#' @describeIn melbourne_hippocampal Scale II, an anterior and a posterior
#'   division per hemisphere.
#' @export
# nolint next: object_usage_linter.
melbourne_s2_hippocampal <- function() .melbourne_s2_hippocampal

#' @describeIn melbourne_hippocampal Scale III, four parcels per hemisphere:
#'   a medial and a lateral head, body and tail.
#' @export
# nolint next: object_usage_linter.
melbourne_s3_hippocampal <- function() .melbourne_s3_hippocampal

#' @describeIn melbourne_hippocampal Scale IV, five parcels per hemisphere;
#'   the medial head splits in two.
#' @export
# nolint next: object_usage_linter.
melbourne_s4_hippocampal <- function() .melbourne_s4_hippocampal
