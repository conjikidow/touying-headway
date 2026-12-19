// Expected: the main logo on the title slide, the divider logo on the section divider slide, and the band logo on the section title band.

#import "../../../../../lib.typ": *
#import "../../../common.typ": *

#show: headway-theme.with(
  monochrome,
  logo: (
    main: standard-mark(main-fill),
    section-title-band: standard-mark(section-title-band-fill),
    section-divider: standard-mark(section-divider-fill),
  ),
)

#include "../../../deck.typ"
