#include "lib.h"

void kernel_main(void) {
    printf("Hello, %s!\n", "Koita OS");
    printf("answer = %d\n", 2027);
    printf("minus  = %d\n", -15);
    printf("kernel_main = 0x%x\n", (unsigned int) kernel_main);

    for (;;);
}
