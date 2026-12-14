
#include <stdio.h>
#include <stdint.h>
#include "rng.h"

#define ROWS 4
#define COLS 4

int main(void)
{
    int32_t matrix[ROWS][COLS];
    int32_t result[ROWS - 1][COLS - 1];

    uint64_t seed = 12345;

    size_t del_row = 1;
    size_t del_col = 2;

    for (size_t i = 0; i < ROWS; i++) {
        for (size_t j = 0; j < COLS; j++) {
            matrix[i][j] = random_value(&seed);
        }
    }

    printf("Original matrix:\n");

    for (size_t i = 0; i < ROWS; i++) {
        for (size_t j = 0; j < COLS; j++) {
            printf("%5d", matrix[i][j]);
        }
        printf("\n");
    }

    size_t r = 0;

    for (size_t i = 0; i < ROWS; i++) {
        if (i == del_row)
            continue;

        size_t c = 0;

        for (size_t j = 0; j < COLS; j++) {
            if (j == del_col)
                continue;

            result[r][c] = matrix[i][j];
            c++;
        }

        r++;
    }

    printf("\nDeleted row: %zu\n", del_row);
    printf("Deleted column: %zu\n", del_col);

    printf("\nResult matrix:\n");

    for (size_t i = 0; i < ROWS - 1; i++) {
        for (size_t j = 0; j < COLS - 1; j++) {
            printf("%5d", result[i][j]);
        }
        printf("\n");
    }

    return 0;
}
