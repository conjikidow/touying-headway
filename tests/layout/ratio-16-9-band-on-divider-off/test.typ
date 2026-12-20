// Expected: 16:9 slides, the section title band on the regular slides, and no section divider slides.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  aspect-ratio: "16-9",
  section-title-band: true,
  section-divider: false,
)

#include "../deck.typ"
