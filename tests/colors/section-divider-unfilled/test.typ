// Expected: the default palette, except on the section divider slide, which has an unfilled background and dark text on the section title and the footer.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  info,
  second-screen,
  section-divider-background: none,
)

#include "../deck.typ"
