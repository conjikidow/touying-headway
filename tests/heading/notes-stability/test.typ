// Expected: the title slide, a section divider slide, and two slides, each with its speaker-note panel on the right.
// On the other slides, each panel header shows the current headings on one line, with the short section, and the short title where the long one does not fit, without a warning that the document did not converge.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  section-title-band: false,
  config-common(show-notes-on-second-screen: right),
)

#set heading(numbering: "1.1")

#title-slide()

= Long Section Name With A Short Version That The Band Shows Instead When This Long One Does Not Fit In It #short-heading[Short Section]

== Slide Title That Fits Despite A Short Version #short-heading[Short Title]

Body text.

== Brief

Body text.
