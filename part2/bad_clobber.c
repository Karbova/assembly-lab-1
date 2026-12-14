
#include <stdio.h>

static inline void bad_write(int *p)
{
    __asm__ volatile (
        "movl $42, (%0)"
        :
        : "r"(p)
    );
}

static inline void good_write(int *p)
{
    __asm__ volatile (
        "movl $42, (%0)"
        :
        : "r"(p)
        : "memory"
    );
}

int main(void)
{
    int a = 10;
    int b = 10;

    bad_write(&a);
    printf("Bad clobber: %d\n", a);

    good_write(&b);
    printf("Good clobber: %d\n", b);

    return 0;
}
