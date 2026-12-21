#import "../../lib.typ": alert, content-block, speaker-note, title-slide

#title-slide()

#speaker-note[Title slide note.]

= Section

== Slide A

Body text with #alert[an alert].

#content-block(title: [Block Title])[Block body text.]

#content-block[Untitled block body text.]

#speaker-note[Note text with #alert[an alert].]

== Slide B

#table(
  columns: 2,
  [Header], [Header],
  [Cell], [Cell],
)

#speaker-note[Slide note.]
