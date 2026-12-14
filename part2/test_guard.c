
#define _GNU_SOURCE

#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/mman.h>
#include <sys/wait.h>

#include "lab.h"

typedef LabResult (*Solver)(const LabInput *);

typedef struct {
    void *mapping;
    size_t mapping_size;
    int32_t *data;
} GuardBuffer;

static GuardBuffer guard_alloc(
    size_t count, int right)
{
    size_t page = (size_t)sysconf(_SC_PAGESIZE);
    size_t bytes = count * sizeof(int32_t);

    size_t usable =
        ((bytes + page - 1) / page) * page;

    if (usable == 0)
        usable = page;

    size_t total = usable + 2 * page;

    unsigned char *mem = mmap(
        NULL, total,
        PROT_READ | PROT_WRITE,
        MAP_PRIVATE | MAP_ANONYMOUS,
        -1, 0
    );

    if (mem == MAP_FAILED) {
        perror("mmap");
        exit(1);
    }

    if (mprotect(mem, page, PROT_NONE) != 0 ||
        mprotect(mem + page + usable,
                 page, PROT_NONE) != 0) {
        perror("mprotect");
        munmap(mem, total);
        exit(1);
    }

    GuardBuffer b = {
        .mapping = mem,
        .mapping_size = total,
        .data = (int32_t *)(
            right
            ? mem + page + usable - bytes
            : mem + page
        )
    };

    return b;
}

static void guard_free(GuardBuffer b)
{
    munmap(b.mapping, b.mapping_size);
}

static int run_case(
    Solver solve,
    size_t rows,
    size_t cols,
    size_t dr,
    size_t dc,
    int right,
    int inplace)
{
    size_t n = rows * cols;
    size_t total = (rows - 1) * (cols - 1);

    GuardBuffer src = guard_alloc(n, right);
    GuardBuffer dst = guard_alloc(total, right);

    int32_t *expected = malloc(
        (total ? total : 1) * sizeof(int32_t)
    );

    if (!expected)
        exit(1);

    for (size_t i = 0; i < n; i++)
        src.data[i] = (int32_t)i - 100;

    size_t k = 0;

    for (size_t i = 0; i < rows; i++) {
        for (size_t j = 0; j < cols; j++) {
            if (i != dr && j != dc)
                expected[k++] =
                    src.data[i * cols + j];
        }
    }

    LabInput p = {
        .tag = LAB_TAG,
        .rows = rows,
        .cols = cols,
        .del_row = dr,
        .del_col = dc,
        .src = src.data,
        .dst = inplace ? src.data : dst.data
    };

    LabResult r = solve(&p);

    int ok =
        r.status == LAB_OK &&
        r.rows == rows - 1 &&
        r.cols == cols - 1;

    if (total != 0 &&
        memcmp(p.dst, expected,
               total * sizeof(int32_t)) != 0)
        ok = 0;

    free(expected);
    guard_free(src);
    guard_free(dst);

    return ok;
}

static int isolated_test(
    Solver solve,
    const char *name,
    size_t rows,
    size_t cols,
    size_t dr,
    size_t dc,
    int right,
    int inplace)
{
    fflush(stdout);

    pid_t pid = fork();

    if (pid < 0) {
        perror("fork");
        return 0;
    }

    if (pid == 0) {
        alarm(10);

        int ok = run_case(
            solve, rows, cols,
            dr, dc, right, inplace
        );

        _exit(ok ? 0 : 1);
    }

    int status;

    if (waitpid(pid, &status, 0) < 0) {
        perror("waitpid");
        return 0;
    }

    int ok =
        WIFEXITED(status) &&
        WEXITSTATUS(status) == 0;

    printf(
        "%s %zux%zu row=%zu col=%zu "
        "%s %s: %s",
        name, rows, cols, dr, dc,
        right ? "right" : "left",
        inplace ? "in-place" : "new",
        ok ? "PASS" : "FAIL"
    );

    if (WIFSIGNALED(status))
        printf(" (signal=%d)", WTERMSIG(status));

    putchar('\n');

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
        {1, 5},
        {5, 1},
        {2, 2},
        {3, 5},
        {17, 19},
        {129, 129}
    };

    int passed = 0;
    int failed = 0;

    for (size_t s = 0; s < 3; s++) {
        for (size_t i = 0; i < 7; i++) {
            size_t rows = sizes[i][0];
            size_t cols = sizes[i][1];

            for (int edge = 0; edge < 2; edge++) {
                size_t dr = edge ? rows - 1 : 0;
                size_t dc = edge ? cols - 1 : 0;

                for (int right = 0; right < 2; right++) {
                    for (int mode = 0; mode < 2; mode++) {
                        if (isolated_test(
                            solvers[s], names[s],
                            rows, cols, dr, dc,
                            right, mode))
                            passed++;
                        else
                            failed++;
                    }
                }
            }
        }
    }

    printf("\nPassed: %d\n", passed);
    printf("Failed: %d\n", failed);

    return failed != 0;
}

