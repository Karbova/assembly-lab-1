
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <inttypes.h>
#include <string.h>
#include <errno.h>
#include <time.h>

#include "lab.h"
#include "rng.h"

#ifdef ENABLE_LOG
    #define LOG_MSG(...) do { \
        fprintf(stderr, "[LOG] "); \
        fprintf(stderr, __VA_ARGS__); \
        fputc('\n', stderr); \
    } while (0)
#else
    #define LOG_MSG(...) ((void)0)
#endif

#if !defined(INPUT_RANDOM) && !defined(INPUT_CONSOLE) && !defined(INPUT_FILE)
    #error "No input mode selected"
#endif

typedef LabResult (*Solver)(const LabInput *);

#if defined(IMPL_C)
    #define SELECTED_SOLVER solve_c
    #define SELECTED_IMPL "c"
#elif defined(IMPL_INLINE)
    #define SELECTED_SOLVER solve_inline
    #define SELECTED_IMPL "inline"
#elif defined(IMPL_ASM)
    #define SELECTED_SOLVER solve_asm
    #define SELECTED_IMPL "asm"
#else
    #error "No solver implementation selected"
#endif

static void usage(const char *name)
{
    printf(
        "Usage: %s rows cols del_row del_col "
        "[options]\n"
        "Options:\n"
        "  --seed N\n"
        "  --min N\n"
        "  --max N\n"
        "  --impl NAME (must match build implementation)\n"
        "  --inplace\n"
        "  --quiet\n",
        name
    );
}

static int parse_u64(const char *s, uint64_t *out)
{
    char *end;

    if (!s || *s < '0' || *s > '9')
        return 0;

    errno = 0;
    uintmax_t v = strtoumax(s, &end, 10);

    if (errno || *end || v > UINT64_MAX)
        return 0;

    *out = (uint64_t)v;
    return 1;
}

static int parse_i32(const char *s, int32_t *out)
{
    char *end;

    errno = 0;
    intmax_t v = strtoimax(s, &end, 10);

    if (errno || end == s || *end ||
        v < INT32_MIN || v > INT32_MAX)
        return 0;

    *out = (int32_t)v;
    return 1;
}

static void print_matrix(
    const int32_t *a,
    size_t rows,
    size_t cols)
{
    if (rows == 0 || cols == 0) {
        puts("(empty)");
        return;
    }

    for (size_t i = 0; i < rows; i++) {
        for (size_t j = 0; j < cols; j++) {
            printf("%12" PRId32, a[i * cols + j]);
        }

        putchar('\n');
    }
}

static void progress(size_t done, void *ctx)
{
    size_t *last = ctx;
    *last = done;
    LOG_MSG("Processed elements: %zu", done);
}

int main(int argc, char **argv)
{
    if (argc == 2 && !strcmp(argv[1], "--help")) {
        usage(argv[0]);
        return 0;
    }

    if (argc < 5) {
        usage(argv[0]);
        return 1;
    }

    uint64_t rows, cols, dr, dc;

    if (!parse_u64(argv[1], &rows) ||
        !parse_u64(argv[2], &cols) ||
        !parse_u64(argv[3], &dr) ||
        !parse_u64(argv[4], &dc)) {
        fprintf(stderr, "Invalid dimensions or indices\n");
        return 1;
    }

    uint64_t seed = (uint64_t)time(NULL);
    int32_t min = -100;
    int32_t max = 100;

    #ifdef INPUT_FILE
    const char *input_path = "matrix.txt";
#endif

    int inplace = 0;
    int quiet = 0;

    Solver solve = SELECTED_SOLVER;
    const char *impl = SELECTED_IMPL;

    for (int i = 5; i < argc; i++) {
        if (!strcmp(argv[i], "--inplace")) {
            inplace = 1;
        }
        else if (!strcmp(argv[i], "--quiet")) {
            quiet = 1;
        }
        #ifdef INPUT_FILE
        else if (!strcmp(argv[i], "--file") &&
                 i + 1 < argc) {
            input_path = argv[++i];
        }
#endif
        else if (!strcmp(argv[i], "--seed") &&
                 i + 1 < argc) {
            if (!parse_u64(argv[++i], &seed))
                goto badarg;
        }
        else if (!strcmp(argv[i], "--min") &&
                 i + 1 < argc) {
            if (!parse_i32(argv[++i], &min))
                goto badarg;
        }
        else if (!strcmp(argv[i], "--max") &&
                 i + 1 < argc) {
            if (!parse_i32(argv[++i], &max))
                goto badarg;
        }
        else if (!strcmp(argv[i], "--impl") &&
                 i + 1 < argc) {
            if (strcmp(argv[++i], impl) != 0) {
                fprintf(stderr,
                        "This build supports only %s\n",
                        impl);
                goto badarg;
            }
        }
        else {
            goto badarg;
        }
    }

    if (min > max)
        goto badarg;

    if (!rows || !cols || dr >= rows || dc >= cols)
        goto badarg;

    if (rows > SIZE_MAX / sizeof(int32_t) / cols) {
        fprintf(stderr, "LAB_EOVERFLOW\n");
        return LAB_EOVERFLOW;
    }

    LOG_MSG("Matrix dimensions: %" PRIu64 " x %" PRIu64,
            rows, cols);
    LOG_MSG("Delete row: %" PRIu64 ", column: %" PRIu64,
            dr, dc);

    size_t n = rows * cols;
    size_t out_n = (rows - 1) * (cols - 1);

    int32_t *src = malloc(n * sizeof(*src));

    if (!src) {
        fprintf(stderr, "Allocation failed\n");
        return 1;
    }

    int32_t *dst = inplace ? src :
        malloc((out_n ? out_n : 1) * sizeof(*dst));

    if (!dst) {
        free(src);
        fprintf(stderr, "Allocation failed\n");
        return 1;
    }

#if defined(INPUT_RANDOM)
    printf("Input: random\n");
    printf("Seed: %" PRIu64 "\n", seed);

    uint64_t state = seed;
    for (size_t i = 0; i < n; i++)
        src[i] = random_range(&state, min, max);

#else
    FILE *stream = stdin;

#ifdef INPUT_FILE
    printf("Input: file\n");
    stream = fopen(input_path, "r");

    if (!stream) {
        perror(input_path);
        if (!inplace)
            free(dst);
        free(src);
        return 1;
    }
#else
    printf("Input: console\n");
    fprintf(stderr, "Enter %zu matrix elements:\n", n);
#endif

    for (size_t i = 0; i < n; i++) {
        char token[128];

        if (fscanf(stream, "%127s", token) != 1 ||
            !parse_i32(token, &src[i])) {
            fprintf(stderr, "Invalid matrix element %zu\n", i);

            if (stream != stdin)
                fclose(stream);

            if (!inplace)
                free(dst);

            free(src);
            return LAB_EBADARG;
        }
    }

    if (stream != stdin)
        fclose(stream);
#endif

    printf("Implementation: %s\n", impl);
    printf("Mode: %s\n", inplace ? "in-place" : "new");

    if (!quiet) {
        puts("Original matrix:");
        print_matrix(src, rows, cols);
    }

    size_t processed = 0;

    LabInput input = {
        .tag = LAB_TAG,
        .rows = rows,
        .cols = cols,
        .del_row = dr,
        .del_col = dc,
        .src = src,
        .dst = dst,
        .progress = progress,
        .ctx = &processed
    };

    LOG_MSG("Selected implementation: %s", impl);
    LOG_MSG("Starting matrix processing");

    LabResult result = solve(&input);

    LOG_MSG("Processing finished, status: %d",
            result.status);

    printf("Status: %d\n", result.status);

    if (result.status == LAB_OK) {
        printf("Result dimensions: %zu x %zu\n",
               result.rows, result.cols);

        printf("Processed: %zu\n", processed);

        if (!quiet) {
            puts("Result matrix:");
            print_matrix(dst, result.rows, result.cols);
        }
    }

    if (!inplace)
        free(dst);

    free(src);

    LOG_MSG("Memory released");
    return result.status;

badarg:
    fprintf(stderr, "LAB_EBADARG: invalid arguments\n");
    return LAB_EBADARG;
}
