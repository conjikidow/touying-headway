// Expected: a section name or slide title too long for one line shrinks to fit, leaving a gap before the logo.
// On the slide with the shrunk title, the progress line stays where it is on a slide whose title fits.
// A heading with a short version shows it instead, unless the long one fits.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  logo: (main: [*Logo*]),
  section-title-band: true,
  section-divider: false,
)

#include "../deck.typ"
