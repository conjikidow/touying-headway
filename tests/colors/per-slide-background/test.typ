// Expected: a first slide with a black background and white footer text, then a slide with the default white background and dark footer text.
// On the first slide, the body text, the heading, the rules of the table, and the footnote marker, separator line, and entry text are white, and on the second they are dark.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  info,
  footer: (background: none),
)

#let body = [
  === Heading

  Body text.#footnote[Footnote text.]

  #table(
    columns: 2,
    table.vline(x: 1),
    [A], [B],
    [1], [2],
    table.hline(),
    [3], [4],
  )
]

#slide(config: config-colors(background: black, foreground: white), body)

#slide(body)
