#import "deps.typ": *

// Shows the first line that fits, or shrinks the last one, keeping its height so the rows below stay in place.
#let _fit-line(..lines) = layout(size => {
  for line in lines.pos() {
    if measure(line).width <= size.width { return line }
  }
  let body = lines.pos().last()
  if size.width <= 0pt { return body }
  let natural = measure(body)
  box(height: natural.height, align(horizon, scale(
    size.width / natural.width * 100%,
    reflow: true,
    box(width: natural.width, body),
  )))
})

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

#let _assert-known-keys(name, given, known-keys) = {
  for key in given.keys() {
    assert(
      key in known-keys,
      message: "unknown " + name + " key: " + key + " (expected one of: " + known-keys.join(", ") + ")",
    )
  }
}

#let _background-tint(self, base, contrast: 1) = {
  let background = if type(self.colors.background) == color { self.colors.background } else { white }
  let lightness(c) = oklch(c).components().first() / 100%
  // Step away from the background, more on darker ones, but at most halfway to the base.
  let step = contrast * (0.06 + (1 - lightness(background)) * 0.12)
  let distance = calc.abs(lightness(base) - lightness(background))
  let ratio = if distance == 0 { 0.5 } else { calc.min(0.5, step / distance) }
  color.mix((base, ratio * 100%), (background, (1 - ratio) * 100%), space: oklab)
}

#let _foreground-rules(foreground, body) = {
  set text(fill: foreground)
  show heading: set text(fill: foreground)
  set table(stroke: (x, y) => (
    left: 0pt,
    right: 0pt,
    top: if y == 0 {
      2pt + foreground
    } else if y == 1 {
      1pt + foreground
    } else {
      0pt
    },
    bottom: 2pt + foreground,
  ))
  set table.hline(stroke: 1pt + foreground)
  set table.vline(stroke: 1pt + foreground)
  body
}
