#import "../../lib.typ": alert, content-block, title-slide

#title-slide()

= Section

== Slide A

Body text with #alert[an alert].

#content-block(title: [Block Title])[Block body text.]

#content-block[Untitled block body text.]

== Slide B

#table(
  columns: 2,
  [Header], [Header],
  [Cell], [Cell],
)
