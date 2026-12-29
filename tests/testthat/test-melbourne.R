atlases <- list(
  melbourne_s1 = list(atlas = melbourne_s1, per_hemi = 8L),
  melbourne_s2 = list(atlas = melbourne_s2, per_hemi = 16L),
  melbourne_s3 = list(atlas = melbourne_s3, per_hemi = 25L),
  melbourne_s4 = list(atlas = melbourne_s4, per_hemi = 27L),
  melbourne_s1_7t = list(atlas = melbourne_s1_7t, per_hemi = 8L),
  melbourne_s2_7t = list(atlas = melbourne_s2_7t, per_hemi = 17L),
  melbourne_s3_7t = list(atlas = melbourne_s3_7t, per_hemi = 27L),
  melbourne_s4_7t = list(atlas = melbourne_s4_7t, per_hemi = 31L)
)

for (nm in names(atlases)) {
  local({
    spec <- atlases[[nm]]
    name <- nm

    describe(paste0(name, "()"), {
      it("is a subcortical ggseg_atlas", {
        atlas <- spec$atlas()
        expect_s3_class(atlas, "ggseg_atlas")
        expect_s3_class(atlas, "subcortical_atlas")
        expect_true(ggseg.formats::is_ggseg_atlas(atlas))
      })

      it("has the published number of structures per hemisphere", {
        atlas <- spec$atlas()
        expect_length(ggseg.formats::atlas_labels(atlas), spec$per_hemi * 2L)
        expect_identical(
          as.integer(table(ggseg.formats::atlas_hemi(atlas))[c(
            "left",
            "right"
          )]),
          rep(spec$per_hemi, 2L)
        )
      })

      it("draws every parcel with at least one axial and one coronal view", {
        atlas <- spec$atlas()
        expect_true(ggseg.formats::is_atlas_polygon(atlas))
        planes <- sub("_\\d+$", "", ggseg.formats::atlas_views(atlas))
        expect_setequal(planes, c("axial", "coronal"))
        expect_length(ggseg.formats::atlas_undrawn(atlas), 0)
      })

      it("has a named palette covering every label", {
        pal <- ggseg.formats::atlas_palette(spec$atlas())
        expect_type(pal, "character")
        expect_setequal(names(pal), ggseg.formats::atlas_labels(spec$atlas()))
      })

      it("has 3D meshes for every label", {
        meshes <- ggseg.formats::atlas_meshes(spec$atlas())
        expect_setequal(meshes$label, ggseg.formats::atlas_labels(spec$atlas()))
      })

      it("gives both hemispheres of a structure the same colour", {
        atlas <- spec$atlas()
        pal <- ggseg.formats::atlas_palette(atlas)
        structure <- sub("_(Left|Right)$", "", names(pal))
        per_structure <- tapply(unname(pal), structure, function(x) {
          length(unique(x))
        })
        expect_true(all(per_structure == 1))
      })
    })
  })
}

describe("melbourne_s1()", {
  it("names the thalamic divisions", {
    expect_setequal(
      grep(
        "^thalamus",
        ggseg.formats::atlas_regions(melbourne_s1()),
        value = TRUE
      ),
      rep(c("thalamus anterior", "thalamus posterior"), 2)
    )
  })

  it("renders with ggseg", {
    skip_if_not_installed("ggseg")
    expect_doppelganger(
      "melbourne_s1-2d",
      ggseg::brain_test_plot(melbourne_s1())
    )
  })
})

describe("melbourne_s4()", {
  it("renders with ggseg", {
    skip_if_not_installed("ggseg")
    expect_doppelganger(
      "melbourne_s4-2d",
      ggseg::brain_test_plot(melbourne_s4())
    )
  })
})

describe("the scales nest", {
  it("splits every scale I structure into finer parcels", {
    parents <- unique(sub(
      "_(Left|Right)$",
      "",
      ggseg.formats::atlas_labels(melbourne_s1())
    ))
    children <- unique(sub(
      "_(Left|Right)$",
      "",
      ggseg.formats::atlas_labels(melbourne_s4())
    ))
    expect_gt(length(children), length(parents))
  })
})

describe("the hippocampal flatmaps", {
  flatmaps <- list(
    s2 = melbourne_s2_hippocampal,
    s3 = melbourne_s3_hippocampal,
    s4 = melbourne_s4_hippocampal
  )

  it("are hippocampal ggseg atlases", {
    for (atlas in flatmaps) {
      expect_s3_class(atlas(), "ggseg_atlas")
      expect_true(ggseg.formats::is_hippocampal_atlas(atlas()))
    }
  })

  it("carry every hippocampal parcel of their scale, on both sheets", {
    for (scale in names(flatmaps)) {
      volume <- get(paste0("melbourne_", scale))()
      expected <- grep(
        "^hippocampus",
        unique(ggseg.formats::atlas_regions(volume)),
        value = TRUE
      )
      sheet <- ggseg.formats::atlas_core(flatmaps[[scale]]())
      expect_setequal(unique(sheet$region), expected)
      expect_setequal(sheet$hemi, c("left", "right"))
    }
  })

  it("keep the colour the parcel has in the volume", {
    for (scale in names(flatmaps)) {
      sheet <- flatmaps[[scale]]()
      volume <- get(paste0("melbourne_", scale))()
      by_region <- function(atlas) {
        core <- ggseg.formats::atlas_core(atlas)
        palette <- ggseg.formats::atlas_palette(atlas)
        stats::setNames(
          unname(palette[core$label]),
          paste(core$region, core$hemi)
        )
      }
      on_sheet <- by_region(sheet)
      in_volume <- by_region(volume)
      expect_false(anyNA(on_sheet))
      expect_identical(on_sheet, in_volume[names(on_sheet)])
    }
  })

  it("renders with ggseg", {
    skip_if_not_installed("ggseg")
    expect_doppelganger(
      "melbourne_s3_hippocampal-2d",
      ggseg::brain_test_plot(melbourne_s3_hippocampal())
    )
    expect_doppelganger(
      "melbourne_s4_hippocampal-2d",
      ggseg::brain_test_plot(melbourne_s4_hippocampal())
    )
  })
})
