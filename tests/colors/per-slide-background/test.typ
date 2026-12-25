// Expected: a first slide with a black background and white footer text, then a slide with the default white background and dark footer text.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  info,
  footer: (background: none),
)

#slide(config: config-colors(background: black, foreground: white))[]

#slide[]
