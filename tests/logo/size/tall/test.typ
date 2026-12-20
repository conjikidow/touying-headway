// Expected: the logo scaled down to the height limit, as a narrow logo.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  logo: (main: mark(100pt, 300pt, main-fill)),
)

#include "../../deck.typ"
