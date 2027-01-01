#import "deps.typ": *
#import "footer.typ": _default-footer, _footer
#import "header.typ": _notes-header, _slide-header, _titleless-header
#import "helpers.typ": _assert-known-keys, _foreground-rules, _shrink-to-fit

/// Regular slide, with the header, the progress line, and the footer.
///
/// - config (dictionary): The configuration of the slide, built with the `config-xxx` functions.
/// - repeat (int, auto): The number of subslides. `auto` counts them from the animations; give a number when callback-style helpers such as `utils.only` and `utils.alternatives` need more.
/// - setting (function): Set and show rules for the body of the slide.
/// - composer (function, array, int, auto): The layout of the bodies, such as `2` or `(1fr, 2fr)` for two columns.
/// - bodies (content, function): The contents of the slide, each content or a function of `self`.
/// -> content
#let slide(
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  ..bodies,
) = touying-slide-wrapper(self => {
  let merged = utils.merge-dicts(self, config)
  _assert-known-keys("footer", merged.store.footer, _default-footer.keys())
  let self = utils.merge-dicts(
    self,
    config-page(
      fill: merged.colors.background,
      header: _slide-header,
      footer: self => {
        let background = self.store.footer.at("background", default: auto)
        let foreground = self.store.footer.at("foreground", default: auto)
        _footer(
          self,
          if background == auto { self.colors.primary } else { background },
          if foreground != auto {
            foreground
          } else if background == none {
            self.colors.foreground
          } else {
            self.colors.on-primary
          },
        )
      },
    ),
  )
  let body = touying-slide(
    self: self,
    config: config,
    repeat: repeat,
    setting: setting,
    composer: composer,
    ..bodies,
  )
  _foreground-rules(merged.colors.foreground, body)
})

/// Title slide, which shows the title, subtitle, author, institution, contact, and date from `config-info`.
///
/// - args (any): Any of those fields, given by name, which replace them on this slide only, such as `subtitle: [Appendix]`.
/// -> content
#let title-slide(..args) = touying-slide-wrapper(self => {
  let info = self.info + args.named()
  let body = {
    align(
      center + horizon,
      touying-reduce(_shrink-to-fit, {
        block(
          inset: 2em,
          breakable: false,
          {
            // For the speaker-note panel. A heading would pass the title on to a following slide without one.
            touying-reduce(
              title => (
                metadata((headway-title: title)) + text(size: 1.6em, fill: self.colors.foreground, strong(title))
              ),
              info.title,
            )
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
    config-store(title-slide: true),
    config-page(
      fill: self.colors.background,
      header: self => _titleless-header(
        self,
        self.store.logo.main,
        self.colors.foreground,
      ),
    ),
  )
  _foreground-rules(self.colors.foreground, touying-slide(self: self, body))
})

/// Section divider slide, which Touying inserts at the start of each section when `section-divider` is `true`.
///
/// - level (int, auto): The level of the heading to show. `auto` shows the last heading of any level.
/// - numbered (bool): Whether to show the number of the heading.
/// - body (content, none): The body of the section, passed by Touying.
/// -> content
#let new-section-slide(
  level: 1,
  numbered: true,
  body,
) = touying-slide-wrapper(self => {
  _assert-known-keys("footer", self.store.footer, _default-footer.keys())
  let foreground = if self.store.section-divider-foreground != auto {
    self.store.section-divider-foreground
  } else if self.store.section-divider-background == none {
    self.colors.foreground
  } else {
    self.colors.on-primary
  }
  let setting(body) = {
    align(
      left + horizon,
      {
        show: pad.with(10%)
        show: _foreground-rules.with(foreground)
        block(
          breakable: false,
          {
            context {
              set text(size: 1.5em, weight: "bold")
              let current = utils.current-heading(level: level)
              if current != none {
                if numbered and current.numbering != none {
                  numbering(current.numbering, ..counter(heading).at(current.location())) + h(.3em)
                }
                current.body
              }
            }
            parbreak()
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
        self,
        self.store.logo.section-divider,
        foreground,
      ),
      footer: self => _footer(self, none, foreground),
    ),
  )
  // With only the notes shown, the footnotes are laid out on the speaker-note panel in the regular colors.
  let page-foreground = if self.at("show-only-notes", default: false) { self.colors.foreground } else { foreground }
  _foreground-rules(page-foreground, touying-slide(self: self, setting: setting, body))
})

#let _notes(self: none, ..args) = context {
  let slide-text = (size: text.size, fill: text.fill, weight: text.weight)
  let page-fill = self.page.at("fill", default: page.fill)
  touying-notes(
    self: self,
    header: _notes-header,
    header-fill: none,
    fill: if self.colors.background == none { white } else { self.colors.background },
    note-setting: note => {
      set text(size: self.store.font-size)
      show: _foreground-rules.with(self.colors.foreground)
      block(above: 0pt, pad(x: 1em, note))
    },
    preview-setting: preview => place(top + right, box(
      stroke: self.colors.foreground,
      fill: if page-fill in (auto, none) { white } else { page-fill },
      {
        set text(..slide-text)
        scale(x: 25%, y: 25%, reflow: true, preview)
      },
    )),
    ..args,
  )
}
