
#include <stddef.h>
#include <stdint.h>

void copy_int(int32_t *dst, const int32_t *src, int n)
{
    for (int i = 0; i < n; ++i) {
        dst[i] = src[i];
    }
}

void copy_unsigned(int32_t *dst, const int32_t *src,
                   unsigned n)
{
    for (unsigned i = 0; i < n; ++i) {
        dst[i] = src[i];
    }
}

void copy_size_t(int32_t *dst, const int32_t *src,
                 size_t n)
{
    for (size_t i = 0; i < n; ++i) {
        dst[i] = src[i];
    }
}
