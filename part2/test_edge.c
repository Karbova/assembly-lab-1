
#include <stdio.h>
#include <stdint.h>
#include <string.h>

#include "lab.h"

typedef LabResult (*Solver)(const LabInput *);

static int passed = 0;
static int failed = 0;

static void check(const char *name, int condition)
{
    printf("%s: %s\n",
           name, condition ? "PASS" : "FAIL");

    if (condition)
        passed++;
    else
        failed++;
}

static void run_tests(Solver solve, const char *name)
{
    printf("\n=== %s ===\n", name);

    int32_t src[9] = {
        INT32_MIN, 0, INT32_MAX,
        -1, 5, 6,
        7, 8, 9
    };

    int32_t dst[9];
    int32_t saved[9];

    memset(dst, 0xA5, sizeof(dst));
    memcpy(saved, dst, sizeof(dst));

    LabInput base = {
        .tag = LAB_TAG,
        .rows = 3,
        .cols = 3,
        .del_row = 1,
        .del_col = 1,
        .src = src,
        .dst = dst
    };

    LabInput p = base;
    LabResult r = solve(&p);

    check("Extreme int32 values",
          r.status == LAB_OK &&
          r.rows == 2 &&
          r.cols == 2 &&
          dst[0] == INT32_MIN &&
          dst[1] == INT32_MAX &&
          dst[2] == 7 &&
          dst[3] == 9);

    p = base;
    p.rows = 1;
    p.cols = 1;
    p.del_row = 0;
    p.del_col = 0;

    r = solve(&p);

    check("Matrix 1x1",
          r.status == LAB_OK &&
          r.rows == 0 &&
          r.cols == 0);

    p = base;
    p.rows = 1;
    p.del_row = 0;

    r = solve(&p);

    check("Matrix 1x3",
          r.status == LAB_OK &&
          r.rows == 0 &&
          r.cols == 2);

    p = base;
    p.cols = 1;
    p.del_col = 0;

    r = solve(&p);

    check("Matrix 3x1",
          r.status == LAB_OK &&
          r.rows == 2 &&
          r.cols == 0);

    memcpy(dst, saved, sizeof(dst));

    p = base;
    p.rows = 0;
    p.del_row = 0;

    r = solve(&p);

    check("Zero rows",
          r.status == LAB_EBADARG &&
          memcmp(dst, saved, sizeof(dst)) == 0);

    p = base;
    p.cols = 0;
    p.del_col = 0;

    r = solve(&p);

    check("Zero columns",
          r.status == LAB_EBADARG &&
          memcmp(dst, saved, sizeof(dst)) == 0);

    p = base;
    p.del_row = 3;

    r = solve(&p);

    check("Invalid row",
          r.status == LAB_EBADARG &&
          memcmp(dst, saved, sizeof(dst)) == 0);

    p = base;
    p.del_col = 3;

    r = solve(&p);

    check("Invalid column",
          r.status == LAB_EBADARG &&
          memcmp(dst, saved, sizeof(dst)) == 0);

    p = base;
    p.tag = LAB_TAG + 1;

    r = solve(&p);

    check("Invalid tag",
          r.status == LAB_EBADARG &&
          memcmp(dst, saved, sizeof(dst)) == 0);

    r = solve(NULL);

    check("NULL input",
          r.status == LAB_EBADARG);

    p = base;
    p.src = NULL;

    r = solve(&p);

    check("NULL source",
          r.status == LAB_EBADARG &&
          memcmp(dst, saved, sizeof(dst)) == 0);

    p = base;
    p.dst = NULL;

    r = solve(&p);

    check("NULL destination",
          r.status == LAB_EBADARG);

    p = base;
    p.rows = SIZE_MAX;
    p.cols = 2;
    p.del_row = 0;
    p.del_col = 0;

    r = solve(&p);

    check("Size overflow",
          r.status == LAB_EOVERFLOW &&
          memcmp(dst, saved, sizeof(dst)) == 0);
}

int main(void)
{
    run_tests(solve_c, "C");
    run_tests(solve_asm, "NASM");
    run_tests(solve_inline, "Inline");

    printf("\nPassed: %d\n", passed);
    printf("Failed: %d\n", failed);

    return failed != 0;
}
