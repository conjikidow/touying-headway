// Expected: at a 12pt font size, the header keeps its proportions, so the progress line sits clear above the red rectangle at the top of the body.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  font-size: 12pt,
  section-title-band: true,
  section-divider: false,
)

= Results

== Performance

#rect(width: 100%, height: 16pt, fill: red, stroke: none)
