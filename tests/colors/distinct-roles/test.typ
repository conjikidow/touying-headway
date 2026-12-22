// Expected: a palette with a distinct color for every role, with the red primary color on the section title band, the footer, the section divider slide, the filled progress line, the blocks without a color of their own, and the header of the speaker-note panel; the pale cyan on-primary color on the text over them; the green secondary color on the unfilled progress line; the blue accent color on the bold alerts; the purple foreground color on the text, the heading and the table rules; the pale yellow background color behind the slides and the notes; and the brown text and heading in the block bodies.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  info,
  second-screen,
  config-colors(
    primary: rgb("#c0392b"),
    secondary: rgb("#2e8b57"),
    accent: rgb("#1f6feb"),
    background: rgb("#fff8dc"),
    foreground: rgb("#5b2a86"),
    on-primary: rgb("#e0f7ff"),
    block-body-foreground: rgb("#7a4a12"),
  ),
)

#include "../deck.typ"
