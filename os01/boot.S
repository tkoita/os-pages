# ファームウェアが最初にジャンプしてくる場所．
.section .text.boot
.global boot
boot:
    la   sp, __stack_top      # C言語の関数が使うスタックを用意する

    la   t0, __bss            # 初期値なしの大域変数（.bss）を0で埋める
    la   t1, __bss_end
1:  bgeu t0, t1, 2f
    sw   zero, 0(t0)
    addi t0, t0, 4
    j    1b

2:  j    kernel_main          # 呼び出し（call）ではなくジャンプ．戻る先は無い
