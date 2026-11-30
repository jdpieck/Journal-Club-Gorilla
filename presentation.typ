#import "@preview/touying:0.8.0": *
#import "ucdavis.typ": *
#import "@preview/theorion:0.6.0": *

#show: ucdavis-theme.with(
  aspect-ratio: "16-9",
  // align: horizon,
  // config-common(handout: true),
  config-common(frozen-counters: (theorem-counter,)), // freeze theorem counter for animation
  config-info(
    title: [The Invisible Gorilla Strikes Again: Sustained Inattentional Blindness in Expert Observers],
    subtitle: [Presented by Jason Pieck],
    author: [Trafton Drew, Melissa L.-H. Võ, and Jeremy M. Wolfe],
    date: datetime(year: 2013, month: 07, day: 17),
    institution: [Visual Attention Lab, Harvard Medical School, and Brigham and Women’s Hospital,\  Boston, Massachusetts],
    logo: none,
  ),
  // header: self => pad(left: 1em, top: .7em, utils.display-current-heading(style: auto)),
  config-page(
    margin: (top: 3em, bottom: 1.25em, x: 2em),
  ),
  footer-columns: (30%, 1fr, 20%),
)

// #set heading(numbering: numbly("{1}.", default: "1.1"))
#show figure: set align(horizon)
#set figure(supplement: "Fig.")

== Opening Video
#{
  show figure.caption: none
  // set figure.caption()
  link(
    "https://youtu.be/vJG698U2Mvo?t=7",
    figure(
      image(
        "assets/image.png",
        width: 70%,
      ),
      caption: [https://youtu.be/vJG698U2Mvo?t=7
      ],
    ),
  )

  // place(
  //   bottom,
  //   dy: 0.4in,
  //   rect(
  //     fill: blue,
  //     width: 100%,

  //   )
  // )
}



#title-slide()

// == Outline <touying:hidden>

// #components.adaptive-columns(outline(title: none, indent: 1em))


== Context
- Inatentional Blindness (IB)
- *Are experts still affected by this?*
  - Hypothesis: To a lesser extent


= Experimental Design

== Case Study: CT Lung-Caner Screening
#figure(
  image(
    "assets/image-1.png",
    height: 85%,
  ),
  caption: [Example Screening Images @medicalxpress2023lung],
)
// == By the Numbers

== Experiment Parts
- Experiment \#1
  - 24 Experts
  - 5 trials of 10 slides

- Experiment \#2
  - 25 "Naive" Observers
  - Trained prior to experiment

- Experiment \#3
  - Control

== Gorilla Opacity

#figure(
  image(
    "figures/opacity.png",
  ),
  caption: [Illustration of the slices showing the gorilla],
)



= Results

== Gorilla in Context
// #v(-1em)
// #figure(
//   image(
//     "figures/eye-tracking-spread.png",
//     height: 85%,
//   ),
//   caption: [(a) Grollia on slide, (b) slide with eye tracking data ],
// )

#[
  #show grid: set align(horizon)
  #grid(
    gutter: .5em,
    columns: (1fr, 1fr),
    rows: 80%,
    figure(
      image("figures/eye-tracking-a.png"),
      caption: [Gorilla on slide],
    ),
    uncover(
      "2-",
      figure(
        image("figures/eye-tracking-bpng.png"),
        caption: [Slide with eye tracking data],
      ),
    ),
  )
]

== Observation Breakdown
#figure(
  image(
    "figures/first-two-graphs.svg",
    width: 100%,
  ),
  caption: [Results],
)

== Discussion
- Doing something unfamiliar makes you more prone to IB
- Experts have slightly higher resilience, but still very prone
- "Satisfaction of Search"


== As It Relates to This Class
- Astronauts are focusing on many things at once
- attention to detail is super important
  - missing information make the problem harder to solve
- need to build in systems to account for this


#show: appendix
= Questions?
#set text(.7em)
#bibliography("ref.bib")
