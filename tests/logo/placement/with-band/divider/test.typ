// Expected: the divider logo on the section divider slide only.

#import "../../../../../lib.typ": *
#import "../../../common.typ": *

#show: headway-theme.with(
  monochrome,
  logo: (section-divider: standard-mark(section-divider-fill)),
)

#include "../../../deck.typ"
