// Expected: the title centered in the wider center column, offset to the right of the slide center.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  footer: (columns: (40%, 1fr, 10%)),
)

#include "../../deck.typ"
