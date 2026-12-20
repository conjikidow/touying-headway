// Expected: 16:9 slides, the section title band on the regular slides, and a section divider slide at the start of each section.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  aspect-ratio: "16-9",
  section-title-band: true,
  section-divider: true,
)

#include "../deck.typ"
