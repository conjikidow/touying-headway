// Expected: a title slide that lists twelve authors in one centered paragraph separated by commas, wrapping between names and never inside a name.

#import "../../../lib.typ": *
#import "../../palette.typ": monochrome

#show: headway-theme.with(
  monochrome,
  config-info(
    title: [Title],
    author: (
      "Alexandra Montgomery",
      "Bo Li",
      "Christopher Fitzgerald",
      "Dana Ito",
      "Emmanuel Okonkwo-Adebayo",
      "Fatima Zahra",
      "Gustavo Henrique Oliveira",
      "Hana Sato",
      "Ivan Petrovich Sokolov",
      "Jun Park",
      "Katarzyna Wiśniewska",
      "Liam O'Connor",
    ),
  ),
)

#title-slide()
