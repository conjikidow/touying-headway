#import "deps.typ": *
#import "footer.typ": footer-date, footer-slide-number, footer-title
#import "slides.typ": _notes, new-section-slide, slide

#let _assert-known-keys(name, given, known-keys) = {
  for key in given.keys() {
    assert(
      key in known-keys,
      message: "unknown " + name + " key: " + key + " (expected one of: " + known-keys.join(", ") + ")",
    )
  }
}

/// Applies the Headway theme, as in `#show: headway-theme.with(..)`.
///
/// - logo (dictionary): Logos by placement: `main` takes content or `none`, and `section-title-band` and `section-divider` also take `auto`, which inherits `main` and `section-title-band`, respectively.
/// - section-divider-background (color, gradient, tiling, none, auto): Section divider slide fill. `auto` uses `primary`, and `none` leaves it unfilled.
/// - section-divider-foreground (color, gradient, tiling, auto): Section divider slide text fill. `auto` uses `on-primary`.
/// - footer (dictionary): Footer layout, content, and colors: `columns` takes the three widths, `left`, `center`, and `right` each take content, a function of `self`, or `none`, and `background` and `foreground` take the band and text fills of regular slides, where `auto` uses `primary` and `on-primary`, or the `foreground` color of `config-colors` without a band.
/// - font (str, array, dictionary, none): Font families. `none` keeps the current font.
/// - aspect-ratio (str): Slide proportions in `"W-H"` format, such as `"16-9"`.
/// - language (str): Typst text language.
/// - font-size (length): Base text size.
/// - progress-bar (bool): Show the progress line below the header.
/// - section-title-band (bool): Show the section name in a band above the slide title.
/// - section-divider (bool): Insert a section divider slide at the start of each section.
/// - args (dictionary): More Touying configurations, passed positionally, such as `config-info(..)` and `config-colors(..)`.
/// - body (content): The presentation.
/// -> content
#let headway-theme(
  logo: (:),
  section-divider-background: auto,
  section-divider-foreground: auto,
  footer: (:),
  font: none,
  aspect-ratio: "16-9",
  language: "en",
  font-size: 24pt,
  progress-bar: true,
  section-title-band: true,
  section-divider: true,
  ..args,
  body,
) = {
  let default-logo = (main: none, section-title-band: auto, section-divider: auto)
  _assert-known-keys("logo", logo, default-logo.keys())
  let logo = default-logo + logo
  if logo.section-title-band == auto { logo.section-title-band = logo.main }
  if logo.section-divider == auto { logo.section-divider = logo.section-title-band }
  let default-footer = (
    columns: (18%, 1fr, 18%),
    left: footer-date,
    center: footer-title,
    right: footer-slide-number,
    background: auto,
    foreground: auto,
  )
  _assert-known-keys("footer", footer, default-footer.keys())
  show: touying-slides.with(
    config-page(
      ..utils.page-args-from-aspect-ratio(aspect-ratio),
      header-ascent: 0em,
      footer-descent: 0em,
      margin: (
        top: if section-title-band { 4.8em } else { 3em },
        bottom: 1.25em,
        x: 1em,
      ),
    ),
    config-common(
      slide-fn: slide,
      notes-fn: _notes,
      new-section-slide-fn: if section-divider { new-section-slide } else { none },
      receive-body-for-new-section-slide-fn: true,
      show-strong-with-alert: false,
      datetime-format: "[month repr:long] [day padding:none], [year]",
    ),
    config-methods(
      init: (self: none, body) => {
        set text(font: font) if font != none
        set text(
          lang: language,
          size: font-size,
          fill: self.colors.foreground,
        )
        show heading: set text(fill: self.colors.foreground)

        set list(
          indent: .5em,
          marker: ([•], [•], [•]),
        )
        set enum(indent: .5em)

        show figure.caption: set text(size: .6em)

        let frame(color) = (x, y) => (
          left: 0pt,
          right: 0pt,
          top: if y == 0 {
            2pt + color
          } else if y == 1 {
            1pt + color
          } else {
            0pt
          },
          bottom: 2pt + color,
        )
        set table(inset: (x: .5em, y: .3em), stroke: frame(self.colors.foreground))
        set table.hline(stroke: 1pt + self.colors.foreground)
        set table.vline(stroke: 1pt + self.colors.foreground)

        body
      },
      alert: (self: none, content) => {
        text(fill: self.colors.accent, weight: "bold", content)
      },
    ),
    config-colors(
      primary: rgb("#1f3b5c"),
      secondary: rgb("#8fb3d1"),
      accent: rgb("#c8402a"),
      background: white,
      foreground: rgb("#1c2430"),
      on-primary: white,
    ),
    config-store(
      font-size: font-size,
      logo: logo,
      section-divider-background: section-divider-background,
      section-divider-foreground: section-divider-foreground,
      footer: default-footer + footer,
      progress-bar: progress-bar,
      section-title-band: section-title-band,
      section-divider: section-divider,
    ),
    ..args,
  )

  body
}
