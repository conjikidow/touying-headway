// Expected: the wide logo scaled down to one third of the slide width, with the speaker-note panel on the right of a second screen.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  logo: (main: mark(1000pt, 50pt, main-fill)),
  config-common(show-notes-on-second-screen: right),
)

#include "../../deck.typ"
