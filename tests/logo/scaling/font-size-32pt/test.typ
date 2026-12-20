// Expected: the logo larger than at the default font size, as the height limit follows the font size.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  logo: (main: standard-mark(main-fill)),
  font-size: 32pt,
)

#include "../../deck.typ"
