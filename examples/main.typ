#import "../lib.typ": *

#show: headway-theme.with(
  section-title-header: true,
  section-title-page: true,
  config-info(
    title: [Introducing Touying Headway],
    short-title: [Headway],
    author: [Sample Author],
    institution: [Sample Institution],
    date: datetime(year: 2026, month: 12, day: 15),
    short-date: [Dec. 15, 2026],
  ),
)

#title-slide()

= Slide Layout

== Header, Body, and Footer

The header at the top contains the slide title and an optional logo.
A progress line separates the header from the slide body.
The footer sits at the bottom.

== Choose a Section Layout

#table(
  columns: (auto, 1fr),
  table.header([Setting], [Effect]),
  [`section-title-header`], [Show the section name in the header.],
  [`section-title-page`], [Insert a divider at the start of each section.],
)

Both settings can be switched independently.

= Styling and Content

== Make the Theme Your Own

- Set the palette with `config-colors`.
- Supply logos for light and dark backgrounds.
- Set the section divider fill with `section-background`.

== Emphasize a Takeaway

#content-block(title: [Key Result])[
  Use a titled block to give an important result its own space on the slide.
]

Use an alert for #alert[short inline emphasis].

== Reveal Content in Steps

Introduce the question.

#pause

Reveal the answer on the next step.
