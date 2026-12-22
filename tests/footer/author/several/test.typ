// Expected: the first of several authors followed by "et al." in the center.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  config-info(author: ("Author A", "Author B", "Author C")),
  footer: (center: footer-author),
)

#include "../../deck.typ"
