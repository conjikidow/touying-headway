// Expected: the main logo on the title slide, the section divider slide, and the regular slide header.

#import "../../../../../lib.typ": *
#import "../../../common.typ": *

#show: headway-theme.with(
  monochrome,
  logo: (main: standard-mark(main-fill)),
  section-title-band: false,
)

#include "../../../deck.typ"
