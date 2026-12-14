
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>

#include "lab.h"
#include "rng.h"

typedef LabResult (*Solver)(const LabInput *);

typedef struct {
    size_t last;
    size_t calls;
    size_t total;
    int error;
} ProgressState;

extern void hostile_callback(size_t done, void *ctx);

void record_progress(size_t done, void *ctx)
{
    ProgressState *s = ctx;

    if (done < s->last)
        s->error = 1;

    if (done - s->last > LAB_BLOCK)
        s->error = 1;

    if (done > s->total)
        s->error = 1;

    s->last = done;
    s->calls++;
}

static int run_test(
    Solver solve,
    const char *name,
    size_t rows,
    size_t cols,
    int inplace)
{
    size_t n = rows * cols;
    size_t total = (rows - 1) * (cols - 1);

    int32_t *src = malloc(n * sizeof(int32_t));
    int32_t *dst = malloc(
        (total ? total : 1) * sizeof(int32_t)
    );
    int32_t *expected = malloc(
        (total ? total : 1) * sizeof(int32_t)
    );

    if (!src || !dst || !expected) {
        free(src);
        free(dst);
        free(expected);
        return 0;
    }

    uint64_t seed = 12345;

    for (size_t i = 0; i < n; i++)
        src[i] = random_value(&seed);

    size_t k = 0;

    for (size_t i = 1; i < rows; i++) {
        for (size_t j = 1; j < cols; j++) {
            expected[k++] = src[i * cols + j];
        }
    }

    ProgressState state = {
        .last = 0,
        .calls = 0,
        .total = total,
        .error = 0
    };

    LabInput p = {
        .tag = LAB_TAG,
        .rows = rows,
        .cols = cols,
        .del_row = 0,
        .del_col = 0,
        .src = src,
        .dst = inplace ? src : dst,
        .progress = hostile_callback,
        .ctx = &state
    };

    LabResult r = solve(&p);

    size_t expected_calls = total ?
        (total + LAB_BLOCK - 1) / LAB_BLOCK : 1;

    int ok =
        r.status == LAB_OK &&
        r.rows == rows - 1 &&
        r.cols == cols - 1 &&
        state.error == 0 &&
        state.last == total &&
        state.calls == expected_calls &&
        memcmp(p.dst, expected,
               total * sizeof(int32_t)) == 0;

    printf(
        "%s %zux%zu %s: %s "
        "(calls=%zu, done=%zu)\n",
        name, rows, cols,
        inplace ? "in-place" : "new",
        ok ? "PASS" : "FAIL",
        state.calls, state.last
    );

    free(src);
    free(dst);
    free(expected);

    return ok;
}

int main(void)
{
    Solver solvers[] = {
        solve_c,
        solve_asm,
        solve_inline
    };

    const char *names[] = {
        "C", "NASM", "Inline"
    };

    size_t sizes[][2] = {
        {1, 1},
        {2, 2},
        {2, 4096},
        {2, 4097},
        {2, 4098},
        {129, 129},
        {1000, 1000}
    };

    int passed = 0;
    int failed = 0;

    for (size_t s = 0; s < 3; s++) {
        for (size_t i = 0; i < 7; i++) {
            for (int mode = 0; mode < 2; mode++) {
                if (run_test(
                    solvers[s], names[s],
                    sizes[i][0], sizes[i][1],
                    mode))
                    passed++;
                else
                    failed++;
            }
        }
    }

    printf("\nPassed: %d\n", passed);
    printf("Failed: %d\n", failed);

    return failed != 0;
}
