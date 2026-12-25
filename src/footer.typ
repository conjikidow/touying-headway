#import "deps.typ": *
#import "helpers.typ": _fit-line

/// Footer preset: `short-title` if set, otherwise `title`.
///
/// - self (dictionary): The Touying slide configuration.
/// -> content, str, none
#let footer-title(self) = if self.info.short-title == auto {
  self.info.title
} else {
  self.info.short-title
}

/// Footer preset: `short-author` if set, otherwise the first author of `author`, followed by "et al." if there are several.
///
/// - self (dictionary): The Touying slide configuration.
/// -> content, str, none
#let footer-author(self) = if not ("short-author" in self.info) or self.info.short-author == auto {
  let author = self.info.author
  if type(author) == array { author.at(0, default: none) + if author.len() > 1 { " et al." } } else { author }
} else {
  self.info.short-author
}

/// Footer preset: `short-date` if set, otherwise `date`, formatted as `YYYY-MM-DD` if it is a datetime.
///
/// - self (dictionary): The Touying slide configuration.
/// -> content, str, none
#let footer-date(self) = if not ("short-date" in self.info) or self.info.short-date == auto {
  if type(self.info.date) == datetime { self.info.date.display("[year]-[month]-[day]") } else { self.info.date }
} else {
  self.info.short-date
}

/// Footer preset: current and total slide numbers, such as `3 / 10`, with appendix slides left out of the total.
///
/// - self (dictionary): The Touying slide configuration.
/// -> content
#let footer-slide-number(self) = {
  // The left-to-right isolate keeps "1 / 2" in this order in right-to-left text.
  context "\u{2066}" + utils.slide-counter.display() + " / " + utils.last-slide-number + "\u{2069}"
}

#let _default-footer = (
  columns: (18%, 1fr, 18%),
  left: footer-date,
  center: footer-title,
  right: footer-slide-number,
  background: auto,
  foreground: auto,
)

#let _footer(self, fill, foreground) = context {
  let columns = (self.store.footer.left, self.store.footer.center, self.store.footer.right).map(it => (
    if type(it) == function { it(self) } else { it }
  ))
  // Leaves out the band when every column is none, such as a preset without its info.
  if columns.all(it => it == none) { return }
  let footer-direction = text.dir
  set align(center + bottom)
  set text(size: .5em, dir: ltr)
  let cell(alignment: center, it) = rect(
    width: 100%,
    height: 100%,
    inset: (x: 1em),
    outset: 0mm,
    stroke: none,
    align(alignment + horizon, text(fill: foreground, dir: footer-direction, _fit-line({
      // Keeps each column on one line.
      show linebreak: [ ]
      show parbreak: [ ]
      it
    }))),
  )
  show: block.with(width: 100%, height: auto, fill: fill)
  grid(
    columns: self.store.footer.columns,
    rows: (1.5em, auto),
    cell(alignment: left, [#columns.at(0)]),
    cell([#columns.at(1)]),
    cell(alignment: right, [#columns.at(2)]),
  )
}
