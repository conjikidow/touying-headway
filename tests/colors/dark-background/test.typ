// Expected: a palette with a dark background and light text, and a light primary color with dark text on it, where every text stays readable on the color behind it, including the text of the speaker-note panel.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  info,
  second-screen,
  config-colors(
    primary: rgb("#facc15"),
    secondary: rgb("#713f12"),
    accent: rgb("#38bdf8"),
    background: rgb("#111111"),
    foreground: rgb("#f5f5f5"),
    on-primary: rgb("#111111"),
  ),
)

#include "../deck.typ"
