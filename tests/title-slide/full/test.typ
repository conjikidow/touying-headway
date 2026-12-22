// Expected: a title slide that scales down every field from config-info to fit on one page, with an alert in the title, the four authors on one line, and the date formatted as "January 02, 2026".

#import "../../../lib.typ": *
#import "../../palette.typ": monochrome

#show: headway-theme.with(
  monochrome,
  config-info(
    title: [Title with #alert[an Alert]],
    subtitle: [Subtitle],
    author: ("Author A", "Author B", "Author C", "Author D"),
    institution: [Institution],
    contact: [contact\@example.com],
    date: datetime(year: 2026, month: 1, day: 2),
  ),
)

#title-slide()
