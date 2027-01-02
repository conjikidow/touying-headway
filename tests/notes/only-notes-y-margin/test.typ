// Expected: only the speaker-note panel of each slide, with a preview of the slide in its top right corner, where the page margin sets only the top and bottom.
// The note starts as far below the top edge as with the default margin.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  config-page(margin: (y: 7em)),
  config-common(show-only-notes: true),
)

#include "../deck.typ"
