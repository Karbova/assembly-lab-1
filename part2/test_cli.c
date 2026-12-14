
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/wait.h>

static int passed = 0;
static int failed = 0;

static void test(
    const char *name,
    const char *args,
    int expected_code,
    const char *expected1,
    const char *expected2,
    const char *expected3)
{
    char command[2048];
    char output[16384];

    snprintf(
        command, sizeof(command),
        "timeout -k 1s 10s ./lab %s "
        "> cli_case_output.txt 2>&1",
        args
    );

    int status = system(command);
    int code = -1;

    if (status != -1 && WIFEXITED(status))
        code = WEXITSTATUS(status);

    FILE *file = fopen(
        "cli_case_output.txt", "r"
    );

    size_t n = 0;

    if (file) {
        n = fread(
            output, 1,
            sizeof(output) - 1, file
        );
        fclose(file);
    }

    output[n] = '\0';

    int ok =
        file != NULL &&
        code == expected_code &&
        (!expected1 ||
         strstr(output, expected1)) &&
        (!expected2 ||
         strstr(output, expected2)) &&
        (!expected3 ||
         strstr(output, expected3));

    if (ok) {
        ++passed;
        printf("%s: PASS\n", name);
    } else {
        ++failed;
        printf(
            "%s: FAIL "
            "(expected=%d, actual=%d)\n",
            name, expected_code, code
        );
        printf("%s\n", output);
    }
}

int main(void)
{
    const char *impls[] = {
        "c", "asm", "inline"
    };

    char matrix[512];

    snprintf(
        matrix, sizeof(matrix),
        "Result matrix:\n"
        "%12d%12d%12d\n"
        "%12d%12d%12d\n"
        "%12d%12d%12d\n",
        -32, 62, 20,
        72, -75, 65,
        -84, -92, 44
    );

    for (int i = 0; i < 3; ++i) {
        for (int mode = 0; mode < 2; ++mode) {
            char name[128];
            char args[256];

            snprintf(
                name, sizeof(name),
                "Normal matrix %s %s",
                impls[i],
                mode ? "in-place" : "new"
            );

            snprintf(
                args, sizeof(args),
                "4 4 1 2 --seed 12345 "
                "--impl %s %s",
                impls[i],
                mode ? "--inplace" : ""
            );

            test(
                name, args, 0,
                "Status: 0",
                "Result dimensions: 3 x 3\n"
                "Processed: 9",
                matrix
            );
        }
    }

    test("Zero rows",
         "0 4 0 0", 3,
         "LAB_EBADARG", NULL, NULL);

    test("Zero columns",
         "4 0 0 0", 3,
         "LAB_EBADARG", NULL, NULL);

    test("One row",
         "1 4 0 2 --seed 12345", 0,
         "Result dimensions: 0 x 3",
         "Processed: 0",
         "Result matrix:\n(empty)");

    test("One column",
         "4 1 2 0 --seed 12345", 0,
         "Result dimensions: 3 x 0",
         "Processed: 0",
         "Result matrix:\n(empty)");

    test("One element",
         "1 1 0 0 --seed 12345", 0,
         "Result dimensions: 0 x 0",
         "Processed: 0",
         "Result matrix:\n(empty)");

    test("Full int32 range",
         "4 4 1 2 --seed 12345 "
         "--min -2147483648 "
         "--max 2147483647 --quiet",
         0, "Status: 0",
         "Processed: 9", NULL);

    test("Minimum int32",
         "2 2 0 0 --seed 12345 "
         "--min -2147483648 "
         "--max -2147483648",
         0, "Status: 0",
         "Processed: 1",
         "Result matrix:\n -2147483648\n");

    test("Maximum int32",
         "2 2 0 0 --seed 12345 "
         "--min 2147483647 "
         "--max 2147483647",
         0, "Status: 0",
         "Processed: 1",
         "Result matrix:\n  2147483647\n");

    test("Constant zero",
         "2 2 0 0 --min 0 --max 0",
         0, "Status: 0",
         "Processed: 1",
         "Result matrix:\n           0\n");

    test("Constant minus one",
         "2 2 0 0 --min -1 --max -1",
         0, "Status: 0",
         "Processed: 1",
         "Result matrix:\n          -1\n");

    test("Invalid range",
         "4 4 1 2 --min 100 --max -100",
         3, "LAB_EBADARG", NULL, NULL);

    test("Invalid row",
         "4 4 10 2", 3,
         "LAB_EBADARG", NULL, NULL);

    test("Invalid column",
         "4 4 1 10", 3,
         "LAB_EBADARG", NULL, NULL);

    test("Negative size",
         "-4 4 1 2", 1,
         "Invalid dimensions or indices",
         NULL, NULL);

    test("Negative index",
         "4 4 -1 2", 1,
         "Invalid dimensions or indices",
         NULL, NULL);

    test("Non-numeric size",
         "abc 4 1 2", 1,
         "Invalid dimensions or indices",
         NULL, NULL);

    test("Missing arguments",
         "4 4", 1,
         "Usage:", NULL, NULL);

    test("Unknown option",
         "4 4 1 2 --unknown", 3,
         "LAB_EBADARG", NULL, NULL);

    test("Invalid implementation",
         "4 4 1 2 --impl wrong", 3,
         "LAB_EBADARG", NULL, NULL);

    test("Invalid seed",
         "4 4 1 2 --seed abc", 3,
         "LAB_EBADARG", NULL, NULL);

    test("Missing seed value",
         "4 4 1 2 --seed", 3,
         "LAB_EBADARG", NULL, NULL);

    test("Value overflow",
         "4 4 1 2 --max 2147483648",
         3, "LAB_EBADARG", NULL, NULL);

    test("Matrix size overflow",
         "18446744073709551615 2 0 0",
         2, "LAB_EOVERFLOW", NULL, NULL);

    test("Byte size overflow",
         "4611686018427387904 1 0 0",
         2, "LAB_EOVERFLOW", NULL, NULL);

    test("Large matrix",
         "1000 1000 15 20 "
         "--seed 12345 --quiet",
         0, "Status: 0",
         "Result dimensions: 999 x 999",
         "Processed: 998001");

    test("Help",
         "--help", 0,
         "Usage:", "--seed", "--impl");

    test("Missing all arguments",
         "", 1,
         "Usage:", NULL, NULL);

    remove("cli_case_output.txt");

    printf("\nPassed: %d\n", passed);
    printf("Failed: %d\n", failed);
    printf("Total: %d\n", passed + failed);

    return failed != 0;
}
