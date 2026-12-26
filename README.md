# Touying Headway

[![Typst Version](https://img.shields.io/badge/typst-0.15-239DAD.svg?style=flat&logo=typst&logoColor=white)](https://typst.app/)
[![License](https://img.shields.io/badge/license-MIT%20AND%20MIT--0-blue.svg?style=flat)](#license)
[![styled with typstyle](https://img.shields.io/badge/styled_with-typstyle-024a51.svg?style=flat)](https://github.com/typstyle-rs/typstyle)
[![prek](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/j178/prek/master/docs/assets/badge-v0.json)](https://github.com/j178/prek)

Headway is a clean, configurable slide theme for [Touying](https://touying-typ.github.io/).
Use Headway for short or long presentations, from brief project updates to full lectures and research talks.

## Getting started

Start a new presentation from the template:

```sh
typst init @preview/touying-headway:0.1.0
```

In the web app, click _Start from template_ and choose Headway.

To use the theme in an existing document, import it and apply `headway-theme`:

```typ
#import "@preview/touying-headway:0.1.0": *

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

The [guided tour](examples/tour/main.pdf) ([source](examples/tour/main.typ)) shows the features of the theme and of Touying, slide by slide.
Two more examples show other designs:

- A [research talk](examples/research-talk/main.pdf) with the section title band ([source](examples/research-talk/main.typ)).
- A short [project update](examples/project-update/main.pdf) on a dark background, with a compact header
  ([source](examples/project-update/main.typ)).

## Configuration

Pass theme options as named arguments to `headway-theme.with(...)`.
Pass `config-colors(...)` and `config-info(...)` as positional arguments in the same call.
**Paint** means a Typst color, gradient, or tiling.

```typ no-run
#show: headway-theme.with(
  aspect-ratio: "4-3",
  font-size: 22pt,
  logo: (
    main: image("institution-logo.svg"),
    section-title-band: image("institution-logo-white.svg"),
  ),
  footer: (
    columns: (24%, 1fr, 18%),
    left: [Quarterly review],
    center: footer-author,
  ),
  section-divider-background: gradient.linear(navy, teal, angle: 45deg),
  section-divider-foreground: white,
  config-colors(
    primary: rgb("#234359"),
    secondary: rgb("#4e809b"),
    accent: rgb("#973d5f"),
  ),
  config-info(
    title: [Project Update],
    author: [Sample Author],
    date: datetime.today(),
    institution: [Sample Institution],
  ),
)
```

### Theme options

- `aspect-ratio`: [String] Slide proportions in `"W-H"` format (default: `"16-9"`).
- `font`: [String, array, dictionary, or `none`] Font families (default: `none`, which keeps the current font).
- `font-size`: [Length] Base text size (default: `24pt`).
- `language`: [String] Typst text language (default: `"en"`).
- `logo`: [Dictionary] Logos by placement (see [Logo](#logo)).
- `section-title-band`: [Boolean] Show the section name in a band above the slide title (default: `true`).
- `progress-bar`: [Boolean] Show the progress line below the header (default: `true`).
- `footer`: [Dictionary] Footer layout, content, and colors (see [Footer](#footer)).
- `section-divider`: [Boolean] Insert a section divider slide at the start of each section (default: `true`).
- `section-divider-background`: [Paint, `none`, or `auto`] Section divider slide fill
  (default: `auto`, which uses `primary`).
- `section-divider-foreground`: [Paint or `auto`] Section divider slide text fill (default: `auto`, which uses `on-primary`,
  or the `foreground` color of `config-colors` when `section-divider-background` is `none`).

For a gradient on section divider slides, pass `section-divider-background: gradient.linear(navy, teal, angle: 45deg)`.

For a compact header and a continuous deck, set both `section-title-band` and `section-divider` to `false`.

#### Logo

- `main`: [Content or `none`] Logo on the title slide and regular slides without the section title band (default: `none`).
- `section-title-band`: [Content, `none`, or `auto`] Section title band logo (default: `auto`, which inherits `main`).
- `section-divider`: [Content, `none`, or `auto`] Section divider slide logo
  (default: `auto`, which inherits `section-title-band`).

For example, `logo: (main: image("logo.svg"))` supplies a logo for all placements.
Use `none` to hide a logo at a placement.
Logos scale down to fit within `1.1em` in height and one third of the slide width.
To enlarge a text logo, set its size, such as `logo: (main: text(size: 1.5em)[*Research Lab*])`.

#### Footer

- `columns`: [Array of widths] Widths of the left, center, and right columns (default: `(18%, 1fr, 18%)`).
- `left`: [Content, function, or `none`] Left column content (default: `footer-date`).
- `center`: [Content, function, or `none`] Center column content (default: `footer-title`).
- `right`: [Content, function, or `none`] Right column content (default: `footer-slide-number`).
- `background`: [Paint, `none`, or `auto`] Band fill on regular slides (default: `auto`, which uses `primary`).
- `foreground`: [Paint or `auto`] Text fill on regular slides (default: `auto`, which uses `on-primary`,
  or the `foreground` color of `config-colors` when `background` is `none`).

Each column takes content, a function, or `none`.
Functions receive the Touying slide configuration as `self`.
For example, `footer: (center: self => self.info.institution)` displays the institution in the center column.
Use `footer: (center: none)` to hide the center content and keep the other defaults.
When every column is `none` or a function that returns `none`, the footer band is left out as well.
A value too long for its column shrinks to fit.

Headway provides these preset functions for the columns:

- `footer-title`: `short-title` if set, otherwise `title`.
- `footer-author`: `short-author` if set, otherwise the first author of `author`, followed by "et al." if there are several.
- `footer-date`: `short-date` if set, otherwise `date`.
- `footer-slide-number`: Current and total slide numbers, such as `3 / 10`, with appendix slides left out of the total.

By default, the footer shows the date on the left, the title in the center, and the slide numbers on the right.
Use the presets in any column, such as `footer: (columns: (1fr, 32%, 18%), left: footer-title, center: footer-author)`.

### Colors

Pass these fields to `config-colors(...)`.

- `primary`: [Color] Section title band, footer, and filled progress line (default: `rgb("#1f3b5c")`).
- `secondary`: [Color] Base color of the unfilled progress line (default: `rgb("#8fb3d1")`).
- `accent`: [Paint] Alert text (default: `rgb("#c8402a")`).
- `background`: [Paint or `none`] Background for the title slide and regular slides (default: `white`).
- `foreground`: [Paint] Main text (default: `rgb("#1c2430")`).
- `on-primary`: [Paint] Text fill on a `primary` background (default: `white`).

### Presentation information

Pass these fields to Touying's [`config-info(...)`](https://touying-typ.github.io/docs/reference/configs/config-info).

- `title`: [Content or `none`] Presentation title (default: `none`).
- `short-title`: [Content or `auto`] Title in the default footer (default: `auto`, which uses `title`).
- `subtitle`: [Content or `none`] Subtitle on the title slide (default: `none`).
- `author`: [Content, array of strings, or `none`] Authors on the title slide (default: `none`).
  To format several authors, such as with affiliation marks, pass them all as one content.
- `short-author`: [Content or `auto`] Author in `footer-author` (default: `auto`, which uses `author`).
- `date`: [Datetime, content, or `none`] Presentation date (default: `none`).
  The title slide formats a datetime as `[month repr:long] [day padding:none], [year]`;
  override this with `config-common(datetime-format: ...)`.
- `short-date`: [Content or `auto`] Date in the default footer (uses `date` when omitted or set to `auto`,
  formatted as `[year]-[month]-[day]` if it is a datetime).
- `institution`: [Content or `none`] Institution on the title slide (default: `none`).
- `contact`: [Content or `none`] Contact information on the title slide (default: `none`).

## Slide content

### Title slide

`#title-slide()` shows the title, subtitle, author, institution, contact, and date from `config-info(...)`.
Pass any of those fields to `title-slide(...)` to override them on that slide only.
The footer and the PDF metadata keep the values from `config-info(...)`.

```typ no-run
#title-slide(subtitle: [Appendix])
```

### Headings

Headings split the document into sections and slides:

- `= Name` starts a section.
  By default, it opens with a section divider slide, and the slides that follow show the name in the section title band.
- `== Title` starts a new slide with that title.
- `---` between blank lines starts a new slide that keeps the current title.

```typ no-run
= Results

== Benchmark

The new method is faster on every dataset.

---

It also uses less memory.
```

A section name or slide title too long for its line in the header shrinks to fit.
To show a shorter text where the long one does not fit, give the heading a short version with Touying's `short-heading`:

```typ no-run
== Results of the Benchmark Across All Configurations on Every Platform #short-heading[Benchmark Results]
```

### Content blocks

- `title`: [Content or `none`] Optional block heading (default: `none`).
- `color`: [Color or `auto`] Base color for the block (default: `auto`, which uses `primary`).
- `title-color`: [Paint or `auto`] Heading text fill (default: `auto`, which uses `on-primary` on `primary`, otherwise `white`).
- Body: [Content] Block contents (required positional argument).

```typ no-run
#content-block(title: [Key result])[
  The prototype reduced processing time by 20%.
]
```

Pass any color directly; the heading text is then white by default:

```typ no-run
#content-block(title: [Note], color: rgb("#2f6f6a"))[
  The results hold for both datasets.
]
```

To pick colors from the theme, so that they follow `config-colors(...)`, write the whole slide as a function of `self`:

```typ no-run
#slide(self => content-block(
  title: [Next step],
  color: self.colors.secondary,
  title-color: self.colors.foreground,
)[
  Run the same benchmark on a larger dataset.
])
```

### Alerts

Use `#alert[Important point]` to highlight inline text.
Alerts appear in bold in the `accent` color from `config-colors(...)`.
To change their style, pass a function to `config-methods(alert: ...)`.
For example, `config-methods(alert: (self: none, it) => text(fill: self.colors.accent, it))` shows alerts in color only.

## Building your own theme

To give an organization's presentations a shared look, such as its logo, colors, and footer,
wrap `headway-theme` in a theme of your own:

```typ no-run
#import "@preview/touying-headway:0.1.0": *

#let my-theme(footer: (:), ..args, body) = headway-theme(
  font: "...",
  logo: (
    main: image("logo.svg"),
    section-title-band: image("logo-white.svg"),
  ),
  footer: (...) + footer,
  config-colors(...),
  config-info(institution: [...]),
  ..args,
  body,
)
```

A presentation then imports this file in place of Headway, and the import brings along everything Headway provides:

```typ no-run
#import "my-theme.typ": *

#show: my-theme.with(
  config-info(
    title: [...],
    author: [...],
  ),
)
```

For a complete wrapper with fictional logos, see the [organization theme example](examples/org-theme/main.pdf) ([wrapper](examples/org-theme/org-theme.typ), [presentation](examples/org-theme/main.typ)).

How much a presentation can change is up to the author of the wrapper.
With the wrapper above:

- Theme options a presentation passes, such as `font`, replace the wrapper's, because `..args` comes after them.
- Its `config-colors(...)` and `config-info(...)` replace only the fields they set.
- A dictionary option such as `logo` replaces the wrapper's whole dictionary, because `..args` passes it as is.
  The wrapper takes `footer` as a parameter instead and adds it to its own with `+`,
  so a presentation can change one column, such as `footer: (left: footer-date)`, and keep the others.
  It does not do the same for `logo`, since an organization rarely changes its logo for one presentation.

You can publish such a wrapper as a theme of your own, for example on Typst Universe.
As long as it only imports Headway and copies none of its MIT-licensed files,
it does not have to include Headway's license notice.
This holds even if it starts from the [organization theme example](examples/org-theme/org-theme.typ), which is under MIT-0 (see [License](#license)).

## License

The theme and all other files are licensed under the [MIT License](LICENSE-MIT),
except for the content in the `template` and `examples` directories.

The content in those directories is licensed under [MIT-0](LICENSE-MIT-0) instead,
so that you can build your presentation on it without carrying a notice along.
