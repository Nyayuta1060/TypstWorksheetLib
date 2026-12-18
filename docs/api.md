# API

## `template(..body)`

A4 用の本文設定とタイトル、氏名欄、合計点を表示します。`#show: template.with(...)` で利用できます。

| 引数 | 既定値 | 説明 |
| --- | --- | --- |
| `title`, `subtitle` | `none` | 題名、副題 |
| `paper` | `"a4"` | 用紙 |
| `margin` | `(x: 22mm, y: 20mm)` | 余白 |
| `text-fonts` | `("Libertinus Serif", "Noto Serif CJK JP")` | 本文フォント |
| `text-size` | `11pt` | 本文サイズ |
| `show-answers` | `false` | 解答を表示 |
| `show-total` | `true` | 合計点を表示 |
| `show-name` | `true` | 氏名欄を表示 |
| `name-label` | `[氏名]` | 氏名欄のラベル |

## `problem(body, points: 0, title: none, numbering: "1.")`

問題を採番し、配点を表示します。配点は0以上の整数・小数です。0点の問題には配点表示が付きません。全問題の配点は `total-points()` で取得できます。

## `answer-space(lines: 3, spacing: 1.5em, stroke: ...)`

罫線付きの記入欄を出力します。`lines` は0以上の整数です。

## `solution(body, lines: 3, title: [解答], spacing: 1.5em)`

`show-answers: true` のとき解答を表示し、それ以外では指定行数の記入欄を表示します。`title: none` で解答ラベルを省略できます。

```typst
#show: template.with(
  title: [演習],
  show-answers: sys.inputs.at("answers", default: "false") == "true",
)

#problem(points: 2)[
  $x + 3 = 4$ を解きなさい。
  #solution(lines: 1)[$x = 1$。]
]
```

解答つき PDF を作る場合は `typst compile --input answers=true ...` を指定します。
