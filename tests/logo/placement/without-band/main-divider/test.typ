// Expected: the main logo on the title slide and the regular slide header, and the divider logo on the section divider slide.

#import "../../../../../lib.typ": *
#import "../../../common.typ": *

#show: headway-theme.with(
  monochrome,
  logo: (
    main: standard-mark(main-fill),
    section-divider: standard-mark(section-divider-fill),
  ),
  section-title-band: false,
)

#include "../../../deck.typ"
