#import "../../lib.typ": config-common, config-info

#let info = config-info(
  title: [Title],
  author: [Author],
  date: datetime(year: 2026, month: 12, day: 15),
)

// The speaker-note panel is shown next to each slide, so that its colors are checked together with the slide.
#let second-screen = config-common(show-notes-on-second-screen: right)
