#import "@preview/touying:0.8.1": *


#let _block-body-fill(self, base) = {
  let background = if type(self.colors.background) == color { self.colors.background } else { white }
  let lightness(c) = oklch(c).components().first() / 100%
  // Step away from the background, more on darker ones, but at most halfway to the title.
  let step = 0.06 + (1 - lightness(background)) * 0.12
  let distance = calc.abs(lightness(base) - lightness(background))
  let ratio = if distance == 0 { 0.5 } else { calc.min(0.5, step / distance) }
  color.mix((base, ratio * 100%), (background, (1 - ratio) * 100%), space: oklab)
}

#let _cblock(self: none, title: none, color: auto, title-color: auto, it) = {
  let color = if color == auto { self.colors.primary } else { color }
  let body-fill = _block-body-fill(self, color)
  let body = {
    set text(fill: self.colors.foreground)
    show heading: set text(fill: self.colors.foreground)
    it
  }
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
        fill: gradient.linear(color, body-fill, angle: 90deg),
        width: 100%,
        height: 4pt,
      ),

      block(
        fill: body-fill,
        width: 100%,
        radius: (bottom: 6pt),
        inset: (top: 0.4em, bottom: 0.5em, left: 0.5em, right: 0.5em),
        body,
      ),
    )
  } else {
    grid(
      columns: 1,
      row-gutter: 0pt,
      block(
        fill: body-fill,
        width: 100%,
        radius: 6pt,
        inset: (top: 0.5em, bottom: 0.5em, left: 0.5em, right: 0.5em),
        body,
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
) = touying-fn-wrapper-raw(
  _cblock.with(title: title, color: color, title-color: title-color),
  it,
)

#let _header-logo-slot(logo, foreground) = align(horizon + right, box(
  height: 1.7em,
  if logo != none {
    context {
      let mark = text(fill: foreground, logo)
      // Leave 0.3em above and below the logo within the 1.7em slot.
      align(horizon, utils.fit-to-height(
        height: 1.1em,
        width: if page.width == auto { auto } else { page.width / 3 },
        // Relative widths measure as 0pt without a container, so measure those against the page width instead.
        prescale-width: {
          let natural-width = measure(mark).width
          if natural-width == 0pt { measure(mark, width: page.width).width } else { natural-width }
        },
        grow: false,
        reflow: false,
        mark,
      ))
    }
  },
))

#let footer-date(self) = if not ("short-date" in self.info) or self.info.short-date == auto {
  if type(self.info.date) == datetime { self.info.date.display("[year]-[month]-[day]") } else { self.info.date }
} else {
  self.info.short-date
}

#let footer-title(self) = if self.info.short-title == auto {
  self.info.title
} else {
  self.info.short-title
}

#let footer-author(self) = if not ("short-author" in self.info) or self.info.short-author == auto {
  let author = self.info.author
  if type(author) == array { author.first() + if author.len() > 1 { " et al." } } else { author }
} else {
  self.info.short-author
}

#let footer-slide-number(self) = {
  // The left-to-right isolate keeps "1 / 2" in this order in right-to-left text.
  context "\u{2066}" + utils.slide-counter.display() + " / " + utils.last-slide-number + "\u{2069}"
}

#let _footer(self, fill, foreground) = context {
  let footer-direction = text.dir
  set align(center + bottom)
  set text(size: .5em, dir: ltr)
  let cell(alignment: center, it) = rect(
    width: 100%,
    height: 100%,
    inset: 5mm,
    outset: 0mm,
    stroke: none,
    align(alignment + horizon, text(fill: foreground, dir: footer-direction, it)),
  )
  show: block.with(width: 100%, height: auto, fill: fill)
  grid(
    columns: self.store.footer.columns,
    rows: (1.5em, auto),
    cell(alignment: left, utils.call-or-display(self, self.store.footer.left)),
    cell(utils.call-or-display(self, self.store.footer.center)),
    cell(alignment: right, utils.call-or-display(self, self.store.footer.right)),
  )
}

// Shows the first line that fits, or shrinks the last one, keeping its height so the rows below stay in place.
#let _fit-line(..lines) = layout(size => {
  for line in lines.pos() {
    if measure(line).width <= size.width { return line }
  }
  let body = lines.pos().last()
  let natural = measure(body)
  box(height: natural.height, align(horizon, scale(
    size.width / natural.width * 100%,
    reflow: true,
    box(width: natural.width, body),
  )))
})

// Shrinks in the heading style, so Touying first switches to a short heading.
#let _fitted-heading(level, depth: 9999) = utils.display-current-heading(
  level: level,
  depth: depth,
  style: it => {
    // A short heading is a dictionary.
    let location = if type(it) == dictionary { it.heading-location } else { it.location() }
    _fit-line({
      if it.numbering != none {
        numbering(it.numbering, ..counter(heading).at(location)) + h(.3em)
      }
      it.body
    })
  },
)

#let _beside-logo(body, logo, foreground) = grid(
  columns: (1fr, auto),
  column-gutter: if logo == none { 0pt } else { 1em },
  body, _header-logo-slot(logo, foreground),
)

#let _band-row(section, logo, fill, foreground) = block(
  inset: (x: .5em),
  fill: fill,
  _beside-logo(align(horizon + start, text(fill: foreground, size: .8em, section)), logo, foreground),
)

#let _title-row(self, title, logo, foreground, weight: "bold") = {
  let title = align(horizon + start, text(fill: foreground, weight: weight, size: 1.2em, title))
  if self.store.section-title-band {
    block(inset: (x: 1em), title)
  } else {
    block(inset: (x: .5em), _beside-logo(title, logo, foreground))
  }
}

#let _header-grid(self, band, title, progress) = {
  set align(top)
  if self.store.section-title-band {
    grid(
      rows: (auto, auto, auto),
      row-gutter: 5mm,
      band,
      title,
      progress,
    )
  } else {
    grid(
      rows: (auto, auto),
      row-gutter: 1mm,
      title,
      progress,
    )
  }
}

#let slide(
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  ..bodies,
) = touying-slide-wrapper(self => {
  let header(self) = _header-grid(
    self,
    _band-row(
      utils.call-or-display(self, _fitted-heading(1)),
      self.store.logo.section-title-band,
      self.colors.primary,
      self.colors.on-primary,
    ),
    _title-row(
      self,
      utils.call-or-display(self, _fitted-heading(2)),
      self.store.logo.main,
      self.colors.foreground,
    ),
    if self.store.progress-bar {
      components.progress-bar(
        height: 2pt,
        self.colors.primary,
        self.colors.secondary.lighten(50%),
      )
    },
  )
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

#let _shrink-to-fit(body) = layout(size => {
  let natural = measure(body, width: size.width).height
  if natural <= size.height or size.height <= 0pt { return body }
  let fits(ratio) = measure(block(width: size.width / ratio, body)).height * ratio <= size.height
  let (low, high) = (size.height / natural, 1.0)
  for _ in range(8) {
    let mid = (low + high) / 2
    if fits(mid) { low = mid } else { high = mid }
  }
  scale(low * 100%, reflow: true, block(width: size.width / low, body))
})

#let title-slide(..args) = touying-slide-wrapper(self => {
  let info = self.info + args.named()
  let body = {
    if info.title != none {
      place(hide(heading(
        level: self.slide-level,
        info.title,
        bookmarked: false,
        outlined: false,
        numbering: none,
      )))
    }
    align(
      center + horizon,
      touying-reduce(_shrink-to-fit, {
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
        if info.author != none {
          let authors = if type(info.author) == array { info.author } else { (info.author,) }
          text(fill: self.colors.foreground, authors.map(box).join([, ]))
        }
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
          text(size: .8em, utils.display-info-date(self + (info: info)))
        }
      }),
    )
    if self.store.section-title-band { v(1.8em) }
  }
  self = utils.merge-dicts(
    self,
    config-common(freeze-slide-counter: true),
    config-page(
      fill: self.colors.background,
      header: self => _titleless-header(
        self.store.logo.main,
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
  let foreground = if self.store.section-divider-foreground == auto {
    self.colors.on-primary
  } else {
    self.store.section-divider-foreground
  }
  let setting(body) = {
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
    if self.store.section-title-band { v(1.8em) }
  }
  self = utils.merge-dicts(
    self,
    config-page(
      fill: if self.store.section-divider-background == auto {
        self.colors.primary
      } else {
        self.store.section-divider-background
      },
      header: self => _titleless-header(
        self.store.logo.section-divider,
        foreground,
      ),
      footer: self => _footer(self, none, foreground),
    ),
  )
  touying-slide(self: self, setting: setting, body)
})


#let _notes(self: none, ..args) = touying-notes(
  self: self,
  header: self => {
    set text(size: self.store.font-size)
    let title-line = if self.store.section-title-band {
      // Keeps the height of the row without a slide title.
      context if utils.current-heading(level: 2, depth: self.slide-level) == none {
        hide[X]
      } else {
        text(weight: "bold", _fitted-heading(2, depth: self.slide-level))
      }
    } else {
      // Resolves the headings here, since measured content in a context may resolve on another page.
      context {
        let headings = (1, 2).map(level => utils.current-heading(level: level, depth: self.slide-level))
        let long(level) = {
          let it = headings.at(level - 1)
          if it.numbering != none { numbering(it.numbering, ..counter(heading).at(it.location())) + h(.3em) }
          it.body
        }
        let short(level) = utils.display-current-short-heading(level: level, depth: self.slide-level)
        let line(section, title) = {
          if headings.at(0) != none { section(1) }
          if headings.at(0) != none and headings.at(1) != none [ --- ]
          if headings.at(1) != none { text(weight: "bold", title(2)) }
        }
        _fit-line(line(long, long), line(short, long), line(short, short))
      }
    }
    let strip = block(
      width: 100%,
      fill: self.colors.primary,
      _header-grid(
        self,
        _band-row(_fitted-heading(1, depth: self.slide-level), none, none, self.colors.on-primary),
        _title-row(
          self,
          title-line,
          none,
          self.colors.on-primary,
          weight: "regular",
        ),
        block(height: 2pt),
      ),
    )
    block(height: self.page.margin.top, strip)
  },
  header-fill: none,
  fill: self.colors.background,
  note-setting: note => {
    set text(size: self.store.font-size, fill: self.colors.foreground)
    block(above: 0pt, pad(x: 1em, note))
  },
  ..args,
)


#let _assert-known-keys(name, given, known-keys) = {
  for key in given.keys() {
    assert(
      key in known-keys,
      message: "unknown " + name + " key: " + key + " (expected one of: " + known-keys.join(", ") + ")",
    )
  }
}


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
        set table(stroke: frame(self.colors.foreground))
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
