// Expected: 4:3 slides, the slide title in the header without the section title band, and no section divider slides.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  aspect-ratio: "4-3",
  section-title-band: false,
  section-divider: false,
)

#include "../deck.typ"
