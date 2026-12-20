#import "../lib.typ": config-colors

// Tests other than the color tests use this fixed palette, so a change to the default colors does not affect them.
// Being monochrome, it also leaves color to the elements under test, such as logos, so they stand out.
#let monochrome = config-colors(
  primary: luma(64),
  secondary: luma(160),
  accent: luma(96),
  background: white,
  foreground: black,
  on-primary: white,
)
