
#define _POSIX_C_SOURCE 200809L

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>

#include "lab.h"
#include "rng.h"

#define REPEATS 10
#define WARMUP 2

typedef LabResult (*Solver)(const LabInput *);

static volatile uint64_t checksum;

static double now(void)
{
    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC, &t);

    return t.tv_sec + t.tv_nsec / 1e9;
}

static int compare_double(const void *a, const void *b)
{
    double x = *(const double *)a;
    double y = *(const double *)b;

    return (x > y) - (x < y);
}

static void benchmark(const char *name, Solver solver,
                      size_t rows, size_t cols)
{
    size_t count = rows * cols;
    size_t total = (rows - 1) * (cols - 1);

    int32_t *src = malloc(count * sizeof(int32_t));
    int32_t *dst = malloc(total * sizeof(int32_t));

    if (!src || !dst) {
        fprintf(stderr, "Allocation failed\n");
        exit(1);
    }

    uint64_t seed = 12345;

    for (size_t i = 0; i < count; ++i)
        src[i] = random_value(&seed);

    LabInput input = {
        .tag = LAB_TAG,
        .rows = rows,
        .cols = cols,
        .del_row = rows / 2,
        .del_col = cols / 2,
        .src = src,
        .dst = dst,
        .progress = NULL,
        .ctx = NULL
    };

    double times[REPEATS];
    double sum = 0;

    size_t batch = count <= 4096 ? 1000 : 1;

    for (int k = -WARMUP; k < REPEATS; ++k) {
        LabResult result;

        double start = now();

        for (size_t j = 0; j < batch; ++j)
            result = solver(&input);

        double elapsed = (now() - start) / batch;

        if (result.status != LAB_OK ||
            result.rows != rows - 1 ||
            result.cols != cols - 1) {
            fprintf(stderr, "Incorrect result\n");
            exit(1);
        }

        size_t pos = 0;

        for (size_t i = 0; i < rows; ++i) {
            if (i == input.del_row)
                continue;

            for (size_t j = 0; j < cols; ++j) {
                if (j == input.del_col)
                    continue;

                if (dst[pos] != src[i * cols + j]) {
                    fprintf(stderr, "Data mismatch\n");
                    exit(1);
                }

                checksum += (uint32_t)dst[pos];
                ++pos;
            }
        }

        if (k >= 0) {
            times[k] = elapsed;
            sum += elapsed;
        }
    }

    qsort(times, REPEATS, sizeof(double),
          compare_double);

    double median =
        (times[REPEATS / 2 - 1] +
         times[REPEATS / 2]) / 2;

    printf("%s | %zux%zu\n", name, rows, cols);

    printf("Min:    %.6f ms\n", times[0] * 1000);
    printf("Max:    %.6f ms\n",
           times[REPEATS - 1] * 1000);
    printf("Mean:   %.6f ms\n",
           sum / REPEATS * 1000);
    printf("Median: %.6f ms\n", median * 1000);

    printf("Spread: %.2f%%\n\n",
           (times[REPEATS - 1] - times[0])
           / median * 100);

    free(src);
    free(dst);
}

LabResult solve_gcc_O0(const LabInput *);
LabResult solve_gcc_O1(const LabInput *);
LabResult solve_gcc_O2(const LabInput *);
LabResult solve_gcc_O3(const LabInput *);

LabResult solve_clang_O0(const LabInput *);
LabResult solve_clang_O1(const LabInput *);
LabResult solve_clang_O2(const LabInput *);
LabResult solve_clang_O3(const LabInput *);


int main(void)
{
    struct {
        const char *name;
        Solver solver;
    } implementations[] = {
        {"GCC -O0", solve_gcc_O0},
        {"GCC -O1", solve_gcc_O1},
        {"GCC -O2", solve_gcc_O2},
        {"GCC -O3", solve_gcc_O3},

        {"Clang -O0", solve_clang_O0},
        {"Clang -O1", solve_clang_O1},
        {"Clang -O2", solve_clang_O2},
        {"Clang -O3", solve_clang_O3},

        {"NASM", solve_asm},
        {"Inline", solve_inline}
    };

    size_t sizes[] = {64, 8192};

    for (size_t s = 0; s < 2; ++s) {
        for (size_t i = 0;
             i < sizeof(implementations) /
                 sizeof(implementations[0]);
             ++i) {

            benchmark(
                implementations[i].name,
                implementations[i].solver,
                sizes[s],
                sizes[s]
            );

            fflush(stdout);
        }
    }

    printf("Checksum: %llu\n",
           (unsigned long long)checksum);

    return 0;
}
