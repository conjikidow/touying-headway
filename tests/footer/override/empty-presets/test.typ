// Expected: no footer on the slide and the section divider, as the date and title presets return none without a date and a title, and the right column is none.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  config-info(title: none, date: none),
  footer: (right: none),
)

#include "../../deck.typ"
