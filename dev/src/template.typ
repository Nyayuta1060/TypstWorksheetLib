#import "problem.typ": answers-state, total-points

#let template(
  title: none,
  subtitle: none,
  paper: "a4",
  margin: (x: 22mm, y: 20mm),
  text-fonts: ("Libertinus Serif", "Noto Serif CJK JP"),
  text-size: 11pt,
  show-answers: false,
  show-total: true,
  show-name: true,
  name-label: [氏名],
  body,
) = {
  answers-state.update(show-answers)
  set text(font: text-fonts, size: text-size, lang: "ja")
  set par(leading: 0.9em)
  set page(paper: paper, margin: margin, numbering: "1")
  if title != none {
    align(center, text(size: 1.6em, weight: "bold", title))
  }
  if subtitle != none {
    align(center, subtitle)
  }
  if show-name or show-total {
    block(width: 100%, above: 0.8em, below: 1em)[
      #grid(
        columns: (1fr, auto),
        gutter: 0.8em,
        align: (left, right),
        if show-name { [#name-label #box(line(length: 40mm, stroke: 0.5pt))] },
        if show-total { [合計 #total-points() 点] },
      )
    ]
  }
  body
}
