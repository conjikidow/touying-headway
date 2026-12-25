#import "deps.typ": *
#import "footer.typ": _default-footer
#import "helpers.typ": _assert-known-keys
#import "slides.typ": _notes, new-section-slide, slide

/// Applies the Headway theme, as in `#show: headway-theme.with(..)`.
///
/// - aspect-ratio (str): Slide proportions in `"W-H"` format, such as `"16-9"`.
/// - font (str, array, dictionary, none): Font families. `none` keeps the current font.
/// - font-size (length): Base text size.
/// - language (str): Typst text language.
/// - logo (dictionary): Logos by placement: `main` takes content or `none`, and `section-title-band` and `section-divider` also take `auto`, which inherits `main` and `section-title-band`, respectively.
/// - section-title-band (bool): Show the section name in a band above the slide title.
/// - progress-bar (bool): Show the progress line below the header.
/// - footer (dictionary): Footer layout, content, and colors: `columns` takes the three widths, `left`, `center`, and `right` each take content, a function of `self`, or `none`, and `background` and `foreground` take the band and text fills of regular slides, where `auto` uses `primary` and `on-primary`, or the `foreground` color of `config-colors` without a band.
/// - section-divider (bool): Insert a section divider slide at the start of each section.
/// - section-divider-background (color, gradient, tiling, none, auto): Section divider slide fill. `auto` uses `primary`, and `none` leaves it unfilled.
/// - section-divider-foreground (color, gradient, tiling, auto): Section divider slide text fill. `auto` uses `on-primary`, or the `foreground` color of `config-colors` when `section-divider-background` is `none`.
/// - args (dictionary): More Touying configurations, passed positionally, such as `config-info(..)` and `config-colors(..)`.
/// - body (content): The presentation.
/// -> content
#let headway-theme(
  aspect-ratio: "16-9",
  font: none,
  font-size: 24pt,
  language: "en",
  logo: (:),
  section-title-band: true,
  progress-bar: true,
  footer: (:),
  section-divider: true,
  section-divider-background: auto,
  section-divider-foreground: auto,
  ..args,
  body,
) = {
  let default-logo = (main: none, section-title-band: auto, section-divider: auto)
  _assert-known-keys("logo", logo, default-logo.keys())
  let logo = default-logo + logo
  if logo.section-title-band == auto { logo.section-title-band = logo.main }
  if logo.section-divider == auto { logo.section-divider = logo.section-title-band }
  _assert-known-keys("footer", footer, _default-footer.keys())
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
      section-title-band: section-title-band,
      progress-bar: progress-bar,
      footer: _default-footer + footer,
      section-divider: section-divider,
      section-divider-background: section-divider-background,
      section-divider-foreground: section-divider-foreground,
    ),
    ..args,
  )

  body
}
