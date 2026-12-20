// Expected: the logo at its natural size, smaller than the height limit, without scaling up.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  logo: (main: mark(40pt, 10pt, main-fill)),
)

#include "../../deck.typ"
