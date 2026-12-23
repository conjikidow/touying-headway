#import "deps.typ": *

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
// - title (content or none): The title of the block. Default is `none`.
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
