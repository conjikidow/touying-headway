// Expected: two slides, the first with a light gray footer band and dark text set for that slide only, and the second with the default footer band.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  section-divider: false,
)

= Section

#slide(config: config-store(footer: (background: luma(220), foreground: luma(40))))[First slide.]

#slide[Second slide.]
