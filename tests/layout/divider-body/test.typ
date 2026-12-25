// Expected: on the section divider slide, the section name on its own line and the introductory text below it as a separate paragraph in regular body text.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  section-divider: true,
)

= Overview

A short introduction.

== Topic

Body text.
