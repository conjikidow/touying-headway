// Expected: the short author in the center instead of the authors.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  config-info(author: ("Author A", "Author B", "Author C"), short-author: [Short Author]),
  footer: (center: footer-author),
)

#include "../../deck.typ"
