// Expected: a section divider slide and a regular slide, each with its speaker-note panel on the right, where the palette leaves the slides unfilled.
// Both panels are white with their notes in black, and the panel of the section divider slide does not show the dark fill of the divider through it.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  config-colors(background: none),
  config-common(show-notes-on-second-screen: right),
)

= Section

#speaker-note[Section note.]

== Slide

Body text.

#speaker-note[Slide note.]
