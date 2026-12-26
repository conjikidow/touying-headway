// Expected: three slides with the section title band, the first with a slide title, the second without a slide heading, and the third started with an empty slide heading, where the progress line sits at the same height on all three.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  section-divider: false,
)

= Section

== Slide

Body text.

= Another Section

Body text without a slide title.

==

Body text after an empty slide heading.
