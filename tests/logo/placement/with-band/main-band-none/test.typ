// Expected: the main logo on the title slide only; hiding the band logo also hides the divider logo, which inherits it.

#import "../../../../../lib.typ": *
#import "../../../common.typ": *

#show: headway-theme.with(
  monochrome,
  logo: (
    main: standard-mark(main-fill),
    section-title-band: none,
  ),
)

#include "../../../deck.typ"
