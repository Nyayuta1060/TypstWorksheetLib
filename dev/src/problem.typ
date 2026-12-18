#let problem-counter = counter("typst-worksheet-problem")
#let points-state = state("typst-worksheet-points", 0)
#let answers-state = state("typst-worksheet-answers", false)

#let total-points() = context str(points-state.final())

#let problem(body, points: 0, title: none, numbering: "1.") = {
  assert(type(points) in (int, float) and points >= 0, message: "points must be non-negative")
  problem-counter.step()
  points-state.update(total => total + points)
  block(width: 100%, above: 1em, below: 0.8em)[
    #block(sticky: true)[
      #grid(
        columns: (1fr, auto),
        gutter: 0.5em,
        align: (left, right),
        strong[
          #context problem-counter.display(numbering)
          #if title != none { h(0.3em); title }
        ],
        if points > 0 { text(size: 0.9em)[(#points 点)] },
      )
    ]
    #body
  ]
}

#let answer-space(lines: 3, spacing: 1.5em, stroke: 0.5pt + rgb("#9ba5ad")) = {
  assert(type(lines) == int and lines >= 0, message: "lines must be a non-negative integer")
  if lines > 0 {
    block(width: 100%, above: 0.3em, below: 0.3em)[
      #for _ in range(lines) {
        v(spacing)
        line(length: 100%, stroke: stroke)
      }
    ]
  }
}

#let solution(body, lines: 3, title: [解答], spacing: 1.5em) = context {
  if answers-state.get() {
    block(width: 100%, inset: 0.6em, fill: rgb("#eef5f0"), radius: 3pt)[
      #if title != none { strong(title); parbreak() }
      #body
    ]
  } else {
    answer-space(lines: lines, spacing: spacing)
  }
}
