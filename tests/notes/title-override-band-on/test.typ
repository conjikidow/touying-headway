// Expected: two title slides with the section title band, each with its speaker-note panel on the right.
// The panel header of the first shows "Section" in the section title band and "Slide Name" in one line, the title passed to the title slide with its line break replaced by a space and "Name" as an alert, and not "Title" from config-info.
// The panel header of the second shows "Section" but no title, as the title passed to it is none.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  section-title-band: true,
  section-divider: false,
  config-common(show-notes-on-second-screen: right),
)

= Section

#title-slide(title: [Slide \ #alert[Name]])

#speaker-note[First note.]

#title-slide(title: none)

#speaker-note[Second note.]
