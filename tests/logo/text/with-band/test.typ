// Expected: the text logo in the foreground color on the title slide, and in the on-primary color on the section divider slide and the section title band.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  logo: (main: [*Logo*]),
  config-colors(
    foreground: purple,
    on-primary: yellow,
  ),
)

#include "../../deck.typ"
