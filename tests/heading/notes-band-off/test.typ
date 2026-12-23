// Expected: each slide with its speaker-note panel on the right, whose header shrinks long headings as the slide does.
// The section and the slide title in the panel header share one line, which switches to the short section, then also to the short title, before it shrinks.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  logo: (main: [*Logo*]),
  section-title-band: false,
  section-divider: false,
  config-common(show-notes-on-second-screen: right),
)

#include "../deck.typ"
