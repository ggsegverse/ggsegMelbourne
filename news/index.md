# Changelog

## ggsegMelbourne 0.2.0

- New
  [`melbourne_s2_hippocampal()`](https://ggsegverse.github.io/ggsegMelbourne/reference/melbourne_hippocampal.md),
  [`melbourne_s3_hippocampal()`](https://ggsegverse.github.io/ggsegMelbourne/reference/melbourne_hippocampal.md)
  and
  [`melbourne_s4_hippocampal()`](https://ggsegverse.github.io/ggsegMelbourne/reference/melbourne_hippocampal.md),
  the hippocampal parcels of each scale drawn on HippUnfold’s unfolded
  sheet. Sampled on the MNI152NLin6Asym surface, the space the published
  volumes are already in, so no registration is involved. Requires
  ggseg.formats \>= 0.0.4.9076

## ggsegMelbourne 0.1.1

- The package describes itself as part of the ggsegverse

## ggsegMelbourne 0.1.0

- The
  [`melbourne_s1()`](https://ggsegverse.github.io/ggsegMelbourne/reference/melbourne.md)
  to
  [`melbourne_s4()`](https://ggsegverse.github.io/ggsegMelbourne/reference/melbourne.md)
  and `_7t` atlases are rebuilt with the current ggseg.extra pipeline as
  S7 `ggseg_atlas` objects. The label sets are unchanged; `region` now
  follows the label/region/display contract and `display` keeps the
  source spelling. Requires ggseg.formats \>= 0.0.4.9073.
- Each scale is drawn in the fewest slabs that show every parcel, one
  axial and one or two coronal, instead of four views.

## ggsegMelbourne 0.0.0.9000

- Added the Melbourne Subcortex Atlas (Tian et al. 2020) at all four
  scales, in both the 3 Tesla
  ([`melbourne_s1()`](https://ggsegverse.github.io/ggsegMelbourne/reference/melbourne.md)
  to
  [`melbourne_s4()`](https://ggsegverse.github.io/ggsegMelbourne/reference/melbourne.md))
  and 7 Tesla
  ([`melbourne_s1_7t()`](https://ggsegverse.github.io/ggsegMelbourne/reference/melbourne.md)
  to
  [`melbourne_s4_7t()`](https://ggsegverse.github.io/ggsegMelbourne/reference/melbourne.md))
  variants. Each is drawn in two coronal and two axial views on the
  cortical ribbon, and carries 3D meshes.
- Colour follows the parcellation hierarchy: one hue per parent
  structure, with its subdivisions in shades of that hue, so a structure
  keeps its colour across scales and hemispheres.
