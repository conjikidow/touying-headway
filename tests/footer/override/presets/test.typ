// Expected: the title on the left in a wider column, an empty center, and the slide numbers on the right.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  footer: (columns: (1fr, 1fr, 18%), left: footer-title, center: none),
)

#include "../../deck.typ"
