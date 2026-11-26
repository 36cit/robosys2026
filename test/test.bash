#!/bin/bash
# SPDX-FileCopyrightText: 2026 Naoki Kidoguchi
# SPDX-License-Identifier: BSD-3-Clause

cd "$(dirname "$0")/.." || exit 1
res=0

ng() {
    echo "NG at line $1" >&2
    res=1
}

# 基本: 多い順に並ぶ
out=$(printf '<p>cat dog cat</p>' | ./oitango)
[ "$out" = $'2 cat\n1 dog' ] || ng "$LINENO"

# -n: 件数を絞る
out=$(printf '<p>cat dog cat bird</p>' | ./oitango -n 1)
[ "$out" = "2 cat" ] || ng "$LINENO"

# 同数のときは辞書順
out=$(printf '<p>bb aa</p>' | ./oitango -n 1)
[ "$out" = "1 aa" ] || ng "$LINENO"

# 大文字小文字は同じ単語として数える
out=$(printf '<p>Cat cat CAT</p>' | ./oitango)
[ "$out" = "3 cat" ] || ng "$LINENO"

# script の中身は数えない
out=$(printf '<script>zzz zzz zzz</script><p>cat dog cat</p>' | ./oitango -n 1)
[ "$out" = "2 cat" ] || ng "$LINENO"

# style の中身は数えない
out=$(printf '<style>body red red</style><p>cat</p>' | ./oitango)
[ "$out" = "1 cat" ] || ng "$LINENO"

# タグの属性は数えない
out=$(printf '<a href="http://example.com">link</a> link' | ./oitango)
[ "$out" = "2 link" ] || ng "$LINENO"

# -s: 一般的な英単語を除外する
out=$(printf '<p>the the the apple</p>' | ./oitango -s)
[ "$out" = "1 apple" ] || ng "$LINENO"

# 既定では1文字の単語を数えない
out=$(printf '<p>a a a apple</p>' | ./oitango)
[ "$out" = "1 apple" ] || ng "$LINENO"

# -m 1: 1文字の単語も数える
out=$(printf '<p>a a a apple</p>' | ./oitango -m 1)
[ "$out" = $'3 a\n1 apple' ] || ng "$LINENO"

# 空の入力でも正常終了し、何も出さない
out=$(printf '' | ./oitango)
[ "$?" -eq 0 ] || ng "$LINENO"
[ -z "$out" ] || ng "$LINENO"

# 異常系: -n が0
echo x | ./oitango -n 0 >/dev/null 2>&1
[ "$?" -eq 1 ] || ng "$LINENO"

# 異常系: -m が0
echo x | ./oitango -m 0 >/dev/null 2>&1
[ "$?" -eq 1 ] || ng "$LINENO"

# 異常系: エラーメッセージは標準出力に出さない
out=$(echo x | ./oitango -n 0 2>/dev/null)
[ -z "$out" ] || ng "$LINENO"

# 異常系: -n が整数でない(argparseは2で終了)
echo x | ./oitango -n abc >/dev/null 2>&1
[ "$?" -eq 2 ] || ng "$LINENO"

# 異常系: 不明なオプション
echo x | ./oitango -z >/dev/null 2>&1
[ "$?" -ne 0 ] || ng "$LINENO"

[ "$res" -eq 0 ] && echo OK
exit "$res"