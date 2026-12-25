#import "../../lib.typ": *
#import "@preview/cetz:0.5.3"

#let cetz-canvas = touying-reduce.with(cetz)

#let background = rgb("#17132a")
#let muted = rgb("#a59fbf")

#show: headway-theme.with(
  logo: (main: text(size: 1.2em, weight: "bold")[Project Office]),
  section-title-band: false,
  footer: (
    columns: (20%, 1fr, 20%),
    left: [Internal],
    background: none,
    foreground: muted,
  ),
  section-divider: false,
  config-colors(
    primary: rgb("#a78bfa"),
    secondary: rgb("#4a3f73"),
    accent: rgb("#fb923c"),
    background: background,
    foreground: rgb("#ece8f7"),
    on-primary: background,
  ),
  config-info(
    title: [Sample Project: Quarterly Update],
    short-title: [Sample Project],
    subtitle: [An Example Update with Fictional Content],
    author: [Project Team],
    date: datetime(year: 2026, month: 10, day: 8),
    institution: [Project Office],
  ),
)

#title-slide()

= Highlights

== At a Glance

#slide(self => {
  let tile(value, label) = stack(
    spacing: .6em,
    text(size: 2em, weight: "bold", fill: self.colors.primary, value),
    text(size: .8em, label),
  )
  v(1fr)
  // Cells in a row share their height, and top alignment keeps the values level.
  grid(
    columns: (1fr,) * 4,
    gutter: 1em,
    inset: 1em,
    fill: self.colors.secondary.darken(40%),
    align: center + top,
    tile[3 of 4][Milestones reached],
    tile[3][Releases in Q3],
    tile[−18%][Support tickets vs. Q2],
    tile[5 of 6][Teams onboarded],
  )
  v(1fr)
  grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    content-block(title: [Went Well])[
      - The launch opened to all teams in September.
      - Fewer support tickets after the new help pages.
    ],
    content-block(title: [Needs Attention], color: self.colors.accent, title-color: background)[
      - The data pipeline waits for a storage upgrade.
      - One team is not yet onboarded.
    ],
  )
  v(1fr)
})

== Milestones

#slide(self => {
  v(1fr)
  align(center, cetz-canvas(length: 1.15cm, {
    import cetz.draw: *
    let milestone(x, label, date, note, done: true) = {
      circle(
        (x, 0),
        radius: .35,
        fill: if done { self.colors.primary } else { self.colors.background },
        stroke: 2pt + self.colors.primary,
      )
      // Fixed text edges keep the labels on common baselines despite descenders.
      let tight(..args) = text(top-edge: "cap-height", bottom-edge: "baseline", ..args)
      content((x, .7), anchor: "south", tight(weight: "bold", label))
      content((x, -.7), anchor: "north", tight(size: .7em, date))
      content((x, -1.4), anchor: "north", tight(size: .7em, fill: muted, note))
    }
    line((-1, 0), (19, 0), stroke: 3pt + self.colors.secondary.lighten(40%))
    milestone(0, [Kickoff], [March], [Scope agreed])
    (pause,)
    milestone(6, [Beta], [June], [Pilot with two teams])
    (pause,)
    milestone(12, [Launch], [September], [Open to all teams])
    (pause,)
    milestone(18, [Scale-up], [January], [Twice the load], done: false)
  }))
  v(1fr)
})

= Progress

== Workstream Status

#slide(self => {
  let done = self.colors.primary
  let on-track = rgb("#4ade80")
  let at-risk = self.colors.accent
  let status(color, label) = [#box(circle(radius: .3em, fill: color), baseline: -.1em) #label]
  let progress(ratio, color) = box(width: 4em, height: .6em, fill: self.colors.secondary, baseline: -.1em, box(
    width: ratio * 100%,
    height: 100%,
    fill: color,
  ))
  v(1fr)
  table(
    columns: (auto, auto, auto, 1fr),
    table.header([Workstream], [Status], [Progress], [Note]),
    [Platform], status(done)[Done], progress(1, done), [Migration finished in September.],
    [Mobile app], status(on-track)[On track], progress(.7, on-track), [Next release planned for January.],
    [Data pipeline], status(at-risk)[At risk], progress(.4, at-risk), [Waiting for a storage upgrade.],
    [Support tools], status(on-track)[On track], progress(.6, on-track), [New dashboard in testing.],
  )
  v(1fr)
  let count(value, color, label) = stack(
    spacing: .4em,
    text(size: 1.6em, weight: "bold", fill: color, value),
    text(size: .8em, label),
  )
  grid(
    columns: (1fr,) * 3,
    gutter: 1em,
    inset: .8em,
    fill: self.colors.secondary.darken(40%),
    align: center,
    count([1], done)[Done], count([2], on-track)[On track], count([1], at-risk)[At risk],
  )
  v(1fr)
})

== Budget

#slide(self => {
  let planned = (40, 55, 60, 70)
  let actual = (38, 58, 57)
  let quarters = ("Q1", "Q2", "Q3", "Q4")
  // Outlined planned bars stay distinct from the filled actual bars without relying on hue.
  let planned-style = (fill: none, stroke: 1.5pt + muted)
  let actual-style = (fill: self.colors.primary, stroke: none)
  v(1fr)
  align(center, cetz-canvas({
    import cetz.draw: *
    let scale = .1
    let bar(x, value, style) = {
      rect((x, 0), (rel: (1.4, value * scale)), ..style)
      content((x + .7, value * scale), anchor: "south", padding: .15, text(size: .6em, str(value)))
    }
    let legend(y, style, label) = {
      rect((0, y), (rel: (.5, .5)), ..style)
      content((.7, y + .25), anchor: "west", text(size: .7em, label))
    }
    line((0, 0), (17, 0), stroke: 1pt + self.colors.foreground)
    for (i, q) in quarters.enumerate() {
      let x = i * 4.2 + .6
      bar(x, planned.at(i), planned-style)
      content((x + 1.5, -.6), q)
    }
    legend(7.6, planned-style, [Planned])
    (pause,)
    for i in range(actual.len()) {
      bar(i * 4.2 + 2.2, actual.at(i), actual-style)
    }
    legend(6.8, actual-style, [Actual])
  }))
  // The steps of the canvas carry over to what follows, so go back to the first one.
  meanwhile
  align(center, text(size: .6em, fill: muted)[
    Spending per quarter in thousands.
  ])
  v(1fr)
})

= This Quarter

== Priorities and Decisions

#slide(self => {
  let priority(number, body, due) = stack(
    spacing: .6em,
    text(size: 1.6em, weight: "bold", fill: self.colors.primary, number),
    body,
    text(size: .7em, fill: muted)[Due #due],
  )
  v(1fr)
  grid(
    columns: (1fr,) * 3,
    gutter: 1em,
    inset: 1em,
    fill: self.colors.secondary.darken(40%),
    priority[1][Finish the storage upgrade for the data pipeline.][December],
    priority[2][Prepare the January release of the mobile app.][November],
    priority[3][Roll out the support dashboard to every team.][December],
  )
  v(1fr)
  content-block(title: [Decisions Needed])[
    - Approve the hardware order by #alert[October 15].
    - Choose the rollout order for the support dashboard.
  ]
  v(1fr)
})

== Risks and Mitigations

#slide(self => {
  let pair(risk, mitigation) = grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    content-block(title: [Risk], color: self.colors.accent, title-color: background, risk),
    content-block(title: [Mitigation], mitigation),
  )
  v(1fr)
  pair(
    [The storage upgrade slips, and the data pipeline misses its date.],
    [Order the hardware now, and keep the current storage as a fallback.],
  )
  v(1fr)
  pair(
    [Teams adopt the support dashboard slowly.],
    [Name one contact per team, and hold a short training session.],
  )
  v(1fr)
})

#show: appendix

= Appendix

== Budget Details

#v(1fr)

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    align: (left, right, right, right),
    table.header([Quarter], [Planned], [Actual], [Difference]),
    [Q1], [40], [38], [−2],
    [Q2], [55], [58], [+3],
    [Q3], [60], [57], [−3],
    [Q4], [70], [], [],
    table.hline(stroke: .5pt),
    [Q1–Q3 total], [155], [153], [−2],
  ),
  caption: [Spending per quarter in thousands.],
)

#v(1fr)

The Q4 actual follows in the next update, once the quarter closes.

#v(1fr)
