// Expected: only the speaker-note panel of the slide, with a preview of the slide in its top right corner.
// The preview is black with the text "Empty slide." in white, as the empty slide sets no fill of its own and takes the document page fill.

#import "../../../lib.typ": *
#import "../common.typ": *

#show: headway-theme.with(
  monochrome,
  info,
  config-common(show-only-notes: true),
)

#set page(fill: black)
#set text(fill: white)

#empty-slide[
  Empty slide.

  #speaker-note[Empty slide note.]
]
