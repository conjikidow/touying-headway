#import "../../lib.typ": config-colors

// A monochrome palette keeps the logos as the only colored elements on each slide.
#let monochrome = config-colors(
  primary: luma(64),
  secondary: luma(160),
  accent: black,
  background: white,
  foreground: black,
  on-primary: white,
)

// Solid rectangles stand in for logos, so the placement and the scaled size of each logo can be measured.
#let mark(width, height, fill) = rect(width: width, height: height, fill: fill, stroke: none)

// A logo larger than the slot in height, as typical logos are, so it scales down to fill the slot height.
#let standard-mark(fill) = mark(200pt, 100pt, fill)

#let main-fill = red
#let section-title-band-fill = green
#let section-divider-fill = blue
