// Expected: each slide with its speaker-note panel on the right, where a slide title with no break opportunity shrinks to fit on one line.
// In the panel header, the line with the section name alone and the line with the section and the slide title shrink to fit too.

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

#include "../unbreakable.typ"
