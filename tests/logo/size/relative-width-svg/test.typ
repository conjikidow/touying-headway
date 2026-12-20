// Expected: the logo with a relative width visible and within one third of the slide width.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  logo: (main: image("../../wide.svg", width: 75%)),
)

#include "../../deck.typ"
