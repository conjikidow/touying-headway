// Expected: one title slide in two subslides, each with its speaker-note panel on the right.
// The title on the slide shows "First" on the first subslide and "First Second" on the second, and the panel header shows the same as the slide on each.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  section-divider: false,
  config-common(show-notes-on-second-screen: right),
)

#title-slide(title: [First #pause Second])

#speaker-note[Note.]
