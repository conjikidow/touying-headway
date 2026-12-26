// Expected: a title slide and a regular slide in white on black, set for both by one block, then a regular slide in the default colors.
// On the title slide, the institution, the contact, and the date are white, and on the first regular slide, the body text and the footnote marker, separator line, and entry text are white too.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  info,
  config-info(institution: [Institution], contact: [Contact]),
)

#touying-set-config(config-colors(background: black, foreground: white))[
  #title-slide()

  #slide[Body text.#footnote[Footnote text.]]
]

#slide[Body text.#footnote[Footnote text.]]
