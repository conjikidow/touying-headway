// Expected: the text logo in the foreground color on the title slide and the regular slide header, and in the on-primary color on the section divider slide.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  logo: (main: [*Logo*]),
  config-colors(
    foreground: purple,
    on-primary: yellow,
  ),
  section-title-band: false,
)

#include "../../deck.typ"
