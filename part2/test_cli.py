
import subprocess

passed = 0
failed = 0

def test(name, args, success, expected=()):
    global passed, failed

    try:
        result = subprocess.run(
            ["./lab"] + args.split(),
            capture_output=True,
            text=True,
            timeout=10
        )

        output = result.stdout + result.stderr

        if success:
            ok = result.returncode == 0
        else:
            ok = result.returncode > 0

        ok = ok and all(
            item in output for item in expected
        )

    except subprocess.TimeoutExpired:
        ok = False
        output = "TIMEOUT"

    if ok:
        passed += 1
        print(f"{name}: PASS")
    else:
        failed += 1
        print(f"{name}: FAIL")
        print(output)


for impl in ["c", "asm", "inline"]:
    for mode in ["", "--inplace"]:
        test(
            f"Normal matrix {impl} {mode}",
            f"4 4 1 2 --seed 12345 --impl {impl} {mode}",
            True,
            (
                "Status: 0",
                "Result dimensions: 3 x 3",
                "Processed: 9"
            )
        )

test("Zero rows", "0 4 0 0", False)
test("Zero columns", "4 0 0 0", False)

test(
    "One row",
    "1 4 0 2 --quiet",
    True,
    ("Result dimensions: 0 x 3", "Processed: 0")
)

test(
    "One column",
    "4 1 2 0 --quiet",
    True,
    ("Result dimensions: 3 x 0", "Processed: 0")
)

test(
    "One element",
    "1 1 0 0 --quiet",
    True,
    ("Result dimensions: 0 x 0", "Processed: 0")
)

test(
    "Full int32 range",
    "4 4 1 2 --min -2147483648 --max 2147483647 --quiet",
    True,
    ("Status: 0", "Processed: 9")
)

test(
    "Minimum int32",
    "4 4 1 2 --min -2147483648 --max -2147483648 --quiet",
    True,
    ("Status: 0",)
)

test(
    "Maximum int32",
    "4 4 1 2 --min 2147483647 --max 2147483647 --quiet",
    True,
    ("Status: 0",)
)

test(
    "Invalid range",
    "4 4 1 2 --min 100 --max -100",
    False
)

test("Invalid row", "4 4 10 2", False)
test("Invalid column", "4 4 1 10", False)
test("Negative size", "-4 4 1 2", False)
test("Negative index", "4 4 -1 2", False)
test("Non-numeric size", "abc 4 1 2", False)
test("Missing arguments", "4 4", False)
test("Unknown option", "4 4 1 2 --unknown", False)
test("Invalid implementation", "4 4 1 2 --impl wrong", False)
test("Invalid seed", "4 4 1 2 --seed abc", False)
test("Missing seed value", "4 4 1 2 --seed", False)

test(
    "Value overflow",
    "4 4 1 2 --max 2147483648",
    False
)

test(
    "Matrix size overflow",
    "18446744073709551615 2 0 0",
    False
)

test(
    "Byte size overflow",
    "4611686018427387904 1 0 0",
    False
)

test(
    "Large matrix",
    "1000 1000 15 20 --seed 12345 --quiet",
    True,
    (
        "Status: 0",
        "Result dimensions: 999 x 999",
        "Processed: 998001"
    )
)

print()
print(f"Passed: {passed}")
print(f"Failed: {failed}")

raise SystemExit(1 if failed else 0)

