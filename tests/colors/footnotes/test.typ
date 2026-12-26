// Expected: a section divider slide with an introductory text and a regular slide, each with a footnote.
// On the dark fill of the section divider slide, the footnote marker, the separator line, and the entry text are white, and on the regular slide they are dark.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(info)

= Section

Introductory text.#footnote[Divider footnote.]

== Slide

Body text.#footnote[Slide footnote.]
