// Expected: no footer band on the slide, with the footer text in the slide text color, and the section divider unchanged.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  footer: (background: none),
)

#include "../../deck.typ"
