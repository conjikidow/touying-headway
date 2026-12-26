// Expected: two slides with numbered headings, each with its speaker-note panel on the right, the first titled "1.1 Slide" and the second started with an empty slide heading.
// The second slide still shows its number "1.2" in the title row of the slide and of the panel header.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  section-divider: false,
  config-common(show-notes-on-second-screen: right),
)

#set heading(numbering: "1.1")

= Section

== Slide

Body text.

#speaker-note[Note.]

==

Body text after an empty slide heading.

#speaker-note[Note.]
