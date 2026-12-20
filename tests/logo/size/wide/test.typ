// Expected: the logo scaled down to one third of the slide width, leaving more space above and below than the height limit does.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  logo: (main: mark(1000pt, 50pt, main-fill)),
)

#include "../../deck.typ"
