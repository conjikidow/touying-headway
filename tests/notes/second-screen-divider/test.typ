// Expected: a section divider slide with its speaker-note panel on the right.
// In the note, the heading and the text are dark on the white panel.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  info,
  config-common(show-notes-on-second-screen: right),
)

= Section

#speaker-note[
  === Note Heading

  Note text.
]

== Slide

Body text.
