#import "org-theme.typ": *

#show: org-theme.with(
  config-info(
    title: [Welcome to the Department],
    subtitle: [An Example Presentation with Fictional Content],
    author: [Sample Author],
    date: datetime(year: 2026, month: 4, day: 6),
  ),
)

#title-slide()

= About Us

== Who We Are

The Department of Example Studies is a fictional department of the Sample Institute.

- Four research groups share one building.
- Seminars run every Wednesday afternoon.
- New members join each April and October.

== The Shared Theme

Every presentation of the department imports `org-theme.typ`, which sets the logo, the colors, and the footer.

This presentation sets only its own title, subtitle, author, and date.

= Getting Started

== Your First Week

+ Collect your access card from the front office.
+ Meet your group and your mentor.
+ Join the Wednesday seminar.

== Where to Ask

#slide(self => grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  content-block(title: [Front Office])[
    Access cards, rooms, and travel.
  ],
  content-block(title: [Mentors], color: self.colors.accent, title-color: self.colors.foreground)[
    Research questions and daily work.
  ],
))
