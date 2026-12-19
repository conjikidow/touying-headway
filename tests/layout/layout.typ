#import "../../lib.typ": *

#show: headway-theme.with(
  aspect-ratio: sys.inputs.at("aspect-ratio", default: "16-9"),
  section-title-band: sys.inputs.at("section-title-band", default: "true") == "true",
  section-divider: sys.inputs.at("section-divider", default: "true") == "true",
  config-info(title: [Layout Test], short-title: [Layout]),
)

#title-slide()

= First Section

== First Slide

Body text for the first slide.

= Second Section

== Second Slide

Body text for the second slide.
