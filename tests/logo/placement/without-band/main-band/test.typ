// Expected: the main logo on the title slide and the regular slide header, and the band logo on the section divider slide, which inherits it.

#import "../../../../../lib.typ": *
#import "../../../common.typ": *

#show: headway-theme.with(
  monochrome,
  logo: (
    main: standard-mark(main-fill),
    section-title-band: standard-mark(section-title-band-fill),
  ),
  section-title-band: false,
)

#include "../../../deck.typ"
