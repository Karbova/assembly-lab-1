
#ifndef LAB_H
#define LAB_H

#include <stdint.h>
#include <stddef.h>

#define LAB_TAG 11
#define LAB_BLOCK 4096

enum {
    LAB_OK = 0,
    LAB_EEMPTY = 1,
    LAB_EOVERFLOW = 2,
    LAB_EBADARG = 3
};

typedef void (*lab_progress)(size_t done, void *ctx);

typedef struct {
    uint32_t tag;
    size_t rows;
    size_t cols;
    size_t del_row;
    size_t del_col;
    int32_t *src;
    int32_t *dst;
    lab_progress progress;
    void *ctx;
} LabInput;

typedef struct {
    int status;
    size_t rows;
    size_t cols;
} LabResult;

LabResult solve_c(const LabInput *p);
LabResult solve_asm(const LabInput *p);
LabResult solve_inline(const LabInput *p);

#endif

/* Shared header dependency experiment. */
