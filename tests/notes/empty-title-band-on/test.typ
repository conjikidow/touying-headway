// Expected: two slides, each with its speaker-note panel on the right, the first with a slide title and the second started with an empty slide heading.
// In both panels, the header keeps the row of the slide title, so its dark strip ends at the same height.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  section-divider: false,
  config-common(show-notes-on-second-screen: right),
)

= Section

== Slide

Body text.

#speaker-note[Note.]

==

Body text after an empty slide heading.

#speaker-note[Note.]
