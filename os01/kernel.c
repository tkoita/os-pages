#include "lib.h"

// カーネルの本体．boot.S から呼ばれる．
void kernel_main(void) {
    puts("Hello, Koita OS!\n");  // ここを自分の名前に書き換える

    for (;;);                    // OSは終了しない
}
