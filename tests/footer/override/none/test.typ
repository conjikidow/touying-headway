// Expected: no center content, with the default date and slide counter.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  footer: (center: none),
)

#include "../../deck.typ"
