
#include <stdint.h>

uint8_t solve_c(uint16_t x)
{
    unsigned int count = 0;

    for (unsigned int i = 0; i < 16; i++) {
        count += x & 1u;
        x >>= 1;
    }

    return count == 8;
}
