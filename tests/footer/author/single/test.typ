// Expected: the only author of a one-element array in the center, without "et al.".

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  config-info(author: ("Author A",)),
  footer: (center: footer-author),
)

#include "../../deck.typ"
