
#include "lab.h"

static inline void copy_block(
    int32_t *dst,
    const int32_t *src,
    size_t n)
{
    __asm__ volatile (
        "cld\n\t"
        "rep movsl"
        : "+D"(dst), "+S"(src), "+c"(n)
        :
        : "memory", "cc"
    );
}

LabResult solve_inline(const LabInput *p)
{
    LabResult result = {LAB_EBADARG, 0, 0};

    if (!p || p->tag != LAB_TAG)
        return result;

    if (p->del_row >= p->rows ||
        p->del_col >= p->cols)
        return result;

    if (p->rows > SIZE_MAX / sizeof(int32_t) / p->cols) {
        result.status = LAB_EOVERFLOW;
        return result;
    }

    result.rows = p->rows - 1;
    result.cols = p->cols - 1;

    if (result.rows == 0 || result.cols == 0) {
        result.status = LAB_OK;

        if (p->progress)
            p->progress(0, p->ctx);

        return result;
    }

    if (!p->src || !p->dst)
        return (LabResult){LAB_EBADARG, 0, 0};

    size_t done = 0;
    size_t pending = 0;

    for (size_t i = 0; i < p->rows; i++) {
        if (i == p->del_row)
            continue;

        for (size_t part = 0; part < 2; part++) {
            size_t start = part == 0 ? 0 :
                           p->del_col + 1;

            size_t len = part == 0 ? p->del_col :
                         p->cols - p->del_col - 1;

            while (len > 0) {
                size_t n = LAB_BLOCK - pending;

                if (n > len)
                    n = len;

                copy_block(
                    p->dst + done,
                    p->src + i * p->cols + start,
                    n
                );

                done += n;
                start += n;
                len -= n;
                pending += n;

                if (pending == LAB_BLOCK) {
                    if (p->progress)
                        p->progress(done, p->ctx);

                    pending = 0;
                }
            }
        }
    }

    if (pending && p->progress)
        p->progress(done, p->ctx);

    result.status = LAB_OK;

    return result;
}
