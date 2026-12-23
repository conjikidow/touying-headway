#import "deps.typ": *
#import "fit.typ": _shrink-to-fit
#import "footer.typ": _footer
#import "header.typ": _notes-header, _slide-header, _titleless-header

#let slide(
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  ..bodies,
) = touying-slide-wrapper(self => {
  let self = utils.merge-dicts(
    self,
    config-page(
      fill: self.colors.background,
      header: _slide-header,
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
  header: _notes-header,
  header-fill: none,
  fill: self.colors.background,
  note-setting: note => {
    set text(size: self.store.font-size, fill: self.colors.foreground)
    block(above: 0pt, pad(x: 1em, note))
  },
  ..args,
)
