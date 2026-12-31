stopifnot(packageVersion("ggseg.extra") >= "1.9.9.9202")
pkgload::load_all()
ggseg.extra::atlas_hex_logo(
  melbourne_s1(),
  name = "ggsegMelbourne",
  view = "coronal_1"
)
