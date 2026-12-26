#import "../../lib.typ": *

#let org-theme(logo: (:), footer: (:), ..args, body) = headway-theme(
  font: "New Computer Modern",
  logo: (
    main: image("org-logo.svg"),
    section-title-band: image("org-logo-white.svg"),
  )
    + logo,
  footer: (
    columns: (15%, 1fr, 15%),
    left: [example.org],
    center: self => (footer-title(self), footer-author(self)).filter(it => it != none).join[ #h(.5em) | #h(.5em) ],
    right: footer-slide-number,
  )
    + footer,
  config-colors(
    primary: rgb("#7b2335"),
    secondary: rgb("#d8b4bb"),
    accent: rgb("#c9962b"),
  ),
  config-info(institution: [Sample Institute]),
  ..args,
  body,
)
