// Expected: the default palette, except on the section divider slide, which has a dark navy gradient background that lightens toward the top right and yellow text on the section title and the footer.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  info,
  second-screen,
  section-divider-background: gradient.linear(rgb("#0b1622"), rgb("#1f3b5c"), rgb("#4a95b8"), angle: -60deg),
  section-divider-foreground: rgb("#ffe066"),
)

#include "../deck.typ"
