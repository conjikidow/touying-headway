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
  config-info(
    title: [Project Update],
    author: [Sample Author],
  ),
)

#title-slide()

= Project Overview

== Highlights

Summarize the latest results here.
```

## Configuration

Pass theme options as named arguments to `headway-theme.with(...)`.
Pass `config-colors(...)` and `config-info(...)` as positional arguments in the same call.
**Paint** means a Typst color, gradient, or tiling.

```typ
#show: headway-theme.with(
  logo: (
    main: image("institution-logo.svg"),
    section-header: image("institution-logo-white.svg"),
  ),
  section-divider-background: gradient.linear(navy, teal, angle: 45deg),
  section-divider-foreground: white,
  footer: (
    columns: (24%, 1fr, 18%),
    left: [Quarterly review],
    center: self => self.info.author,
  ),
  aspect-ratio: "4-3",
  font-size: 22pt,
  config-colors(
    primary: rgb("#234359"),
    secondary: rgb("#4e809b"),
    accent: rgb("#973d5f"),
  ),
  config-info(
    title: [Project Update],
    author: [Sample Author],
    institution: [Sample Institution],
    date: datetime.today(),
  ),
)
```

### Theme options

- `logo`: [Dictionary] Logos by placement (defaults listed below).
  - `main`: [Content or `none`] Logo on the cover and in regular slide headers (default: `none`).
  - `section-header`: [Content, `none`, or `auto`] Section band logo (default: `auto`, which inherits `main`).
  - `section-divider`: [Content, `none`, or `auto`] Divider logo (default: `auto`, which inherits `section-header`).
- `section-divider-background`: [Paint, `none`, or `auto`] Divider fill (default: `auto`, which uses `primary`).
- `section-divider-foreground`: [Paint or `auto`] Divider text fill (default: `auto`, which uses `on-primary`).
- `footer`: [Dictionary] Footer layout and content (defaults listed below).
  - `columns`: [Array of widths] Widths of the left, center, and right columns (default: `(18%, 1fr, 18%)`).
  - `left`: [Content, function, or `none`] Left column content (default: `short-date` if set, otherwise `date`).
  - `center`: [Content, function, or `none`] Center column content (default: `short-title` if set, otherwise `title`).
  - `right`: [Content, function, or `none`] Right column content (default: current / total slide count).
- `font`: [String, array, or `none`] Font families (default: `none`, which keeps the current font).
- `aspect-ratio`: [String] Slide proportions in `"W-H"` format (default: `"16-9"`).
- `language`: [String] Typst text language (default: `"en"`).
- `font-size`: [Length] Base text size (default: `24pt`).
- `progress-bar`: [Boolean] Show the progress line below the header (default: `true`).
- `section-header`: [Boolean] Show the section name above the slide title (default: `true`).
- `section-divider`: [Boolean] Insert a slide at the start of each section (default: `true`).

For example, `logo: (main: image("logo.svg"))` supplies a logo for all placements.
Use `none` to hide a logo at a placement.
Logos scale down to fit within `1.7em` in height and one third of the slide width.

For a gradient divider background, pass `section-divider-background: gradient.linear(navy, teal, angle: 45deg)`.

Footer functions receive the Touying slide configuration as `self`.
For example, `footer: (center: self => self.info.author)` displays the author in the center column.
Use `footer: (center: none)` to hide the center content and keep the other defaults.

For a compact header and a continuous deck, set both `section-header` and `section-divider` to `false`.

### Colors

Pass these fields to `config-colors(...)`.

- `primary`: [Color] Section band, footer, and filled progress line (default: `rgb("#263c50")`).
- `secondary`: [Color] Base color of the unfilled progress line (default: `rgb("#6d98b3")`).
- `accent`: [Paint] Alert text (default: `rgb("#a33732")`).
- `background`: [Paint or `none`] Cover and regular slide backgrounds (default: `white`).
- `foreground`: [Paint] Main text (default: `rgb("#18232e")`).
- `on-primary`: [Paint] Section band and footer text, and block titles on `primary` (default: `white`).
- `block-body-foreground`: [Paint] Block body text (default: `black`).

### Presentation information

Pass these fields to Touying's [`config-info(...)`](https://touying-typ.github.io/docs/reference/configs/config-info).

- `title`: [Content or `none`] Presentation title (default: `none`).
- `subtitle`: [Content or `none`] Subtitle on the cover (default: `none`).
- `author`: [Content or `none`] Author on the cover (default: `none`).
- `institution`: [Content or `none`] Institution on the cover (default: `none`).
- `contact`: [Content or `none`] Contact information on the cover (default: `none`).
- `date`: [Datetime, content, or `none`] Presentation date (default: `none`).
- `short-title`: [Content or `auto`] Title in the default footer (default: `auto`, which uses `title`).
- `short-date`: [Content or `auto`] Date in the default footer (uses `date` when omitted or set to `auto`).

## Slide content

### Content blocks

- `title`: [Content or `none`] Optional block heading (default: `none`).
- `color`: [Color or `auto`] Base color for the block (default: `auto`, which uses `primary`).
- `title-color`: [Paint or `auto`] Heading fill (default: `auto`, which uses `on-primary` on `primary`, otherwise `white`).
- Body: [Content] Block contents (required positional argument).

```typ
#content-block(title: [Key result])[
  The prototype reduced processing time by 20%.
]
```

```typ
#content-block(
  title: [Next step],
  color: rgb("#cbe3d4"),
  title-color: rgb("#234535"),
)[
  Run the same benchmark on a larger dataset.
]
```

### Alerts

Use `#alert[Important point]` to highlight inline text.
Alerts use the `accent` color from `config-colors(...)`.
