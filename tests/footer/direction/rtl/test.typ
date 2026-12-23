// Expected: with a right-to-left language, the date stays on the left and the slide counter on the right.
// The text is in English: the test checks where the columns go, which does not depend on the script.
// Within the center cell the text keeps its right-to-left direction, so the short title "Title!" reads "!Title".
// The slide counter keeps its left-to-right order, such as "1 / 2".

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  config-info(short-title: [Title!]),
  language: "ar",
)

#include "../../deck.typ"
