// Expected: no footer at all, not even an empty band, on the slide and the section divider.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  footer: (left: none, center: none, right: none),
)

#include "../../deck.typ"
