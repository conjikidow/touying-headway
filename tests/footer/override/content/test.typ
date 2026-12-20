// Expected: the given content on the left and on the right, with the default title in the center.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  footer: (left: [Left Content], right: [Right Content]),
)

#include "../../deck.typ"
