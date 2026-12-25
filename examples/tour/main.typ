#import "../../lib.typ": *
#import "@preview/cetz:0.5.3"

// Wraps CeTZ so that `(pause,)` steps through the drawing.
#let cetz-canvas = touying-reduce.with(cetz)

#show: headway-theme.with(
  config-info(
    title: [Touying Headway],
    short-title: [Headway Tour],
    subtitle: [A Guided Tour of the Theme],
    author: [Sample Author],
    date: datetime(year: 2026, month: 12, day: 15),
    institution: [Sample Institution],
  ),
)

#show raw.where(block: true): set text(size: .9em)

#title-slide()

== Contents

#components.adaptive-columns(outline(title: none, depth: 1, indent: 1em))

= Getting Started

== Apply the Theme

Import the theme and apply it with a show rule.

```typ
#import "@preview/touying-headway:0.1.0": *

#show: headway-theme.with(
  config-info(
    title: [Touying Headway],
    author: [Sample Author],
    date: datetime.today(),
  ),
)

#title-slide()
```

== Write Sections and Slides

#slide(composer: (1fr, 1fr))[
  Headings structure the presentation:

  - `=` starts a section.
  - `==` starts a slide.
  - `---` between blank lines starts a new slide with the same title.
][
  ```typ
  = Getting Started

  == Write Sections and Slides

  Headings structure the presentation.

  ---

  This slide keeps the title.
  ```
]

---

This slide follows a `---`, so it keeps the title of the previous one.

The progress line below the header fills up as the presentation advances.

== A Slide Title Long Enough to Run Past the End of the Header Shrinks to Fit on One Line

A section name or slide title too long for its line shrinks to fit.

To show a shorter text where the long one does not fit, give the heading a short version:

```typ
== A Slide Title Too Long for the Header #short-heading[Short Title]
```

= Theme Features

== Section Layouts

Two options control how sections appear:

#table(
  columns: (auto, 1fr),
  table.header([Option], [Effect]),
  [`section-title-band`], [Show the section name in a band above the slide title.],
  [`section-divider`], [Insert a section divider slide at the start of each section.],
)

This tour uses the defaults, which turn both on.
Set both to `false` for a compact header and a continuous deck.

== More Options

#table(
  columns: (auto, 1fr),
  table.header([Option], [Effect]),
  [`aspect-ratio`], [Slide proportions, such as `"16-9"` or `"4-3"`.],
  [`font`, `font-size`], [Font families and base text size.],
  [`progress-bar`], [Show the progress line below the header.],
  [`section-divider-background`], [Fill of the section divider slides.],
  [`section-divider-foreground`], [Text fill of the section divider slides.],
)

Pass `title`, `subtitle`, `author`, `institution`, `contact`, or `date` to `title-slide` to replace it on that slide only.

== Logos

A logo sits at the right of the header, and it scales down to fit.
Set one logo for every placement, or override it for the band and the divider slides:

```typ
#show: headway-theme.with(
  logo: (
    main: image("logo.svg"),
    section-title-band: image("logo-white.svg"),
  ),
)
```

== Footer

#slide(composer: (3fr, 2fr))[
  The footer has three columns: the date, the title, and the slide number by default.

  Each column takes content, `none`, or a function of `self`, such as the preset #box[`footer-author`].
][
  ```typ
  #show: headway-theme.with(
    footer: (
      columns: (24%, 1fr, 18%),
      left: [Internal review],
      center: footer-author,
    ),
  )
  ```
]

== Colors

#slide(self => {
  let swatch(name) = stack(
    spacing: .4em,
    rect(width: 100%, height: 2em, fill: self.colors.at(name), stroke: .5pt + self.colors.foreground),
    text(size: .6em, raw(name)),
  )
  [Six colors style every slide.]
  v(.5em)
  grid(
    columns: (1fr,) * 6,
    gutter: .6em,
    ..("primary", "secondary", "accent", "background", "foreground", "on-primary").map(swatch),
  )
  v(.5em)
  [Change them with `config-colors`, and read them in a slide body written as a function of `self`:]
  raw(
    block: true,
    lang: "typ",
    "#show: headway-theme.with(config-colors(primary: rgb(\"#234359\")))\n#slide(self => text(fill: self.colors.primary)[Primary])",
  )
})

== Content Blocks

#slide(self => [
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    content-block(title: [Key Result])[
      The new layout fits 20% more content on each slide.
    ],
    content-block(
      title: [Next Step],
      color: self.colors.secondary,
      title-color: self.colors.foreground,
    )[
      Try the layout on a longer presentation.
    ],
  )

  ```typ
  #slide(self => content-block(
    title: [Next Step],
    color: self.colors.secondary,
    title-color: self.colors.foreground,
  )[Try the layout on a longer presentation.])
  ```
])

== Alerts

Use an alert for #alert[short inline emphasis].

```typ
Use an alert for #alert[short inline emphasis].
```

Alerts appear in bold in the `accent` color.
To change their style, pass a function to `config-methods`:

```typc
config-methods(
  alert: (self: none, it) => text(fill: self.colors.accent, it),
)
```

= Touying Features

== Reveal in Steps

Introduce the question first.

#pause

Then reveal the answer.

#meanwhile

`#pause` hides what follows until the next step, and `#meanwhile` goes back to the first step.

For a handout with only the last step of each slide, pass #box[`config-common(handout: true)`] to the theme.

== Show and Hide

#uncover("2-")[`#uncover("2-")` shows this from the second step and keeps its space before that.]

#only(3)[`#only(3)` shows this on the third step only and takes no space otherwise.]

The answer is #alternatives[`A`][`B`][`C`], as `#alternatives` replaces one content with the next.

== Animate with Effects

The plan is #animate([fast], effects: (
  (effect: (body, self: none) => text(fill: self.colors.accent, body), subslides: "2-"),
  (effect: swap[fast and cheap], subslides: 3),
)).

`#animate` applies effects on chosen steps: a style changes the look, and a placement such as `swap` replaces the content.

```typ
#animate([fast], effects: (
  (
    effect: (body, self: none) => text(fill: self.colors.accent, body),
    subslides: "2-",
  ),
  (effect: swap[fast and cheap], subslides: 3),
))
```

== Lists Item by Item

#item-by-item[
  - `#item-by-item` reveals a list one item at a time.
  - Each top-level item appears on its own step.
    - Nested items appear together with their parent.
  - The next item follows on the next step.
]

== Equations

Steps also work inside an equation:

$
  (a + b)^2 & = (a + b)(a + b) \
     #pause & = a^2 + a b + b a + b^2 \
     #pause & = a^2 + 2 a b + b^2
$

== Columns

#slide(composer: (1fr, 1fr))[
  Pass several bodies to `slide`, and set `composer` to place them in columns.
][
  ```typ
  #slide(composer: (1fr, 1fr))[
    Left column
  ][
    Right column
  ]
  ```
]

== Diagrams with CeTZ

#slide(self => {
  [CeTZ drawings step through `(pause,)` and can use the theme colors:]
  align(center, cetz-canvas({
    import cetz.draw: *
    let stage(pos, name, label, fill, text-fill: self.colors.on-primary) = {
      rect(
        (pos, 0),
        (rel: (4, 1.6)),
        name: name,
        radius: .2,
        fill: fill,
        stroke: none,
      )
      content(name, text(fill: text-fill, weight: "bold", label))
    }
    stage(0, "draft", [Draft], self.colors.secondary, text-fill: self.colors.foreground)
    (pause,)
    line(
      "draft.east",
      (rel: (1.5, 0)),
      mark: (end: ">", fill: self.colors.foreground),
      stroke: 2pt + self.colors.foreground,
    )
    stage(5.5, "review", [Review], self.colors.primary)
    (pause,)
    line(
      "review.east",
      (rel: (1.5, 0)),
      mark: (end: ">", fill: self.colors.foreground),
      stroke: 2pt + self.colors.foreground,
    )
    stage(11, "present", [Present], self.colors.accent)
  }))
  [Wrap the CeTZ canvas once to enable the steps:]
  raw(block: true, lang: "typ", "#import \"@preview/cetz:0.5.3\"\n#let cetz-canvas = touying-reduce.with(cetz)")
})

== Speaker Notes

Write notes for the speaker with `#speaker-note`.

#speaker-note[
  Mention that the notes stay out of the slides by default.
]

```typ
#speaker-note[Mention the demo.]
```

To show them on a second screen, pass this to the theme:

```typc
config-common(show-notes-on-second-screen: right)
```

#show: appendix

= Appendix

== Backup Slide

Slides after `#show: appendix` are left out of the total in the footer.
