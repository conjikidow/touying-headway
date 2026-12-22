// Expected: a title slide with a long title and thirty authors, scaled down to fill one page in both width and height, with the title on one line.

#import "../../../lib.typ": *
#import "../../palette.typ": monochrome

#show: headway-theme.with(
  monochrome,
  config-info(
    title: [A Considerably Long Title for a Talk with Many Authors],
    subtitle: [Subtitle],
    author: range(1, 31).map(i => "Author " + str(i)),
    institution: [Institution],
    contact: [contact\@example.com],
    date: datetime(year: 2026, month: 1, day: 2),
  ),
)

#title-slide()
