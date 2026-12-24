// Expected: only the speaker-note panel of each slide in a dark palette, with a preview of the slide in its top right corner on the fill of that slide and framed in the light text color.
// The text of every preview stays readable, and the preview of the section divider slide shows its own fill.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  info,
  config-common(show-only-notes: true),
  config-colors(
    primary: rgb("#facc15"),
    secondary: rgb("#713f12"),
    accent: rgb("#38bdf8"),
    background: rgb("#111111"),
    foreground: rgb("#f5f5f5"),
    on-primary: rgb("#111111"),
  ),
)

#include "../deck.typ"
