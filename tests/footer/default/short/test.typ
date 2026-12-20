// Expected: the short date on the left and the short title in the center.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  config-info(short-title: [Short Title], short-date: [Short Date]),
)

#include "../../deck.typ"
