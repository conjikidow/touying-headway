// Expected: only the speaker-note panel of each slide, with a preview of the slide in its top right corner.
// The preview of the section divider slide is white with the section name in black, as the divider has no fill, and the body text in the preview of the regular slide is blue, as set after the theme.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  section-divider-background: none,
  section-divider-foreground: black,
  config-common(show-only-notes: true),
)

#set text(fill: blue)

#include "../deck.typ"
