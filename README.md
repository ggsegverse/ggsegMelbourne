

<!-- README.md is generated from README.qmd. Please edit that file -->

# ggsegMelbourne <img src="man/figures/logo.png" align="right" height="138.5" />

<!-- badges: start -->

[![R-CMD-check](https://github.com/ggsegverse/ggsegMelbourne/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/ggsegverse/ggsegMelbourne/actions/workflows/R-CMD-check.yaml)
[![Lifecycle:
experimental](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
<!-- badges: end -->

The Melbourne Subcortex Atlas for the ggsegverse.

Tian and colleagues parcellated the human subcortex from resting-state
functional connectivity gradients, at four nested scales. Scale I splits
the subcortex into 8 structures per hemisphere; each finer scale
subdivides the scale above, down to 27 structures per hemisphere at
scale IV.

Each scale ships in a 3 Tesla and a 7 Tesla variant; the 7T
parcellations are derived from higher resolution data and are slightly
finer at the same scale.

| Scale | 3T               | Structures/hemi | 7T                  | Structures/hemi |
|-------|------------------|-----------------|---------------------|-----------------|
| I     | `melbourne_s1()` | 8               | `melbourne_s1_7t()` | 8               |
| II    | `melbourne_s2()` | 16              | `melbourne_s2_7t()` | 17              |
| III   | `melbourne_s3()` | 25              | `melbourne_s3_7t()` | 27              |
| IV    | `melbourne_s4()` | 27              | `melbourne_s4_7t()` | 31              |

Colour follows the hierarchy: one hue per parent structure, with its
subdivisions in shades of that hue, so a structure keeps its colour
across scales and hemispheres.

## Atlas Citation

> Tian Y, Margulies DS, Breakspear M, Zalesky A (2020). “Topographic
> organization of the human subcortex unveiled with functional
> connectivity gradients.” *Nature Neuroscience*, 23, 1421-1432. DOI:
> [10.1038/s41593-020-00711-6](https://doi.org/10.1038/s41593-020-00711-6)

If you use this atlas in your work, please cite both the original atlas
publication and the ggseg package:

> Mowinckel AM, Vidal-Pineiro D (2020). “Visualization of Brain
> Statistics With R Packages ggseg and ggseg3d.” *Advances in Methods
> and Practices in Psychological Science*, 3(4), 466-483. DOI:
> [10.1177/2515245920928009](https://doi.org/10.1177/2515245920928009)

## Installation

We recommend installing the ggseg-atlases through the ggsegverse
[r-universe](https://ggsegverse.r-universe.dev/#builds):

``` r
options(repos = c(
  ggsegverse = "https://ggsegverse.r-universe.dev",
  CRAN = "https://cloud.r-project.org"
))

install.packages("ggsegMelbourne")
```

You can install this package from [GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("ggsegverse/ggsegMelbourne")
```

## Usage

``` r
library(ggseg)
library(ggseg.formats)
library(ggsegMelbourne)

plot(melbourne_s1())
```

<img src="man/figures/README-plot-2d-1.png" style="width:100.0%" />

The finest scale, with the same structures subdivided:

``` r
plot(melbourne_s4())
```

<img src="man/figures/README-plot-s4-1.png" style="width:100.0%" />

## Code of Conduct

Please note that the ggsegMelbourne project is released with a
[Contributor Code of
Conduct](https://contributor-covenant.org/version/2/1/CODE_OF_CONDUCT.html).
By contributing to this project, you agree to abide by its terms.
