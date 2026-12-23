// Expected: each slide with its speaker-note panel on the right, where a section name and a slide title with no break opportunity shrink to fit on one line.
// The section name shrinks in the band and in the panel header, leaving a gap before the logo.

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

#include "../unbreakable.typ"
