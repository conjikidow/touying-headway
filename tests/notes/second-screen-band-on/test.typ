// Expected: each slide with its speaker-note panel on the right.
// The panel is in the theme colors, with its header rows and note lined up with the section title band, the slide title, and the body of the slide.
// Its header shows the title on the title slide, the section on the section divider slide, and the section and the slide title on the regular slide, with the slide title in bold.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  config-common(show-notes-on-second-screen: right),
)

#include "../deck.typ"
