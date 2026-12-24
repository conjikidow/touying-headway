// Expected: the footer band of the slide in light gray with dark text, and the section divider unchanged.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  footer: (background: luma(220), foreground: luma(40)),
)

#include "../../deck.typ"
