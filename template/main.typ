#import "@preview/touying-headway:0.1.0": *

#show: headway-theme.with(
  config-info(
    title: [Presentation Title],
    author: [Your Name],
    date: datetime.today(),
    institution: [Your Institution],
  ),
)

#title-slide()

= Introduction

== Slide Title

- First point
- Second point

#content-block(title: [Key Point])[
  Put an important message in a block.
]

== Step by Step

Show this first.

#pause

Then reveal this.
