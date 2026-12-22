#import "../../lib.typ": alert, content-block, speaker-note, title-slide

#title-slide()

#speaker-note[Title slide note.]

= Section

== Slide A

=== Subheading

Body text with #alert[an alert].

#table(
  columns: 2,
  [Header], [Header],
  [Cell], [Cell],
)

#speaker-note[Note text with #alert[an alert].]

== Slide B

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  [
    #content-block(title: [Block Title])[
      === Block Heading

      Block body text.
    ]

    #content-block[Untitled block with #alert[an alert].]
  ],
  [
    #content-block(title: [Green Block], color: rgb("#2a7f62"))[Block body text.]

    #content-block(title: [Pale Block], color: rgb("#cbe3d4"), title-color: rgb("#234535"))[Block body text.]

    #content-block(color: rgb("#2a7f62"))[Untitled block body text.]
  ],
)

#speaker-note[Slide note.]
