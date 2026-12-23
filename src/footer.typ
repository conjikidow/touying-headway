#import "deps.typ": *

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
