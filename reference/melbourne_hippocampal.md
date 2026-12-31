# Melbourne Subcortex Hippocampal Flatmap Atlases

The hippocampal parcels of the Melbourne Subcortex Atlas, drawn on
HippUnfold's unfolded hippocampal sheet instead of in slices through the
volume. The parcels are sampled on the MNI152NLin6Asym surface, the
space the published volumes are already in, so no registration stands
between the source and the sheet.

## Usage

``` r
melbourne_s2_hippocampal()

melbourne_s3_hippocampal()

melbourne_s4_hippocampal()
```

## Value

A
[ggseg.formats::ggseg_atlas](https://ggsegverse.github.io/ggseg.formats/reference/ggseg_atlas.html)
object (hippocampal).

## Details

Melbourne divides the hippocampus along its long axis, so on the
unfolded sheet the parcels read as bands running from head to tail. Each
keeps the colour it has in the subcortical atlas of the same scale.
Sheet the source does not label is drawn as backdrop rather than filled
in.

Scale I leaves the hippocampus undivided, and the 7 Tesla volumes are
published on a 1.6 mm grid that leaves roughly a fifth of the sheet
unsampled, so neither is given a sheet.

## Functions

- `melbourne_s2_hippocampal()`: Scale II, an anterior and a posterior
  division per hemisphere.

- `melbourne_s3_hippocampal()`: Scale III, four parcels per hemisphere:
  a medial and a lateral head, body and tail.

- `melbourne_s4_hippocampal()`: Scale IV, five parcels per hemisphere;
  the medial head splits in two.

## References

Tian Y, Margulies DS, Breakspear M, Zalesky A (2020). Topographic
organization of the human subcortex unveiled with functional
connectivity gradients. Nature Neuroscience 23:1421-1432.
([doi:10.1038/s41593-020-00711-6](https://doi.org/10.1038/s41593-020-00711-6)
)

DeKraker J, et al. (2022). Automated hippocampal unfolding for
morphometry and subfield segmentation with HippUnfold. *eLife*,
11:e77945.
[doi:10.7554/eLife.77945](https://doi.org/10.7554/eLife.77945)

## See also

Other ggseg_atlases:
[`melbourne`](https://ggsegverse.github.io/ggsegMelbourne/reference/melbourne.md)

## Examples

``` r
melbourne_s3_hippocampal()
#> 
#> ── melbourne_s3_hippocampal ggseg atlas ────────────────────────────────────────
#> Type: hippocampal
#> Regions: 4
#> Hemispheres: left, right
#> Views: flatmap
#> Palette: ✔
#> Rendering: ✔ ggseg
#> ✔ ggseg3d (vertices)
#> ────────────────────────────────────────────────────────────────────────────────
#>    hemi               region                      label              display
#> 1  left hippocampus head med  left_Hippocampus_Head_Med Hippocampus_Head_Med
#> 2  left hippocampus head lat  left_Hippocampus_Head_Lat Hippocampus_Head_Lat
#> 3  left     hippocampus body      left_Hippocampus_Body     Hippocampus_Body
#> 4  left     hippocampus tail      left_Hippocampus_Tail     Hippocampus_Tail
#> 5 right hippocampus head med right_Hippocampus_Head_Med Hippocampus_Head_Med
#> 6 right hippocampus head lat right_Hippocampus_Head_Lat Hippocampus_Head_Lat
#> 7 right     hippocampus body     right_Hippocampus_Body     Hippocampus_Body
#> 8 right     hippocampus tail     right_Hippocampus_Tail     Hippocampus_Tail
plot(melbourne_s3_hippocampal())
```
