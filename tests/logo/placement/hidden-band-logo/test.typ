#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  logo: (
    main: standard-mark(main-fill),
    section-title-band: none,
  ),
)

#include "../../deck.typ"
