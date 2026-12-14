
#include <stdio.h>
#include <stdint.h>
#include <string.h>

#include "lab.h"

typedef LabResult (*Solver)(const LabInput *);

extern int abi_check(
    Solver fn,
    const LabInput *input,
    LabResult *result
);

static int run_test(Solver fn, const char *name)
{
    int32_t src[] = {
        1, 2, 3,
        4, 5, 6,
        7, 8, 9
    };

    int32_t dst[4] = {0};

    int32_t expected[] = {
        1, 3,
        7, 9
    };

    LabInput input = {
        .tag = LAB_TAG,
        .rows = 3,
        .cols = 3,
        .del_row = 1,
        .del_col = 1,
        .src = src,
        .dst = dst
    };

    LabResult result = {0};

    int code = abi_check(fn, &input, &result);

    int ok =
        code == 0 &&
        result.status == LAB_OK &&
        result.rows == 2 &&
        result.cols == 2 &&
        memcmp(dst, expected, sizeof(expected)) == 0;

    printf("%s ABI: %s (code=%d)\n",
           name, ok ? "PASS" : "FAIL", code);

    return ok;
}

int main(void)
{
    int passed = 0;

    passed += run_test(solve_c, "C");
    passed += run_test(solve_asm, "NASM");
    passed += run_test(solve_inline, "Inline");

    printf("\nPassed: %d\n", passed);
    printf("Failed: %d\n", 3 - passed);

    return passed != 3;
}

