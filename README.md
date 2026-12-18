# Touying Headway

[![Typst Version](https://img.shields.io/badge/typst-0.12%20%7C%200.13%20%7C%200.14%20%7C%200.15-239DAD.svg?style=flat&logo=typst&logoColor=white)](https://typst.app/)
[![styled with typstyle](https://img.shields.io/badge/styled_with-typstyle-024a51.svg?style=flat)](https://github.com/typstyle-rs/typstyle)
[![prek](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/j178/prek/master/docs/assets/badge-v0.json)](https://github.com/j178/prek)

Headway is a clean, configurable slide theme for [Touying](https://touying-typ.github.io/).
Use Headway for short or long presentations, from brief project updates to full lectures and research talks.

## Getting started

Compile the [example presentation](examples/main.typ) from the repository root.

```sh
typst compile --root=. examples/main.typ
```

To start your own deck, create a Typst file at the repository root and import `lib.typ`.

```typ
#import "lib.typ": *

#show: headway-theme.with(
  config-info(title: [Project Update], author: [Sample Author]),
)

#title-slide()

= Project Overview

== Highlights

Summarize the latest results here.
```

## Slide layout

Regular slides place the title and an optional logo in the header, with a footer at the bottom.
A thin line below the header separates it from the body and shows progress through the deck.
Set `progress-bar: false` to hide the line.

Both section options default to `true` and can be set independently in `headway-theme.with`.

- `section-header` shows the section name above the slide title.
- `section-divider` inserts a divider slide at the start of each section.

For a short talk, set both to `false` for a compact header and a continuous deck.
For longer presentations, section names and dividers help the audience follow the structure.

The footer shows the slide number and can also display the presentation title and date.
Set `short-title` or `short-date` in `config-info` to use shorter versions in the footer.
Use `columns`, `left`, `center`, and `right` in the `footer` dictionary to customize the footer.
For example, `footer: (center: none)` hides the center content.

Use `aspect-ratio` to choose the slide proportions, and `font` and `font-size` to set the typeface and base size.

## Branding

Use `config-colors` to change the palette.

- `primary` sets the color of the section band, footer, and filled part of the progress line.
- `secondary` supplies the base color for the unfilled part of the progress line.
- `accent` colors alerts.
- `background` sets the background color for the cover and regular slides.
- `foreground` sets the main text color.
- `on-primary` sets the text color on the section band and footer and in `content-block` titles that use `primary`.
- `block-body-foreground` sets the body text color inside `content-block` and defaults to black.

Block titles use white by default when the block uses a color other than `primary`.
Use `content-block(title-color: ...)` to override the title color.
Use `#set text(fill: ...)` inside a block to override its body text color.

Use `logo: (main: image("logo.svg"))` to show a logo on the cover, slide headers, and section dividers.
The `section-header` key in `logo` defaults to `main` and controls the logo in the section name band.
The `section-divider` key in `logo` defaults to `section-header` and controls the logo on dividers.
Set either override to `none` to hide the logo there.
Logos scale down to fit within `1.7em` in height and one third of the slide width.

Section dividers use `primary` for the background and `on-primary` for text by default.
Use `section-divider-background` to set the fill and `section-divider-foreground` to set the text color.
For example, pass `section-divider-background: gradient.linear(navy, teal, angle: 45deg)` for a gradient fill.
