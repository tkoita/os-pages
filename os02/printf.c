#include <stdarg.h>

#include "lib.h"

// 整数を10進数で出す（%d）
static void print_dec(int n) {
    // ★ B ここから
    // ★ B ここまで
}

// 整数を16進数で出す（%x）
static void print_hex(unsigned int v) {
    // ★ C ここから
    // ★ C ここまで
}

// 書式の文字列を先頭から1文字ずつ見て，% が来たら次の文字で仕事を決める．
void printf(const char *fmt, ...) {
    va_list args;  // 2番目以降の引数を，順に取り出すためのもの
    va_start(args, fmt);

    while (*fmt != '\0') {
        if (*fmt != '%') {
            putchar(*fmt);  // ふつうの文字は，そのまま出す
            fmt++;
            continue;
        }

        fmt++;  // % の次の文字を見る
        switch (*fmt) {
        case 's':
            // ★ A ここから
            // ★ A ここまで
            break;
        case 'd':
            print_dec(va_arg(args, int));
            break;
        case 'x':
            print_hex(va_arg(args, unsigned int));
            break;
        case '%':
            putchar('%');
            break;
        case '\0':  // % で終わっていた
            va_end(args);
            return;
        }
        fmt++;
    }

    va_end(args);
}
