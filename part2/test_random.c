
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdlib.h>

#include "lab.h"
#include "rng.h"

#define TESTS 100000
#define MAX_DIM 32
#define CAPACITY (MAX_DIM * MAX_DIM)

typedef LabResult (*Solver)(const LabInput *);

static int check_case(
    Solver solve,
    const int32_t *original,
    size_t rows,
    size_t cols,
    size_t dr,
    size_t dc,
    int inplace)
{
    int32_t src[CAPACITY];
    int32_t dst[CAPACITY];
    int32_t expected[CAPACITY];

    size_t n = rows * cols;
    size_t k = 0;

    memcpy(src, original, n * sizeof(int32_t));
    memset(dst, 0xA5, sizeof(dst));

    /* Independent reference */
    for (size_t i = 0; i < rows; i++) {
        for (size_t j = 0; j < cols; j++) {
            if (i != dr && j != dc)
                expected[k++] = original[i * cols + j];
        }
    }

    LabInput p = {
        .tag = LAB_TAG,
        .rows = rows,
        .cols = cols,
        .del_row = dr,
        .del_col = dc,
        .src = src,
        .dst = inplace ? src : dst
    };

    LabResult r = solve(&p);

    if (r.status != LAB_OK)
        return 0;

    if (r.rows != rows - 1 ||
        r.cols != cols - 1)
        return 0;

    if (memcmp(p.dst, expected,
               k * sizeof(int32_t)) != 0)
        return 0;

    if (!inplace &&
        memcmp(src, original,
               n * sizeof(int32_t)) != 0)
        return 0;

    return 1;
}

int main(void)
{
    uint64_t seed = 123456789;

    Solver solvers[] = {
        solve_c,
        solve_asm,
        solve_inline
    };

    const char *names[] = {
        "C",
        "NASM",
        "Inline"
    };

    int32_t original[CAPACITY];

    size_t passed[3][2] = {{0}};

    for (size_t t = 0; t < TESTS; t++) {
        size_t rows = splitmix64(&seed) % MAX_DIM + 1;
        size_t cols = splitmix64(&seed) % MAX_DIM + 1;

        size_t dr = splitmix64(&seed) % rows;
        size_t dc = splitmix64(&seed) % cols;

        for (size_t i = 0; i < rows * cols; i++) {
            original[i] = random_range(
                &seed, INT32_MIN, INT32_MAX
            );
        }

        for (size_t s = 0; s < 3; s++) {
            for (int mode = 0; mode < 2; mode++) {

                if (!check_case(
                    solvers[s], original,
                    rows, cols, dr, dc, mode)) {

                    printf(
                        "FAIL: test=%zu impl=%s "
                        "inplace=%d rows=%zu cols=%zu "
                        "dr=%zu dc=%zu\n",
                        t, names[s], mode,
                        rows, cols, dr, dc
                    );

                    return 1;
                }

                passed[s][mode]++;
            }
        }

        if ((t + 1) % 10000 == 0)
            printf("Progress: %zu/%d\n", t + 1, TESTS);
    }

    puts("\nTest results:");

    for (size_t s = 0; s < 3; s++) {
        printf("%s new matrix: %zu/%d PASS\n",
               names[s], passed[s][0], TESTS);

        printf("%s in-place: %zu/%d PASS\n",
               names[s], passed[s][1], TESTS);
    }

    printf("\nTotal: %d/%d PASS\n",
           TESTS * 6, TESTS * 6);

    return 0;
}
