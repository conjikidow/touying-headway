// Expected: the title on the left, the author in the center, and the slide numbers on the right.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  footer: (columns: (1fr, 32%, 18%), left: footer-title, center: footer-author),
)

#include "../../deck.typ"
