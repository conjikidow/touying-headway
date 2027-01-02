// Expected: each slide with its speaker-note panel on the right, with the page margin given as a single length.
// On the regular slide, the body is indented as far from the left edge as it starts below the top, and the header rows of the panel line up with the section title band and the slide title.
// The note starts as far below the top edge as with the default margin.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  config-page(margin: 7em),
  config-common(show-notes-on-second-screen: right),
)

#include "../deck.typ"
