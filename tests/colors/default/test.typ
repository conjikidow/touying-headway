// Expected: the default palette, with the primary color on the section title band, the footer, the section divider slide, the filled progress line, the blocks without a color of their own, and the header of the speaker-note panel; the secondary color on the unfilled progress line; the accent color on the bold alerts; the foreground color on the text, the heading and the table rules; black text and heading in the block bodies; and the blocks given a color of their own keep it, with a white title unless a title color is given.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  info,
  second-screen,
)

#include "../deck.typ"
