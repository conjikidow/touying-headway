// Expected: the speaker-note panel in the theme colors, with the title in its header on the title slide, the section on the section divider slide, and the section and the slide title on the regular slide.
// The second-screen layout is only a way to render the panel next to each slide.

#import "../../lib.typ": *
#import "common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  config-common(show-notes-on-second-screen: right),
)

#include "deck.typ"
