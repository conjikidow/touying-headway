#import "@preview/touying:0.7.3": *


#let _cblock(self: none, title: none, color: auto, title-color: auto, it) = {
  let color = if color == auto { self.colors.primary } else { color }
  if title != none {
    let title-color = if title-color != auto {
      title-color
    } else if color == self.colors.primary {
      self.colors.on-primary
    } else {
      white
    }
    grid(
      columns: 1,
      row-gutter: 0pt,
      block(
        fill: color,
        width: 100%,
        radius: (top: 6pt),
        inset: (top: 0.4em, bottom: 0.4em, left: 0.5em, right: 0.5em),
        text(fill: title-color, weight: "bold", title),
      ),

      rect(
        fill: gradient.linear(color, color.lighten(90%), angle: 90deg),
        width: 100%,
        height: 4pt,
      ),

      block(
        fill: color.lighten(90%),
        width: 100%,
        radius: (bottom: 6pt),
        inset: (top: 0.4em, bottom: 0.5em, left: 0.5em, right: 0.5em),
        it,
      ),
    )
  } else {
    grid(
      columns: 1,
      row-gutter: 0pt,
      block(
        fill: color.lighten(90%),
        width: 100%,
        radius: 6pt,
        inset: (top: 0.5em, bottom: 0.5em, left: 0.5em, right: 0.5em),
        it,
      ),
    )
  }
}

// content-block
// - title (string): The title of the block. Default is `none`.
// - color (color or auto): The block color. Defaults to the theme primary color.
// - title-color (color or auto): The title color. Defaults to on-primary for primary-colored blocks and white otherwise.
// - it (content): The content of the block.
#let content-block(
  title: none,
  color: auto,
  title-color: auto,
  it,
) = touying-fn-wrapper(_cblock.with(
  title: title,
  color: color,
  title-color: title-color,
  it,
))

#let _header-logo-slot(logo, foreground) = align(horizon + right, box(
  height: 1.7em,
  if logo != none {
    context {
      let mark = text(fill: foreground, logo)
      align(horizon, utils.fit-to-height(
        height: 1.7em,
        width: if page.width == auto { auto } else { page.width / 3 },
        prescale-width: measure(mark, width: page.width).width,
        grow: false,
        reflow: false,
        mark,
      ))
    }
  },
))

#let _footer(self, fill, foreground) = {
  set align(center + bottom)
  set text(size: .5em)
  let cell(alignment: center, it) = rect(
    width: 100%,
    height: 100%,
    inset: 5mm,
    outset: 0mm,
    stroke: none,
    align(alignment + horizon, text(fill: foreground, it)),
  )
  show: block.with(width: 100%, height: auto, fill: fill)
  grid(
    columns: self.store.footer-columns,
    rows: (1.5em, auto),
    cell(alignment: left, utils.call-or-display(self, self.store.footer-a)),
    cell(utils.call-or-display(self, self.store.footer-b)),
    cell(alignment: right, utils.call-or-display(self, self.store.footer-c)),
  )
}

#let slide(
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  ..bodies,
) = touying-slide-wrapper(self => {
  let header(self) = {
    set align(top)
    if self.store.section-title-header {
      grid(
        rows: (auto, auto, auto),
        row-gutter: 5mm,
        block(
          inset: (x: .5em),
          fill: self.colors.primary,
          components.left-and-right(
            align(
              horizon + left,
              text(
                fill: self.colors.on-primary,
                size: .8em,
                utils.call-or-display(
                  self,
                  utils.display-current-heading(level: 1),
                ),
              ),
            ),
            _header-logo-slot(
              self.store.section-header-logo,
              self.colors.on-primary,
            ),
          ),
        ),
        block(
          inset: (x: 1em),
          align(
            horizon + left,
            text(
              fill: self.colors.foreground,
              weight: "bold",
              size: 1.2em,
              utils.call-or-display(
                self,
                utils.display-current-heading(level: 2),
              ),
            ),
          ),
        ),
        if self.store.progress-bar {
          components.progress-bar(
            height: 2pt,
            self.colors.primary,
            self.colors.secondary.lighten(50%),
          )
        },
      )
    } else {
      grid(
        rows: (auto, auto),
        row-gutter: 1mm,
        block(
          inset: (x: .5em),
          components.left-and-right(
            align(
              horizon + left,
              text(
                fill: self.colors.foreground,
                weight: "bold",
                size: 1.2em,
                utils.call-or-display(
                  self,
                  utils.display-current-heading(level: 2),
                ),
              ),
            ),
            _header-logo-slot(self.store.logo, self.colors.foreground),
          ),
        ),
        if self.store.progress-bar {
          components.progress-bar(
            height: 2pt,
            self.colors.primary,
            self.colors.secondary.lighten(50%),
          )
        },
      )
    }
  }
  let self = utils.merge-dicts(
    self,
    config-page(
      fill: self.colors.background,
      header: header,
      footer: self => _footer(
        self,
        self.colors.primary,
        self.colors.on-primary,
      ),
    ),
  )
  touying-slide(
    self: self,
    config: config,
    repeat: repeat,
    setting: setting,
    composer: composer,
    ..bodies,
  )
})

#let _titleless-header(logo, foreground) = {
  set align(top)
  grid(
    rows: (auto, auto),
    row-gutter: 1mm,
    block(
      inset: (x: .5em),
      components.left-and-right(
        align(horizon + left, text(
          fill: foreground,
          weight: "bold",
          size: 1.2em,
          [],
        )),
        _header-logo-slot(logo, foreground),
      ),
    ),
  )
}

#let title-slide(
  extra: none,
  ..args,
) = touying-slide-wrapper(self => {
  let info = self.info + args.named()
  info.authors = {
    let authors = if "authors" in info {
      info.authors
    } else {
      info.author
    }
    if type(authors) == array {
      authors
    } else {
      (authors,)
    }
  }
  let body = {
    align(
      center + horizon,
      {
        block(
          inset: 2em,
          breakable: false,
          {
            text(size: 1.6em, fill: self.colors.foreground, strong(info.title))
            if info.subtitle != none {
              parbreak()
              text(size: 1.2em, fill: self.colors.foreground, info.subtitle)
            }
          },
        )
        set text(size: .8em)
        grid(
          columns: (1fr,) * calc.min(info.authors.len(), 3),
          column-gutter: 1em,
          row-gutter: 1em,
          ..info.authors.map(author => text(
            fill: self.colors.foreground,
            author,
          ))
        )
        v(1em)
        if info.institution != none {
          parbreak()
          text(size: .8em, info.institution)
        }
        if info.contact != none {
          parbreak()
          text(size: .6em, info.contact)
        }
        v(1em)
        if info.date != none {
          parbreak()
          text(size: .8em, utils.display-info-date(self))
        }
      },
    )
    if self.store.section-title-header { v(1.8em) }
  }
  self = utils.merge-dicts(
    self,
    config-common(freeze-slide-counter: true),
    config-page(
      fill: self.colors.background,
      header: self => _titleless-header(
        self.store.logo,
        self.colors.foreground,
      ),
    ),
  )
  touying-slide(self: self, body)
})

#let new-section-slide(
  level: 1,
  numbered: true,
  body,
) = touying-slide-wrapper(self => {
  let foreground = if self.store.section-foreground == auto {
    self.colors.on-primary
  } else {
    self.store.section-foreground
  }
  let slide-body = {
    align(
      left + horizon,
      {
        show: pad.with(10%)
        set text(size: 1.5em, fill: foreground, weight: "bold")
        block(
          breakable: false,
          {
            utils.display-current-heading(level: level, numbered: numbered)
            body
          },
        )
      },
    )
    if self.store.section-title-header { v(1.8em) }
  }
  self = utils.merge-dicts(
    self,
    config-page(
      fill: if self.store.section-background == auto {
        self.colors.primary
      } else {
        self.store.section-background
      },
      header: self => _titleless-header(
        self.store.section-divider-logo,
        foreground,
      ),
      footer: self => _footer(self, none, foreground),
    ),
  )
  touying-slide(self: self, slide-body)
})


#let headway-theme(
  aspect-ratio: "16-9",
  language: "en",
  textfont: none,
  fontsize: 24pt,
  progress-bar: true,
  section-title: auto,
  section-title-header: true,
  section-title-page: true,
  logo: none,
  section-header-logo: auto,
  section-divider-logo: auto,
  section-background: auto,
  section-foreground: auto,
  footer-columns: (18%, 1fr, 18%),
  footer-a: self => if not ("short-date" in self.info) or self.info.short-date == auto {
    self.info.date
  } else {
    self.info.short-date
  },
  footer-b: self => if self.info.short-title == auto {
    self.info.title
  } else {
    self.info.short-title
  },
  footer-c: self => {
    context utils.slide-counter.display() + " / " + utils.last-slide-number
  },
  ..args,
  body,
) = {
  let resolved-section-title-header = if section-title != auto {
    section-title
  } else {
    section-title-header
  }
  let resolved-section-title-page = if section-title != auto {
    section-title
  } else {
    section-title-page
  }
  if section-header-logo == auto { section-header-logo = logo }
  if section-divider-logo == auto { section-divider-logo = section-header-logo }
  show: touying-slides.with(
    config-page(
      ..utils.page-args-from-aspect-ratio(aspect-ratio),
      header-ascent: 0em,
      footer-descent: 0em,
      margin: (
        top: if resolved-section-title-header { 4.8em } else { 3em },
        bottom: 1.25em,
        x: 1em,
      ),
    ),
    config-common(
      slide-fn: slide,
      new-section-slide-fn: if resolved-section-title-page {
        new-section-slide
      } else {
        none
      },
      receive-body-for-new-section-slide-fn: true,
      show-strong-with-alert: false,
    ),
    config-methods(
      init: (self: none, body) => {
        set text(font: textfont) if textfont != none
        set text(
          lang: language,
          size: fontsize,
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
        set table(stroke: frame(self.colors.primary))
        set table.hline(stroke: 1pt + self.colors.primary)
        set table.vline(stroke: 1pt + self.colors.primary)

        body
      },
      alert: (self: none, content) => {
        text(self.colors.accent, content)
      },
    ),
    config-colors(
      primary: rgb("#263c50"),
      secondary: rgb("#6d98b3"),
      accent: rgb("#a33732"),
      background: white,
      foreground: rgb("#18232e"),
      on-primary: white,
    ),
    config-store(
      progress-bar: progress-bar,
      section-title-header: resolved-section-title-header,
      section-title-page: resolved-section-title-page,
      footer-columns: footer-columns,
      footer-a: footer-a,
      footer-b: footer-b,
      footer-c: footer-c,
      logo: logo,
      section-header-logo: section-header-logo,
      section-divider-logo: section-divider-logo,
      section-background: section-background,
      section-foreground: section-foreground,
    ),
    ..args,
  )

  body
}
