
#include <stdio.h>
#include <stdint.h>
#include <stddef.h>
#include <string.h>

#include "lab.h"

typedef LabResult (*Solver)(const LabInput *);

extern int abi_check(
    Solver fn,
    const LabInput *input,
    LabResult *result
);

static int run_test(Solver fn, const char *name,
                    unsigned char pattern,
                    unsigned rounding)
{
    int32_t src[] = {
        1, 2, 3,
        4, 5, 6,
        7, 8, 9
    };

    int32_t dst[4] = {0};
    int32_t expected[] = {1, 3, 7, 9};

    LabInput input;
    LabResult result;

    memset(&input, pattern, sizeof(input));
    memset(&result, pattern, sizeof(result));

    input.tag = LAB_TAG;
    input.rows = 3;
    input.cols = 3;
    input.del_row = 1;
    input.del_col = 1;
    input.src = src;
    input.dst = dst;
    input.progress = NULL;
    input.ctx = NULL;

    /* Explicitly set padding bytes. */
    memset(
        (unsigned char *)&input
            + sizeof(input.tag),
        pattern,
        offsetof(LabInput, rows)
            - sizeof(input.tag)
    );

    uint32_t old_mxcsr, new_mxcsr;
    uint16_t old_cw, new_cw;

    __asm__ volatile (
        "stmxcsr %0" : "=m"(old_mxcsr)
    );

    __asm__ volatile (
        "fnstcw %0" : "=m"(old_cw)
    );

    new_mxcsr =
        (old_mxcsr & ~0x6000u)
        | (rounding << 13);

    new_cw = (uint16_t)(
        (old_cw & ~0x0C00u)
        | (rounding << 10)
    );

    __asm__ volatile (
        "ldmxcsr %0" : : "m"(new_mxcsr)
    );

    __asm__ volatile (
        "fldcw %0" : : "m"(new_cw)
    );

    int code = abi_check(fn, &input, &result);

    __asm__ volatile (
        "ldmxcsr %0" : : "m"(old_mxcsr)
    );

    __asm__ volatile (
        "fldcw %0" : : "m"(old_cw)
    );

    int ok =
        code == 0 &&
        result.status == LAB_OK &&
        result.rows == 2 &&
        result.cols == 2 &&
        memcmp(dst, expected,
               sizeof(expected)) == 0;

    printf(
        "%s | padding=0x%02X | rounding=%u"
        " | %s (code=%d)\n",
        name, (unsigned)pattern, rounding,
        ok ? "PASS" : "FAIL", code
    );

    return ok;
}

int main(void)
{
    unsigned char patterns[] = {
        0x00, 0xA5, 0xFF
    };

    struct {
        const char *name;
        Solver fn;
    } solvers[] = {
        {"C", solve_c},
        {"NASM", solve_asm},
        {"Inline", solve_inline}
    };

    int passed = 0;
    int total = 0;

    for (size_t s = 0; s < 3; ++s) {
        for (size_t p = 0; p < 3; ++p) {
            for (unsigned r = 0; r < 4; ++r) {
                passed += run_test(
                    solvers[s].fn,
                    solvers[s].name,
                    patterns[p], r
                );

                ++total;
            }
        }
    }

    printf("\nPassed: %d\n", passed);
    printf("Failed: %d\n", total - passed);

    return passed != total;
}
