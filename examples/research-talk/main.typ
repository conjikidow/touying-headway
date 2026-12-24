#import "../../lib.typ": *
#import "@preview/cetz:0.5.3"

#let cetz-canvas = touying-reduce.with(cetz)

#show: headway-theme.with(
  logo: (
    main: [#box(image("logo.svg", height: 1em), baseline: 15%) *Research Group*],
    section-title-band: [#box(image("logo-white.svg", height: 1em), baseline: 15%) *Research Group*],
  ),
  footer: (
    columns: (24%, 1fr, 24%),
    left: footer-author,
  ),
  font: "New Computer Modern",
  aspect-ratio: "4-3",
  font-size: 22pt,
  section-divider: false,
  config-colors(
    primary: rgb("#2d4a3e"),
    secondary: rgb("#9fbfae"),
    accent: rgb("#b5532b"),
  ),
  config-info(
    title: [Adaptive Damping for Iterative Solvers],
    subtitle: [An Example Talk with Fictional Content],
    short-title: [Adaptive Damping],
    author: [Sample Author#super[1] #h(1em) Example Writer#super[2]],
    short-author: [S. Author et al.],
    institution: [#super[1]Research Group #h(1em) #super[2]Example University],
    date: datetime(year: 2027, month: 3, day: 10),
  ),
)

#let muted = luma(40%)

#set math.equation(numbering: "(1)")
#show figure.caption: set text(fill: muted)

// Break the title by meaning only on this slide, and keep it on one line in the PDF metadata.
#title-slide(title: [Adaptive Damping \ for Iterative Solvers])

= Motivation

== Fixed Damping Can Stall on Stiff Problems

#slide(self => {
  [
    - Iterative solvers update an estimate step by step.
    - A fixed damping factor is simple, but it can stall on stiff problems @author2024stall.
    - Tuning the factor by hand does not carry over to new problems.
  ]
  v(1fr)
  grid(
    columns: (3fr, 2fr),
    gutter: 1em,
    align: horizon,
    figure(
      cetz.canvas(length: 1.5cm, {
        import cetz.draw: *
        let tilt = 20deg
        let turn((x, y)) = (x * calc.cos(tilt) - y * calc.sin(tilt), x * calc.sin(tilt) + y * calc.cos(tilt))
        group({
          rotate(tilt)
          for s in (1, .75, .5, .25) {
            circle((0, 0), radius: (4.5 * s, 1.2 * s), stroke: .8pt + self.colors.secondary)
          }
        })
        // Each step crosses the narrow valley while creeping along it.
        let points = range(10).map(k => {
          let x = -3.6 * calc.pow(.8, k)
          turn((x, .65 * calc.pow(-.85, k)))
        })
        line(..points, stroke: 1.5pt + self.colors.accent)
        for pt in points { circle(pt, radius: .1, fill: self.colors.accent, stroke: none) }
        circle((0, 0), radius: .15, fill: self.colors.primary, stroke: none)
      }),
      caption: [Fixed steps zigzag across elongated level sets.],
    ),
    [
      #pause
      #content-block(title: [Question])[
        Can the solver pick a good damping factor at every step on its own?
      ]
    ],
  )
  v(1fr)
})

== Where Stiff Systems Appear

#slide(self => {
  let kappa-bar(exponent) = box(width: exponent * .7em, height: .6em, fill: self.colors.secondary, baseline: -.1em)
  figure(
    table(
      columns: (auto, auto, 1fr),
      align: (left, right, left),
      table.header([Source], [Typical size], [Condition number]),
      [Diffusion, smooth coefficients], [$10^4$–$10^5$], [#kappa-bar(5) $10^5$],
      [Diffusion, jumping coefficients], [$10^4$–$10^6$], [#kappa-bar(6) $10^6$],
      [Structural models], [$10^3$–$10^5$], [#kappa-bar(4) $10^4$],
      [Graph problems], [$10^3$–$10^4$], [#kappa-bar(3) $10^3$],
    ),
    caption: [Rough ranges in the sample workloads.],
  )
  v(1fr)
  grid(
    columns: (3fr, 2fr),
    gutter: 1em,
    align: horizon,
    figure(
      cetz.canvas(length: 1cm, {
        import cetz.draw: *
        let (w, h) = (11, 5)
        // Piecewise constant coefficient over the domain, as an exponent of ten.
        let pieces = ((0, 2, 0), (2, 4.5, 6), (4.5, 6, 0), (6, 8.5, 3), (8.5, 11, 0))
        set-style(stroke: (paint: self.colors.foreground, thickness: 1pt))
        line((0, 0), (w, 0))
        line((0, 0), (0, h))
        for e in range(0, 7, step: 3) {
          line((0, e / 6 * (h - .5)), (rel: (-.15, 0)))
          content((-.8, e / 6 * (h - .5)), text(size: .6em, $10^#e$))
        }
        for (a, b, e) in pieces {
          rect((a, 0), (b, e / 6 * (h - .5) + .05), fill: self.colors.secondary, stroke: none)
          line((a, e / 6 * (h - .5)), (b, e / 6 * (h - .5)), stroke: 2pt + self.colors.primary)
        }
        content((w / 2, -.6), text(size: .7em)[Position])
      }),
      caption: [A jumping coefficient over the domain.],
    ),
    content-block(title: [Takeaway])[
      The larger the condition number, the more a fixed damping factor slows down.
    ],
  )
  v(1fr)
})

== Problem Setting

#slide(self => {
  set math.equation(numbering: none)
  [
    We solve $A x = b$, with $A$ symmetric positive definite, by a damped residual iteration:

    $ x_(k+1) = x_k + omega_k r_k, quad r_k = b - A x_k $

    - A fixed $omega$ converges only for $0 < omega < 2 slash lambda_max$.
    - In the worst case, each step with the best fixed $omega$ multiplies the residual norm by about $(kappa - 1) / (kappa + 1)$.
  ]
  v(1fr)
  grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    figure(
      cetz.canvas(length: .9cm, {
        import cetz.draw: *
        let w = 10
        let x(e) = (e + 3) / 3 * w
        line((0, 0), (w, 0), stroke: 1pt + self.colors.foreground)
        for e in range(-3, 1) {
          line((x(e), 0), (x(e), -.15), stroke: 1pt + self.colors.foreground)
          content((x(e), -.6), text(size: .6em, $10^#e$))
        }
        let exponents = (-3, -2.6, -2.1, -1.7, -1.5, -1.2, -1, -.8, -.6, -.5, -.35, -.2, -.1, 0)
        for (i, e) in exponents.enumerate() {
          circle((x(e), .5 + calc.rem(i, 3) * .5), radius: .16, fill: self.colors.primary, stroke: none)
        }
        line(
          (x(-3), 2.6),
          (x(0), 2.6),
          mark: (start: ">", end: ">", fill: self.colors.accent),
          stroke: 1pt + self.colors.accent,
        )
        content((x(-3), 2.6), anchor: "south-west", padding: .2, text(size: .7em, $lambda_min$))
        content((x(0), 2.6), anchor: "south-east", padding: .2, text(size: .7em, $lambda_max$))
        content((x(-1.5), 2.6), anchor: "south", padding: .2, text(
          size: .7em,
          fill: self.colors.accent,
          $kappa = 10^3$,
        ))
      }),
      caption: [Eigenvalues of Problem D.],
    ),
    figure(
      cetz.canvas(length: .9cm, {
        import cetz.draw: *
        let (w, h) = (10, 3.2)
        // Exponent of the condition number on the horizontal axis, rate on the vertical one.
        let pt(e, rate) = ((e - 1) / 5 * w, (rate - .8) / .2 * h)
        let rate(e) = (calc.pow(10, e) - 1) / (calc.pow(10, e) + 1)
        set-style(stroke: (paint: self.colors.foreground, thickness: 1pt))
        line((0, 0), (w, 0))
        line((0, 0), (0, h + .3))
        for e in range(1, 7) {
          line(pt(e, .8), (rel: (0, -.15)))
          content(((e - 1) / 5 * w, -.6), text(size: .6em, $10^#e$))
        }
        for r in (.8, .9, 1) {
          line(pt(1, r), (rel: (-.15, 0)))
          content((-.7, (r - .8) / .2 * h), text(size: .6em, str(r)))
        }
        line(..range(0, 51).map(i => pt(1 + i / 10, rate(1 + i / 10))), stroke: 2pt + self.colors.accent)
        content((w / 2, -1.2), text(size: .7em, $kappa$))
      }),
      caption: [Best rate per step $(kappa - 1) / (kappa + 1)$.],
    ),
  )
  v(1fr)
})

= Method

== Choosing the Damping Factor

#slide(
  composer: (1fr, 1fr),
  [
    Pick $omega_k$ so that the next residual is as small as possible @writer2025adaptive:

    $ omega_k = (chevron.l r_k, A r_k chevron.r) / (chevron.l A r_k, A r_k chevron.r) $ <step>

    #pause

    - Two inner products per step, no tuning.
    - @step reduces to a fixed factor when $A$ is a multiple of the identity.

    #content-block(title: [Intuition])[
      Each step removes the part of $r_k$ that lies along $A r_k$.
    ]
  ],
  // The pause in the first column also applies here, so show the figure from the first step.
  self => (
    meanwhile
      + figure(
        cetz.canvas(length: 1.35cm, {
          import cetz.draw: *
          let p = (6, 3)
          let d = (1.3, 2.6)
          let t = (p.at(0) * d.at(0) + p.at(1) * d.at(1)) / (d.at(0) * d.at(0) + d.at(1) * d.at(1))
          let f = (p.at(0) - t * d.at(0), p.at(1) - t * d.at(1))
          let arrow(from, to, paint) = line(from, to, mark: (end: ">", fill: paint), stroke: 1.5pt + paint)
          line(
            (p.at(0) + .5 * d.at(0), p.at(1) + .5 * d.at(1)),
            (f.at(0) - .4 * d.at(0), f.at(1) - .4 * d.at(1)),
            stroke: (paint: self.colors.secondary, dash: "dashed"),
          )
          arrow((0, 0), p, self.colors.foreground)
          arrow(p, f, self.colors.accent)
          arrow((0, 0), f, self.colors.primary)
          content(p, anchor: "west", padding: .2, $r_k$)
          content(f, anchor: "east", padding: .2, text(fill: self.colors.primary, $r_(k+1)$))
          content(
            ((p.at(0) + f.at(0)) / 2, (p.at(1) + f.at(1)) / 2),
            anchor: "west",
            padding: .3,
            text(fill: self.colors.accent, $-omega_k A r_k$),
          )
          circle((0, 0), radius: .1, fill: self.colors.foreground, stroke: none)
        }),
        caption: [The new residual is orthogonal to $A r_k$.],
      )
  ),
)

== Algorithm Overview

#slide(self => {
  v(1fr)
  align(center, cetz-canvas({
    import cetz.draw: *
    let node(pos, name, label, fill) = {
      rect(pos, (rel: (6.5, 1.6)), name: name, radius: .2, fill: fill, stroke: none)
      content(name, text(fill: self.colors.on-primary, label))
    }
    let arrow(..points) = line(
      ..points,
      mark: (end: ">", scale: 1.5),
      stroke: 1.5pt + self.colors.foreground,
    )
    node((0, 5), "residual", [Residual $r_k$], self.colors.primary)
    (pause,)
    node((8.5, 5), "check", [Converged?], self.colors.accent)
    arrow("residual.east", "check.west")
    arrow("check.east", (rel: (2.5, 0)))
    content((18, 5.8), anchor: "west", padding: .2, [Stop])
    content((16.25, 5.8), anchor: "south", padding: .3, text(size: .8em)[Yes])
    (pause,)
    node((0, 2.5), "damping", [Choose $omega_k$], self.colors.primary)
    arrow("check.south", ("check.south", "|-", "damping.east"), "damping.east")
    content((11.75, 3.9), anchor: "west", padding: .2, text(size: .8em)[No])
    (pause,)
    node((0, 0), "update", [Update $x$ and $r$], self.colors.primary)
    arrow("damping.south", "update.north")
    arrow("update.west", (-1, .8), (-1, 5.8), "residual.west")
  }))
  // The steps of the canvas carry over to what follows, so go back to the first one.
  meanwhile
  v(1fr)
  let stat(value, label) = stack(
    spacing: .4em,
    text(size: 1.6em, weight: "bold", fill: self.colors.primary, value),
    text(size: .7em, label),
  )
  grid(
    columns: (1fr,) * 3,
    gutter: 1em,
    inset: .8em,
    fill: self.colors.secondary.lighten(70%),
    align: center + top,
    stat[1][matrix-vector product per step], stat[2][inner products per step], stat[0][parameters to tune],
  )
})

== Implementation

```python
def adaptive_damping(A, b, x, tol=1e-8, max_iter=5000):
    r = b - A @ x
    target = tol * norm(b)
    for k in range(max_iter):
        if norm(r) <= target:
            break
        Ar = A @ r
        omega = (r @ Ar) / (Ar @ Ar)
        x = x + omega * r
        r = r - omega * Ar
    return x
```

#v(1fr)

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: horizon,
  figure(
    table(
      columns: 2,
      align: (left, right),
      table.header([Operation], [Per step]),
      [Matrix-vector product], [1],
      [Inner products], [2],
      [Norm], [1],
      [Vector updates], [2],
    ),
    caption: [Work per step.],
  ),
  content-block(title: [Note])[
    Updating $r$ from $A r$ saves a second matrix-vector product per step.
  ],
)

#v(1fr)

= Results

== Test Problems

#slide(self => {
  figure(
    table(
      columns: (auto, auto, auto, 1fr),
      align: (left, right, right, left),
      table.header([Problem], [Size], [$kappa$], [Structure]),
      [Problem A], [40,000], [$10^5$], [Diffusion in two dimensions],
      [Problem B], [12,000], [$10^4$], [Structural model],
      [Problem C], [90,000], [$10^6$], [Diffusion with jumping coefficients],
      [Problem D], [5,000], [$10^3$], [Graph problem],
    ),
    caption: [Test problems.],
  )
  let pattern(nonzero) = cetz.canvas(length: .22cm, {
    import cetz.draw: *
    let n = 16
    rect((0, 0), (n, n), stroke: .5pt + self.colors.foreground)
    for i in range(n) {
      for j in range(n) {
        if nonzero(i, j) {
          rect((j, n - i - 1), (rel: (1, 1)), fill: self.colors.primary, stroke: none)
        }
      }
    }
  })
  let patterns = (
    ([A], (i, j) => calc.abs(i - j) <= 1 or calc.abs(i - j) == 4),
    ([B], (i, j) => calc.quo(i, 4) == calc.quo(j, 4)),
    ([C], (i, j) => calc.abs(i - j) <= 2),
    ([D], (i, j) => i == j or calc.rem(i * 7 + j * 7 + i * j, 11) == 0),
  )
  v(1fr)
  figure(
    grid(
      columns: (1fr,) * 4,
      align: center,
      ..patterns.map(((name, nonzero)) => stack(spacing: .4em, pattern(nonzero), text(size: .7em, name))),
    ),
    caption: [Nonzero patterns, sketched on a coarse grid.],
  )
  v(1fr)
  [All runs start from $x_0 = 0$ and stop at a relative residual of $10^(-8)$, or after 5,000 iterations.]
  v(1fr)
})

== Convergence

#slide(self => {
  // k counts tens of iterations, so the adaptive run reaches 1e-8 at 520, as in the table.
  let fixed(k) = -k / 70
  let adaptive(k) = -8 * k / 52
  v(1fr)
  figure(
    cetz-canvas({
      import cetz.draw: *
      let (w, h) = (20, 9)
      let pt(k, y) = (k / 60 * w, (y + 8) / 8 * h)
      set-style(stroke: (paint: self.colors.foreground, thickness: 1pt))
      line((0, 0), (w, 0))
      line((0, 0), (0, h))
      for k in range(0, 61, step: 10) {
        line(pt(k, -8), (rel: (0, -.15)))
        content((k / 60 * w, -.6), text(size: .6em, str(k * 10)))
      }
      for y in range(-8, 1, step: 2) {
        line(pt(0, y), (rel: (-.15, 0)))
        content((-.9, (y + 8) / 8 * h), text(size: .6em, $10^#y$))
      }
      content((w / 2, -1.4), text(size: .7em)[Iteration])
      line(..range(0, 61).map(k => pt(k, fixed(k))), stroke: (
        paint: self.colors.accent,
        thickness: 2.5pt,
        dash: "dashed",
      ))
      content(pt(60, fixed(60)), anchor: "south-east", padding: .4, text(size: .7em)[Fixed])
      (pause,)
      line(..range(0, 53).map(k => pt(k, adaptive(k))), stroke: 2.5pt + self.colors.primary)
      content(pt(26, adaptive(26)), anchor: "north-east", padding: .3, text(size: .7em)[Adaptive])
    }),
    // The steps of the canvas carry over to what follows, so go back to the first one.
    caption: meanwhile + [Relative residual on Problem C.],
  )
  v(1fr)
})

== Damping Factor over Iterations

#slide(self => {
  // On Problem D the adaptive factor alternates between short and long steps.
  let adaptive(k) = if calc.even(k) { .15 + .1 * calc.sin(k) } else { 1.6 + .5 * calc.sin(.9 * k) }
  v(1fr)
  figure(
    cetz.canvas({
      import cetz.draw: *
      let (w, h) = (20, 8)
      let pt(k, e) = (k / 40 * w, e / 3 * h)
      set-style(stroke: (paint: self.colors.foreground, thickness: 1pt))
      line((0, 0), (w, 0))
      line((0, 0), (0, h))
      for k in range(0, 41, step: 10) {
        line(pt(k, 0), (rel: (0, -.15)))
        content((k / 40 * w, -.6), text(size: .6em, str(k)))
      }
      for e in range(0, 4) {
        line(pt(0, e), (rel: (-.15, 0)))
        content((-.9, e / 3 * h), text(size: .6em, $10^#e$))
      }
      content((w / 2, -1.4), text(size: .7em)[Iteration])
      line(pt(0, calc.log(2 / 1.001)), pt(40, calc.log(2 / 1.001)), stroke: (
        paint: self.colors.accent,
        thickness: 2pt,
        dash: "dashed",
      ))
      line(..range(0, 41).map(k => pt(k, adaptive(k))), stroke: 1pt + self.colors.secondary)
      for k in range(0, 41) {
        circle(pt(k, adaptive(k)), radius: .12, fill: self.colors.primary, stroke: none)
      }
      line(pt(1, 2.85), pt(3, 2.85), stroke: (paint: self.colors.accent, thickness: 2pt, dash: "dashed"))
      content(pt(3, 2.85), anchor: "west", padding: .2, text(size: .7em)[Best fixed $omega$])
      circle(pt(2, 2.5), radius: .12, fill: self.colors.primary, stroke: none)
      content(pt(3, 2.5), anchor: "west", padding: .2, text(size: .7em)[Adaptive $omega_k$])
    }),
    caption: [Damping factor $omega_k$ per step on Problem D.],
  )
  v(1fr)
})

== Benchmark Summary

#slide(self => {
  v(1fr)
  grid(
    columns: (3fr, 2fr),
    gutter: 1em,
    align: horizon,
    figure(
      table(
        columns: 4,
        align: (left, right, right, right),
        table.header([Problem], [Fixed], [Adaptive], [Speed-up]),
        [A], [1,240], [310], [4.0×],
        [B], [860], [295], [2.9×],
        [C], [stalled], [520], [—],
        [D], [415], [180], [2.3×],
      ),
      caption: [Iterations to a relative residual of $10^(-8)$, where stalled means not reaching it within 5,000.],
    ),
    figure(
      cetz.canvas({
        import cetz.draw: *
        let speedups = (("A", 4.0, "4.0×"), ("B", 2.9, "2.9×"), ("D", 2.3, "2.3×"))
        for (i, (name, value, label)) in speedups.enumerate() {
          let y = -i * 1.3
          content((-.4, y + .4), anchor: "east", name)
          rect((0, y), (rel: (value * 2, .8)), fill: self.colors.primary, stroke: none)
          content((value * 2, y + .4), anchor: "west", padding: .15, text(size: .7em, label))
        }
        content((-.4, -3.5), anchor: "east", [C])
        content((0, -3.5), anchor: "west", text(size: .7em, fill: self.colors.accent)[fixed stalled])
      }),
      caption: [Speed-up in iterations.],
    ),
  )
  v(1fr)
  content-block(title: [Observation])[
    Adaptive damping converged on #alert[every problem] in these runs, including the one where the fixed factor stalls.
  ]
  v(1fr)
})

== Sensitivity to the Fixed Factor

#slide(self => {
  // The best fixed factor, just below 2 / lambda_max, matches the 1,240 iterations of Problem A.
  let fixed(x) = 1240 * .99 / x
  v(1fr)
  figure(
    cetz-canvas({
      import cetz.draw: *
      let (w, h) = (16.5, 8)
      let pt(x, n) = (x * w, n / 5000 * h)
      set-style(stroke: (paint: self.colors.foreground, thickness: 1pt))
      rect(pt(1, 0), pt(1.1, 5000), fill: self.colors.accent.lighten(80%), stroke: none)
      content(pt(1.05, 2500), angle: 90deg, text(size: .7em, fill: self.colors.accent)[Unstable])
      line((0, 0), (1.1 * w, 0))
      line((0, 0), (0, h))
      for x in range(0, 11, step: 2) {
        line(pt(x / 10, 0), (rel: (0, -.15)))
        content((x / 10 * w, -.6), text(size: .6em, str(x / 10)))
      }
      for n in range(0, 5001, step: 1000) {
        line(pt(0, n), (rel: (-.15, 0)))
        content((-1, n / 5000 * h), text(size: .6em, str(n)))
      }
      content((w / 2, -1.4), text(size: .7em)[Fixed factor as a fraction of $2 slash lambda_max$])
      line(..range(25, 100).map(i => pt(i / 100, fixed(i / 100))), stroke: 2.5pt + self.colors.accent)
      content(pt(.4, fixed(.4)), anchor: "south-west", padding: .3, text(size: .7em, fill: self.colors.accent)[Fixed])
      (pause,)
      line(pt(0, 310), pt(1.1, 310), stroke: (paint: self.colors.primary, thickness: 2.5pt, dash: "dashed"))
      content(pt(.1, 310), anchor: "south-west", padding: .2, text(
        size: .7em,
        fill: self.colors.primary,
      )[Adaptive, no factor to choose])
    }),
    caption: meanwhile + [Iterations on Problem A against the fixed factor.],
  )
  v(1fr)
})

== Iterations and Conditioning

#slide(self => {
  let fixed = ((3, 415), (4, 860), (5, 1240))
  let adaptive = ((3, 180), (4, 295), (5, 310), (6, 520))
  v(1fr)
  figure(
    cetz.canvas({
      import cetz.draw: *
      let (w, h) = (18, 8)
      let pt(e, n) = ((e - 3) / 3 * w, n / 1400 * h)
      set-style(stroke: (paint: self.colors.foreground, thickness: 1pt))
      line((0, 0), (w, 0))
      line((0, 0), (0, h))
      for e in range(3, 7) {
        line(pt(e, 0), (rel: (0, -.15)))
        content(((e - 3) / 3 * w, -.6), text(size: .6em, $10^#e$))
      }
      for n in range(0, 1401, step: 350) {
        line(pt(3, n), (rel: (-.15, 0)))
        content((-1, n / 1400 * h), text(size: .6em, str(n)))
      }
      content((w / 2, -1.4), text(size: .7em)[Condition number $kappa$])
      line(..fixed.map(((e, n)) => pt(e, n)), stroke: (paint: self.colors.accent, thickness: 2pt, dash: "dashed"))
      for (e, n) in fixed { circle(pt(e, n), radius: .15, fill: self.colors.accent, stroke: none) }
      line(
        pt(5, 1240),
        pt(6, 1400),
        mark: (end: ">", fill: self.colors.accent),
        stroke: (
          paint: self.colors.accent,
          thickness: 2pt,
          dash: "dotted",
        ),
      )
      content(pt(4, 860), anchor: "south-east", padding: .3, text(size: .7em, fill: self.colors.accent)[Fixed])
      line(..adaptive.map(((e, n)) => pt(e, n)), stroke: 2pt + self.colors.primary)
      for (e, n) in adaptive { circle(pt(e, n), radius: .15, fill: self.colors.primary, stroke: none) }
      content(pt(6, 520), anchor: "south-east", padding: .3, text(size: .7em, fill: self.colors.primary)[Adaptive])
    }),
    caption: [Iterations against the condition number of Problems D, B, A, and C, where the dotted arrow marks the stall on C.],
  )
  v(1fr)
})

== Cost per Iteration

#slide(self => {
  v(1fr)
  grid(
    columns: (2fr, 3fr),
    gutter: 1em,
    align: horizon,
    figure(
      cetz.canvas({
        import cetz.draw: *
        let fixed-parts = ((4.0, self.colors.primary), (.3, self.colors.accent), (.5, self.colors.secondary))
        let adaptive-parts = ((4.0, self.colors.primary), (.9, self.colors.accent), (.5, self.colors.secondary))
        let scale = 1.6
        for (x, label, parts) in ((0, [Fixed], fixed-parts), (3, [Adaptive], adaptive-parts)) {
          let y = 0
          for (value, fill) in parts {
            rect((x, y), (rel: (2, value * scale)), fill: fill, stroke: none)
            y += value * scale
          }
          content((x + 1, y), anchor: "south", padding: .15, text(
            size: .7em,
            str(parts.map(p => p.at(0)).sum()) + " ms",
          ))
          content((x + 1, -.5), label)
        }
      }),
      caption: [Time per iteration on Problem A.],
    ),
    [
      #let swatch(fill) = box(width: .8em, height: .8em, fill: fill, baseline: .1em)
      #swatch(self.colors.primary) Matrix-vector product \
      #swatch(self.colors.accent) Inner products \
      #swatch(self.colors.secondary) Other

      #v(1em)

      Each adaptive step costs about 12% more, but on Problem A it takes 4× fewer steps:

      - Fixed: $1240 times 4.8 "ms" approx 6.0 "s"$
      - Adaptive: $310 times 5.4 "ms" approx 1.7 "s"$
    ],
  )
  v(1fr)
})

= Conclusion

== Summary and Outlook

#slide(self => {
  grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    content-block(title: [Key Result])[
      Choosing the damping factor by @step at every step removes the tuning, and it avoided stalls in every run.
    ],
    content-block(title: [Limitations], color: self.colors.accent)[
      The analysis assumes $A$ symmetric positive definite, and each step needs two more inner products.
    ],
  )
  v(1fr)
  align(center, cetz.canvas({
    import cetz.draw: *
    let steps = ([Nonlinear \ problems], [Large \ systems], [Precon- \ ditioning])
    for (i, label) in steps.enumerate() {
      let x = i * 7
      rect((x, 0), (rel: (5.5, 2.4)), radius: .2, fill: self.colors.secondary.lighten(50%), stroke: none, name: "step")
      content("step", align(center, label))
      if i < steps.len() - 1 {
        line(
          (x + 5.6, 1.2),
          (x + 6.9, 1.2),
          mark: (end: ">", fill: self.colors.foreground),
          stroke: 1.5pt + self.colors.foreground,
        )
      }
    }
    content((9.25, 2.4), anchor: "south", padding: .3, text(fill: self.colors.primary, weight: "bold")[Next Steps])
  }))
  v(1fr)
})

== References

#bibliography("refs.bib", title: none)

#show: appendix

= Appendix

== Derivation of @step

The next residual is $r_(k+1) = r_k - omega_k A r_k$, so

$
  norm(r_(k+1))^2 & = norm(r_k)^2 - 2 omega_k chevron.l r_k, A r_k chevron.r + omega_k^2 norm(A r_k)^2 \
                0 & = -2 chevron.l r_k, A r_k chevron.r + 2 omega_k norm(A r_k)^2
$

Setting the derivative in $omega_k$ to zero, as in the second line, gives @step.
The second derivative $2 norm(A r_k)^2$ is positive, so this is a minimum.
