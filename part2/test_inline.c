
#include <stdio.h>
#include <string.h>
#include "lab.h"

int main(void)
{
    int32_t src[16] = {
        -32,  62, -43, 20,
        -52, -24,  76, 43,
         72, -75,  55, 65,
        -84, -92,  -3, 44
    };

    int32_t dst[9];

    int32_t expected[9] = {
        -32,  62, 20,
         72, -75, 65,
        -84, -92, 44
    };

    LabInput p = {
        .tag = LAB_TAG,
        .rows = 4,
        .cols = 4,
        .del_row = 1,
        .del_col = 2,
        .src = src,
        .dst = dst
    };

    LabResult r = solve_inline(&p);

    int ok1 = r.status == LAB_OK &&
              r.rows == 3 && r.cols == 3 &&
              memcmp(dst, expected, sizeof(expected)) == 0;

    printf("New matrix: %s\n", ok1 ? "PASS" : "FAIL");

    p.dst = src;

    r = solve_inline(&p);

    int ok2 = r.status == LAB_OK &&
              r.rows == 3 && r.cols == 3 &&
              memcmp(src, expected, sizeof(expected)) == 0;

    printf("In-place: %s\n", ok2 ? "PASS" : "FAIL");

    p.del_row = 10;

    r = solve_inline(&p);

    int ok3 = r.status == LAB_EBADARG;

    printf("Invalid row: %s\n", ok3 ? "PASS" : "FAIL");

    return !(ok1 && ok2 && ok3);
}
