// Expected: the default palette, with the primary color on the section title band, the footer, the section divider slide, the filled progress line, the block, and the header of the speaker-note panel; the secondary color on the unfilled progress line; the accent color on the bold alerts; the foreground color on the text and the table rules; and black block body text.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  info,
  second-screen,
)

#include "../deck.typ"
