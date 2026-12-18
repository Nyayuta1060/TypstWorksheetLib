# Typst Worksheet Lib

演習プリント・問題集用の Typst パッケージです。問題番号、配点集計、解答欄と解答表示切替を提供します。

```typst
#import "@local/worksheet:0.0.0": *

#show: template.with(title: [演習])

#problem(points: 5)[
  $2x + 1 = 7$ を解きなさい。
  #solution(lines: 2)[$x = 3$。]
]
```

## ローカル確認

ライブラリのルートから実行します。

```sh
typst compile --root . examples/basic.typ /tmp/worksheet.pdf
typst compile --root . --input answers=true examples/basic.typ /tmp/worksheet-answers.pdf
```

- [API](docs/api.md)
- [使用例](examples/basic.typ)
