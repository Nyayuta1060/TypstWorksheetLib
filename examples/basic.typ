#import "../dev/lib.typ": *

#show: template.with(
  title: [数学 演習プリント],
  subtitle: [一次方程式と二次方程式],
  show-answers: sys.inputs.at("answers", default: "false") == "true",
)

#problem(points: 4, title: [一次方程式])[
  $2x + 3 = 11$ を解きなさい。
  #solution(lines: 2)[
    $2x = 8$ より、$x = 4$。
  ]
]

#problem(points: 6, title: [二次方程式])[
  $x^2 - 5x + 6 = 0$ の解をすべて求めなさい。
  #solution(lines: 3)[
    $(x - 2)(x - 3) = 0$ より、$x = 2, 3$。
  ]
]

#problem(title: [振り返り])[
  解くときに気をつけた点を書きなさい。
  #answer-space(lines: 2)
]
