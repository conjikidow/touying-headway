// Expected: the main logo on the title slide, the section divider slide, and the section title band.

#import "../../../../../lib.typ": *
#import "../../../common.typ": *

#show: headway-theme.with(
  monochrome,
  logo: (main: standard-mark(main-fill)),
)

#include "../../../deck.typ"
