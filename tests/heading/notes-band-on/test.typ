// Expected: each slide with its speaker-note panel on the right, whose header shrinks long headings as the slide does.
// The panel header shows the short version of a heading where the slide shows it.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  logo: (main: [*Logo*]),
  section-title-band: true,
  section-divider: false,
  config-common(show-notes-on-second-screen: right),
)

#include "../deck.typ"
