#import "@preview/touying:0.8.0": *
#import "ucdavis.typ": *
#import "@preview/theorion:0.6.0": *

#[
  #set page(
    width: 841.89pt,
    height: 473.56pt,
  )
  // == Opening Video
  #{
    set align(center + horizon)
    // set figure.caption()
    link(
      "https://youtu.be/vJG698U2Mvo?t=7",
      image(
        "assets/image.png",
        width: 70%,
      ),
    )
  }
]

#show: ucdavis-theme.with(
  aspect-ratio: "16-9",
  // align: horizon,
  // config-common(handout: true),
  config-common(frozen-counters: (theorem-counter,)), // freeze theorem counter for animation
  config-info(
    title: [The Invisible Gorilla Strikes Again: Sustained Inattentional Blindness in Expert Observers],
    subtitle: [Presented by Jason Pieck],
    author: [Trafton Drew, Melissa L.-H. Võ, and Jeremy M. Wolfe @Drew_Vo_Wolfe_2013],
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

#let callout(body) = block(
  width: 100%,
  fill: rgb("#F7FAFC"),
  stroke: (left: 3pt + rgb("#022851")),
  inset: (x: 0.7em, y: 0.45em),
  radius: (right: 3pt),
  text(size: 0.76em, body),
)



// place(
//   bottom,
//   dy: 0.4in,
//   rect(
//     fill: blue,
//     width: 100%,

//   )
// )
// 
// }



#title-slide()

// == Outline <touying:hidden>

// #components.adaptive-columns(outline(title: none, indent: 1em))


== Context
- *Inattentional Blindness (IB):* Missing an unexpected, salient stimulus while focused on a demanding task

#uncover("2-")[
  - *Prior work:* Mostly naive observers @Simons_Chabris_1999
    - #cite(<Potchen_2006>, form: "author"): \~60% of radiologists missed a _missing_ collarbone on a static chest X-ray
]

#uncover("3-")[
  - *Research question:* Are experts still vulnerable in interactive, multi-slice CT scans when an obvious anomaly is _added_?
]  // - *Hypothesis:* Yes, though to a lesser extent than novices

// #show heading.where(level: 1): none

== Experimental Design: CT Lung-Cancer Screening
#figure(
  image(
    "assets/image-1.png",
    height: 85%,
  ),
  caption: [Example Screening Images @medicalxpress2023lung],
)
// == By the Numbers

== Experiment Parts
#let exp-card(title, accent, body) = block(
  width: 100%,
  height: 100%,
  fill: rgb("#F7FAFC"),
  stroke: (top: 3pt + accent, rest: 0.5pt + rgb("#D9E2EC")),
  inset: 0.65em,
  radius: 3pt,
  {
    text(weight: "bold", fill: rgb("#022851"), size: 0.85em, title)
    v(0.25em)
    set text(size: 0.72em)
    body
  },
)
#grid(
  columns: (1fr, 1fr, 1fr),
  rows: (82%,),
  gutter: 0.65em,
  uncover("1-", exp-card("Exp. #1 — Experts", rgb("#022851"))[
    - 24 radiologists

    - 5 chest CT stacks (up to 3 min each; \~10 nodules avg.)
    - Eye tracking recorded
    - Gorilla added to final stack (239 slices)
  ]),
  uncover("2-", exp-card("Exp. #2 — Novices", rgb("#005596"))[
    - 25 "naive" observers (no medical training)

    - \~10 min nodule training + practice trial
    - Same 5 CT stacks & eye-tracking task
  ]),
  uncover("3-", exp-card("Exp. #3 — Control", rgb("#FFBF00"))[
    - 12 naive observers

    - Movies of final stack + location cue (gorilla on 50% of 20 trials)
    - *88% detected* — proves gorilla is clearly visible
  ]),
)

== Experimental Gorilla Opacity
#figure(
  image(
    "figures/opacity.png",
    height: 58%,
  ),
  caption: [Illustration of the slices showing the gorilla],
)
#v(0.2em)
#uncover("2-", callout[
  *Scale:* Roughly matchbox-sized (>7,400 mm#super[3]) — *48× larger* than the average lung nodule (153 mm#super[3]), fading across 5 of 239 slices near a visible nodule.
])



== Gorilla in Context
#[
  #show grid: set align(horizon)
  #grid(
    gutter: .5em,
    columns: (1fr, 1fr),
    rows: auto,
    figure(
      image("figures/eye-tracking-a.png", height: 58%),
      caption: [Gorilla on slice],
    ),
    uncover(
      "2-",
      figure(
        image("figures/eye-tracking-bpng.png", height: 58%),
        caption: [Slice with eye-tracking data],
      ),
    ),
  )
]
#v(0.15em)
#uncover(
  "3-",
  callout[
    *Eye tracking:* *12 of the 20* radiologists who missed the gorilla looked directly at its location (mean dwell time: *547 ms*; avg. *5.8 s* viewing the 5 gorilla slices).
  ],
)

== Results Breakdown
#figure(
  image(
    "figures/first-two-graphs.svg",
    height: 58%,
  ),
  caption: [Results],
)
#v(0.15em)
#uncover("2-", callout[
  *83% of radiologists* (20/24) vs. *100% of novices* (25/25) missed the gorilla (_p_ = .0497), even though radiologists excelled at nodule detection (*55% vs. 12%*, _p_ < .001).
])


== Key Takeaways
- *Expertise helps slightly, but doesn't immunize* 
  - Lower attentional load on the primary task gives modest resilience (83% vs. 100%), yet experts remain highly vulnerable

#uncover("2-")[
- *Target-feature mismatch* 
  - Observers searched for _small, light_ nodules, not a _large, dark_ gorilla
]


== As It Relates to This Class
- *High cognitive load* 
  - Astronauts monitor many systems and procedures simultaneously

#uncover("2-")[
- *Attention to detail is critical* 
  - Missing an unexpected cue makes anomalies harder to diagnose and resolve
]
#uncover("3-")[
- *Expertise isn't enough* 
  - Highly trained crew remain vulnerable to tunnel vision under workload
]
#{
  set align(center)
  uncover("4-", rect(
    inset: .4em,
    radius: 4pt,
    fill: rgb("#FFBF00"),
    [*We need to design systems to account for IB!*]
  ))
}


#show: appendix
= Questions?
#set text(.7em)
#bibliography("ref.bib")
