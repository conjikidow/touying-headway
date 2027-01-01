// Expected: three section divider slides, each showing the long section name and never its short version.
// The first has a name that fits on one line with the short version "Results", and the second and the third differ only in the slide number, showing a longer name on two lines, without and with the short version "Evaluation".

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
)

= Experimental Results #short-heading[Results]

= Evaluation of the Proposed Method on Three Large Public Benchmarks

= Evaluation of the Proposed Method on Three Large Public Benchmarks #short-heading[Evaluation]
