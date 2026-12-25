#pragma once

// 標準ライブラリは使えないので，必要な関数は自分たちで用意する．
void putchar(char ch);
void puts(const char *s);  // 標準の puts と違い，最後に改行を付けない
void printf(const char *fmt, ...);
