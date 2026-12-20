// Expected: the wide logo scaled down to one third of the narrower 4:3 slide width.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  logo: (main: mark(1000pt, 50pt, main-fill)),
  aspect-ratio: "4-3",
)

#include "../../deck.typ"
