// Expected: the default palette, with the primary color on the section title band, the footer, the section divider slide, the filled progress line, the blocks without a color of their own, and the header of the speaker-note panel; a pale mix of the primary color and the background on the unfilled progress line; the accent color on the bold alerts; the foreground color on the text and the headings, inside the blocks too, and the table rules; and the blocks given a color of their own keep it, with a white title unless a title color is given.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  info,
  second-screen,
)

#include "../deck.typ"
