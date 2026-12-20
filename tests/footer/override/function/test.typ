// Expected: the title on the left and the author in the center, both read from the presentation information.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  footer: (left: self => self.info.title, center: self => self.info.author),
)

#include "../../deck.typ"
