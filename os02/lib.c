#include "lib.h"

// 1文字を画面に出す．
// カーネルはまだ画面の扱い方を知らないので，ファームウェア（OpenSBI）に頼む．
// a7 に「何をしてほしいか」，a0 に「どの文字か」を入れて，ecall で頼む．
void putchar(char ch) {
    register long a0 __asm__("a0") = (unsigned char) ch;  // 出したい文字
    register long a7 __asm__("a7") = 1;                   // 1番：1文字出力の依頼
    __asm__ __volatile__("ecall" : "+r"(a0) : "r"(a7) : "a1", "memory");
}

// 文字列を，終わりの印（'\0'）が来るまで1文字ずつ出す．
void puts(const char *s) {
    while (*s != '\0') {
        putchar(*s);
        s++;
    }
}
