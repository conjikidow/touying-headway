// Expected: a long title in the center and a long left value with a forced line break, each on one line, shrunk to fit its column inside the footer band.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  config-info(
    title: [Practical Considerations for the Design and Evaluation of High Performance Parallel Numerical Solvers for Large Systems of Linear Equations],
  ),
  footer: (left: [Department of Applied \ Numerical Mathematics]),
)

#include "../../deck.typ"
