#ifndef RNG_H
#define RNG_H

#include <stdint.h>

static inline uint64_t splitmix64(uint64_t *state)
{
    uint64_t z = (*state += UINT64_C(0x9e3779b97f4a7c15));

    z = (z ^ (z >> 30)) * UINT64_C(0xbf58476d1ce4e5b9);
    z = (z ^ (z >> 27)) * UINT64_C(0x94d049bb133111eb);

    return z ^ (z >> 31);
}

static inline int32_t random_range(
    uint64_t *state,
    int32_t min,
    int32_t max)
{
    uint64_t range =
        (uint64_t)((int64_t)max - (int64_t)min) + 1;

    uint64_t threshold = (UINT64_C(0) - range) % range;
    uint64_t x;

    do {
        x = splitmix64(state);
    } while (x < threshold);

    return (int32_t)((int64_t)min +
                     (int64_t)(x % range));
}

static inline int32_t random_value(uint64_t *state)
{
    return random_range(state, -100, 100);
}

#endif


/* Header dependency experiment. */
