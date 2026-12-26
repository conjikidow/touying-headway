// Expected: the settings a presentation changes over the wrapper theme, with the rest kept: Libertinus Serif text at 20pt, with the header and footer scaled down; no section title band, so the regular slides show the burgundy and gold "Sample Institute" logo beside the slide title, as the title slide does, while the section divider slide keeps the white and gold one; the burgundy colors of the wrapper; no author on the title slide; and the footer keeps the narrow side columns and "example.org" on the left, with the date in place of the slide number on the right and only the title in the center, without the separator.

#import "../../../examples/org-theme/org-theme.typ": *

#show: org-theme.with(
  font: "Libertinus Serif",
  font-size: 20pt,
  section-title-band: false,
  footer: (right: footer-date),
  config-info(
    title: [Title],
    date: datetime(year: 2026, month: 1, day: 1),
  ),
)

#include "../deck.typ"
