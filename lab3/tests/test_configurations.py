import itertools
import traceback
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

EXPECTED = [
    [-32, 62, 20],
    [72, -75, 65],
    [-84, -92, 44],
]

MATRIX = """-32 62 -43 20
-52 -24 76 43
72 -75 55 65
-84 -92 -3 44
"""

passed = 0
failed = 0

configs = itertools.product(
    ["debug", "release"],
    ["c", "asm", "inline"],
    ["random", "console", "file"],
    [0, 1],
)

for mode, impl, source, log in configs:
    name = f"{mode}/{impl}/{source}/log{log}"

    try:
        subprocess.run(
            [
                "make",
                f"MODE={mode}",
                f"IMPL={impl}",
                f"INPUT={source}",
                f"LOG={log}",
                "all",
            ],
            cwd=ROOT,
            check=True,
            capture_output=True,
            text=True,
        )

        binary = (
            ROOT / "bin" / "linux-x86_64"
            / mode / impl / source
            / f"log{log}" / "lab"
        )

        args = [str(binary), "4", "4", "1", "2"]
        stdin = None

        if source == "random":
            args += ["--seed", "12345"]
        elif source == "console":
            stdin = MATRIX
        else:
            args += ["--file", "tests/matrix.txt"]

        result = subprocess.run(
            args,
            cwd=ROOT,
            input=stdin,
            capture_output=True,
            text=True,
            check=True,
            timeout=30,
        )

        output = result.stdout

        assert "Status: 0" in output
        assert "Result dimensions: 3 x 3" in output
        assert "Processed: 9" in output
        assert f"Implementation: {impl}" in output
        assert f"Input: {source}" in output

        matrix_text = output.split(
            "Result matrix:\n", 1
        )[1]

        matrix = [
            list(map(int, line.split()))
            for line in matrix_text.splitlines()
            if line.strip()
        ]

        assert matrix == EXPECTED

        if log:
            assert "[LOG]" in result.stderr
        else:
            assert "[LOG]" not in result.stderr

        symbols = subprocess.check_output(
            ["nm", str(binary)],
            text=True,
        )

        expected_symbol = f"solve_{impl}"

        solvers = {
            line.split()[-1]
            for line in symbols.splitlines()
            if len(line.split()) >= 3
            and line.split()[-2] == "T"
            and line.split()[-1].startswith("solve_")
        }

        assert solvers == {expected_symbol}, f"Expected {expected_symbol}, found {sorted(solvers)}"

        print(f"[PASS] {name}", flush=True)
        passed += 1

    except Exception as error:
        traceback.print_exc()
        print(f"[FAIL] {name}: {error}", flush=True)

        if isinstance(error, subprocess.CalledProcessError):
            print(error.stdout or "")
            print(error.stderr or "")

        failed += 1

print()
print(f"Total:  {passed + failed}")
print(f"Passed: {passed}")
print(f"Failed: {failed}")

raise SystemExit(1 if failed else 0)
