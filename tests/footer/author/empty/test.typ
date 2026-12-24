// Expected: an empty center, as the author is an empty array.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  config-info(author: ()),
  footer: (center: footer-author),
)

#include "../../deck.typ"
