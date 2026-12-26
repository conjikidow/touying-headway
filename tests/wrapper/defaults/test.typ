// Expected: the look of the wrapper theme alone: New Computer Modern text; burgundy on the section title band, the footer, the section divider slide, and the filled progress line, with a pale pink unfilled line on the first regular slide; the burgundy and gold "Sample Institute" logo image on the title slide and the white and gold one on the band and the divider slide; "Sample Institute" as the institution on the title slide; and a footer with narrow side columns, "example.org" on the left, "Title | Author" centered on the slide, and the slide number on the right.

#import "../../../examples/org-theme/org-theme.typ": *

#show: org-theme.with(
  config-info(
    title: [Title],
    author: [Author],
  ),
)

#include "../deck.typ"
