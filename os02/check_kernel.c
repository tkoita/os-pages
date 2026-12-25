// 自己採点用のカーネル（./check.sh が使う．書き換えない）
#include "lib.h"

void kernel_main(void) {
    printf("[A1]%s|\n", "mini");
    printf("[A2]%s-%s|\n", "a", "b");
    printf("[B1]%d|\n", 2027);
    printf("[B2]%d|\n", 0);
    printf("[B3]%d|\n", -15);
    printf("[B4]%d|\n", 100);
    printf("[B5]%d|\n", (int) 0x80000000);
    printf("[C1]%x|\n", 255u);
    printf("[C2]%x|\n", 0u);
    printf("[C3]%x|\n", 0x80200000u);
    printf("[END]\n");

    // OpenSBIの8番：電源を切る
    register long a7 __asm__("a7") = 8;
    __asm__ __volatile__("ecall" : : "r"(a7) : "a0", "a1", "memory");
    for (;;);
}
