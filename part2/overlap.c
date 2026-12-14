
#include <stdio.h>
#include <stdint.h>
#include <string.h>

static void print_array(const int32_t *a)
{
    for (size_t i = 0; i < 8; i++)
        printf("%d ", a[i]);

    putchar('\n');
}

int main(int argc, char **argv)
{
    int32_t a[8] = {
        1, 2, 3, 4, 5, 6, 7, 8
    };

    if (argc != 2) {
        fprintf(stderr,
                "Usage: %s memcpy|memmove\n",
                argv[0]);
        return 1;
    }

    printf("Original: ");
    print_array(a);

    if (strcmp(argv[1], "memcpy") == 0) {
        puts("Using memcpy");

        memcpy(a, a + 2,
               6 * sizeof(int32_t));

    } else if (strcmp(argv[1], "memmove") == 0) {
        puts("Using memmove");

        memmove(a, a + 2,
                6 * sizeof(int32_t));

    } else {
        fprintf(stderr, "Invalid argument\n");
        return 1;
    }

    printf("Result: ");
    print_array(a);

    return 0;
}
