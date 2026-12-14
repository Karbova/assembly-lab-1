
#include <stdio.h>
#include "lab.h"

typedef LabResult (*Solver)(const LabInput *);

extern int abi_check(
    Solver fn,
    const LabInput *input,
    LabResult *result
);

extern LabResult bad_register(const LabInput *);
extern LabResult bad_df(const LabInput *);
extern LabResult bad_sse(const LabInput *);
extern LabResult bad_fpu(const LabInput *);
extern LabResult bad_result(const LabInput *);

int main(void)
{
    struct {
        const char *name;
        Solver fn;
        int expected;
    } tests[] = {
        {"Register violation", bad_register, 2},
        {"DF violation", bad_df, 4},
        {"SSE violation", bad_sse, 8},
        {"FPU violation", bad_fpu, 16},
        {"Result pointer violation", bad_result, 32}
    };

    LabInput input = {0};
    LabResult result = {0};

    int passed = 0;
    int total = sizeof(tests) / sizeof(tests[0]);

    for (int i = 0; i < total; ++i) {
        int code = abi_check(
            tests[i].fn,
            &input,
            &result
        );

        int ok = code == tests[i].expected;

        printf(
            "%s: %s (expected=%d, actual=%d)\n",
            tests[i].name,
            ok ? "PASS" : "FAIL",
            tests[i].expected,
            code
        );

        passed += ok;
    }

    printf("\nPassed: %d\n", passed);
    printf("Failed: %d\n", total - passed);

    return passed != total;
}
