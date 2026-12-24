// Expected: a title slide that shows the title and date passed to it instead of those from config-info, with the date formatted as "January 2, 2026", and the subtitle and author passed to it.
// A following slide without a heading shows no title, neither the title passed to the title slide nor "Config Title".

#import "../../../lib.typ": *
#import "../../palette.typ": monochrome

#show: headway-theme.with(
  monochrome,
  config-info(title: [Config Title], date: [Config Date]),
)

#title-slide(
  title: [Slide Title],
  subtitle: [Slide Subtitle],
  author: [Slide Author],
  date: datetime(year: 2026, month: 1, day: 2),
)

#slide[Body text.]
