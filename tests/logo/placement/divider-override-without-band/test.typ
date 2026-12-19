#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  logo: (
    main: standard-mark(main-fill),
    section-divider: standard-mark(section-divider-fill),
  ),
  section-title-band: false,
)

#include "../../deck.typ"
