# oitango

ウェブページのHTMLを標準入力から受け取り、本文でよく使われている単語を多い順に標準出力へ表示するコマンドです。
ページの主題やキーワードを手早く知りたいときに使えます。
`script` と `style` の中身、タグの属性は数えません。

英語のページ向けです。日本語のように空白で区切られない文章は、正しく単語に分けられません。

## 動作環境

- Ubuntu 24.04
- Python 3.12

標準ライブラリだけを使うので、追加のインストールは不要です。
ページを取得するには `curl` を使います。

## インストール
$ git clone https://github.com/36cit/robosys2026.git
$ cd robosys2026

## 使い方

$ ./oitango [-n N] [-m M] [-s]


| オプション | 説明 |
|---|---|
| `-n N` | 表示する件数(既定は10) |
| `-m M` | 数える単語の最小文字数(既定は2) |
| `-s` | the, and など一般的な英単語を除外する |

出力は `回数 単語` の形式で、多い順に並びます。同数のときは辞書順です。

## 実行例

HTMLを直接渡します。


$ printf '<p>cat dog cat</p>' | ./oitango
2 cat
1 dog


ウェブページを取得して、上位3語を表示します。


$ curl -s https://example.com | ./oitango -s -n 3
ここに手順1で実行した出力を貼る


保存したHTMLファイルも使えます。


$ ./oitango -s < page.html


## 終了ステータス

| 値 | 意味 |
|---|---|
| 0 | 正常終了 |
| 1 | `-n` または `-m` が1未満 |
| 2 | オプションの値が不正 |

## テスト

$ ./test/test.bash

GitHub Actionsで、pushのたびに自動実行されます。

## ライセンス・謝辞

- © 2026 Naoki Kidoguchi
- このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。詳細は [LICENSE](LICENSE) を参照してください。
- このパッケージのコードは、下記のスライド（CC BY-SA 4.0 by Taro Suzuki）のものを、本人の許可を得て自身の著作としたものです。
  - https://github.com/tarolab-cit/lectures/tree/main/robosys2026

(C) 2026 Naoki Kidoguchi

BSD 3-Clause License です。詳細は [LICENSE](LICENSE) を参照してください。