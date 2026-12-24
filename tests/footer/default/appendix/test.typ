// Expected: the slide counter leaves the appendix slide out of the total, showing "1 / 2" and "2 / 2" on the regular slides and "3 / 2" on the appendix slide.

#import "../../../../lib.typ": *
#import "../../common.typ": *

#show: headway-theme.with(monochrome, info, section-divider: false)

#title-slide()

= Section

== Slide A

Body text.

== Slide B

Body text.

#show: appendix

= Appendix

== Backup

Body text.
