#import "deps.typ": *
#import "helpers.typ": _background-tint, _fit-line

#let _band-row-gutter = 5mm / 24pt * 1em
#let _row-gutter = 1mm / 24pt * 1em

#let _header-height(section-title-band) = if section-title-band { 4.8em } else { 3em }

#let _header-logo-slot(self, logo, foreground) = align(horizon + right, box(
  height: 1.7em,
  if logo != none {
    context {
      let mark = text(fill: foreground, logo)
      // Notes on the left or right of a second screen double the page width.
      let slide-width = if self.show-notes-on-second-screen in (left, right) { page.width / 2 } else { page.width }
      // Leave 0.3em above and below the logo within the 1.7em slot.
      align(horizon, utils.fit-to-height(
        height: 1.1em,
        width: if slide-width == auto { auto } else { slide-width / 3 },
        // Relative widths measure as 0pt without a container, so measure those against the slide width instead.
        prescale-width: {
          let natural-width = measure(mark).width
          if natural-width == 0pt { measure(mark, width: slide-width).width } else { natural-width }
        },
        grow: false,
        reflow: false,
        mark,
      ))
    }
  },
))

#let _beside-logo(self, body, logo, foreground) = grid(
  columns: (1fr, auto),
  column-gutter: if logo == none { 0pt } else { 1em },
  body, _header-logo-slot(self, logo, foreground),
)

#let _band-row(self, section, logo, fill, foreground) = block(
  inset: (x: .5em),
  fill: fill,
  _beside-logo(self, align(horizon + start, text(fill: foreground, size: .8em, section)), logo, foreground),
)

#let _title-row(self, title, logo, foreground, weight: "bold") = {
  let title = align(horizon + start, text(fill: foreground, weight: weight, size: 1.2em, title))
  if self.store.section-title-band {
    block(inset: (x: 1em), title)
  } else {
    block(inset: (x: .5em), _beside-logo(self, title, logo, foreground))
  }
}

#let _header-grid(self, band, title, progress) = {
  set align(top)
  if self.store.section-title-band {
    grid(
      rows: (auto, auto, auto),
      row-gutter: _band-row-gutter,
      band,
      title,
      progress,
    )
  } else {
    grid(
      rows: (auto, auto),
      row-gutter: _row-gutter,
      title,
      progress,
    )
  }
}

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

// A bare `==` starts a slide whose title is empty.
#let _has-slide-title(depth: 9999) = {
  let current = utils.current-heading(level: 2, depth: depth)
  current != none and (current.body != [] or current.numbering != none)
}

#let _slide-header(self) = _header-grid(
  self,
  _band-row(
    self,
    utils.call-or-display(self, _fitted-heading(1)),
    self.store.logo.section-title-band,
    self.colors.primary,
    self.colors.on-primary,
  ),
  _title-row(
    self,
    if self.store.section-title-band {
      // Keeps the height of the row without a slide title.
      context if _has-slide-title() { _fitted-heading(2) } else { hide[X] }
    } else {
      _fitted-heading(2)
    },
    self.store.logo.main,
    self.colors.foreground,
  ),
  if self.store.progress-bar {
    components.progress-bar(
      height: 2pt,
      self.colors.primary,
      _background-tint(self, self.colors.primary, contrast: 2),
    )
  },
)

#let _titleless-header(self, logo, foreground) = {
  set align(top)
  grid(
    rows: (auto, auto),
    row-gutter: _row-gutter,
    block(
      inset: (x: .5em),
      components.left-and-right(
        align(horizon + left, text(
          fill: foreground,
          weight: "bold",
          size: 1.2em,
          [],
        )),
        _header-logo-slot(self, logo, foreground),
      ),
    ),
  )
}

#let _title-slide-title() = {
  // In a bundle export, other documents have pages with the same numbers.
  let documents = query(selector(document).before(here()))
  let carrier = if documents == () { metadata } else { selector(metadata).within(documents.last().location()) }
  let found = query(carrier).filter(it => (
    it.location().page() == here().page() and type(it.value) == dictionary and "headway-title" in it.value
  ))
  let title = if found != () { found.last().value.headway-title }
  if title != none {
    // Keeps the title on one line.
    show linebreak: [ ]
    show parbreak: [ ]
    title
  }
}

#let _notes-header(self) = {
  set text(size: self.store.font-size)
  let title-slide = self.store.at("title-slide", default: false)
  let title-line = if self.store.section-title-band {
    // Keeps the height of the row without a slide title.
    let blank = hide[X]
    context if title-slide {
      let title = _title-slide-title()
      if title == none { blank } else { text(weight: "bold", _fit-line(title)) }
    } else if not _has-slide-title(depth: self.slide-level) {
      blank
    } else {
      text(weight: "bold", _fitted-heading(2, depth: self.slide-level))
    }
  } else {
    // Resolves the headings here, since measured content in a context may resolve on another page.
    context {
      let headings = (1, 2).map(level => utils.current-heading(level: level, depth: self.slide-level))
      let slide-title = if title-slide { _title-slide-title() } else { auto }
      let has-title = if slide-title == auto { headings.at(1) != none } else { slide-title != none }
      let long(level) = if level == 2 and slide-title != auto {
        slide-title
      } else {
        let it = headings.at(level - 1)
        if it.numbering != none { numbering(it.numbering, ..counter(heading).at(it.location())) + h(.3em) }
        it.body
      }
      let short(level) = if level == 2 and slide-title != auto {
        slide-title
      } else {
        utils.display-current-short-heading(level: level, depth: self.slide-level)
      }
      let line(section, title) = {
        if headings.at(0) != none { section(1) }
        if headings.at(0) != none and has-title [ --- ]
        if has-title { text(weight: "bold", title(2)) }
      }
      _fit-line(line(long, long), line(short, long), line(short, short))
    }
  }
  let strip = block(
    width: 100%,
    fill: self.colors.primary,
    _header-grid(
      self,
      _band-row(self, _fitted-heading(1, depth: self.slide-level), none, none, self.colors.on-primary),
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
  block(height: _header-height(self.store.section-title-band), strip)
}
