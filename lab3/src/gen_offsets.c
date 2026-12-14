
#include <stdio.h>
#include <stddef.h>
#include "lab.h"

#define FIELD(type, field, name) \
    printf("%%define " #name " %zu\n", \
           offsetof(type, field))

int main(void)
{
    FIELD(LabInput, tag, IN_TAG);
    FIELD(LabInput, rows, IN_ROWS);
    FIELD(LabInput, cols, IN_COLS);
    FIELD(LabInput, del_row, IN_DEL_ROW);
    FIELD(LabInput, del_col, IN_DEL_COL);
    FIELD(LabInput, src, IN_SRC);
    FIELD(LabInput, dst, IN_DST);
    FIELD(LabInput, progress, IN_PROGRESS);
    FIELD(LabInput, ctx, IN_CTX);

    FIELD(LabResult, status, OUT_STATUS);
    FIELD(LabResult, rows, OUT_ROWS);
    FIELD(LabResult, cols, OUT_COLS);

    printf("%%define INPUT_SIZE %zu\n", sizeof(LabInput));
    printf("%%define RESULT_SIZE %zu\n", sizeof(LabResult));

    printf("%%define TAG_VALUE %u\n", LAB_TAG);
    printf("%%define BLOCK_SIZE %u\n", LAB_BLOCK);

    printf("%%define STATUS_OK %d\n", LAB_OK);
    printf("%%define STATUS_EMPTY %d\n", LAB_EEMPTY);
    printf("%%define STATUS_OVERFLOW %d\n", LAB_EOVERFLOW);
    printf("%%define STATUS_BADARG %d\n", LAB_EBADARG);

    return 0;
}
