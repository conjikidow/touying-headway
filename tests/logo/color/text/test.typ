#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  logo: (main: [*Research Lab*]),
  config-colors(
    foreground: purple,
    on-primary: yellow,
  ),
)

#include "../../deck.typ"
