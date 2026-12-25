#!/bin/bash
# 自己採点．printf.c を，決まった入力で動かして確かめる．
cd "$(dirname "$0")"

if ! timeout 60 ./run.sh check_kernel.c < /dev/null > build_check.log 2>&1 && ! grep -q '^\[A1\]' build_check.log; then
    echo "ビルドできませんでした．最初のエラーを見てください："
    grep -m 3 -A 3 'error' build_check.log
    rm -f build_check.log
    exit 1
fi

ng_must=0
check() {  # 記号 期待する文字 説明
    local got
    got=$(tr -d '\r' < build_check.log | grep -m 1 -F "[$1]" | sed 's/^\[..\]//; s/|$//')
    if [ "$got" = "$2" ]; then
        echo "  ○ $3"
    else
        echo "  × $3　期待：$2　実際：${got:-（何も出ていない）}"
        case "$1" in A*|B*) ng_must=1 ;; esac
    fi
}
echo "★ A（%s）"
check A1 "mini" "文字列を1つ出す"
check A2 "a-b" "文字列を2つ出す"
echo "★ B（%d）"
check B1 "2027" "ふつうの数"
check B2 "0" "0"
check B3 "-15" "負の数"
check B4 "100" "途中と最後に0がある数"
check B5 "-2147483648" "いちばん小さい数"
echo "★ C（%x）課題"
check C1 "ff" "255"
check C2 "0" "0"
check C3 "80200000" "カーネルの番地"
rm -f build_check.log
echo
if [ "$ng_must" = 0 ]; then echo "授業の分（★ A，★ B）は完成です．"; else echo "× の行を見て，printf.c を直してください．"; fi
