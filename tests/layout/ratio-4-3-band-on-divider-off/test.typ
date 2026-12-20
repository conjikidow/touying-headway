// Expected: 4:3 slides, the section title band on the regular slides, and no section divider slides.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  aspect-ratio: "4-3",
  section-title-band: true,
  section-divider: false,
)

#include "../deck.typ"
