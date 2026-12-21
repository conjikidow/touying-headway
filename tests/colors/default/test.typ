// Expected: the default palette, with the primary color on the section title band, the footer, the section divider slide, the filled progress line, the table rules, and the block; the secondary color on the unfilled progress line; the accent color on the bold alert; the foreground color on the text; and black block body text.

#import "../../../lib.typ": *

#show: headway-theme.with(
  config-info(
    title: [Title],
    author: [Author],
    date: datetime(year: 2026, month: 12, day: 15),
  ),
)

#include "../deck.typ"
