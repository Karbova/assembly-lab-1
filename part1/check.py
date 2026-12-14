
import subprocess
import random
import re
import time
import socket


def reference(x):
    bits = format(x, "016b")
    return int(bits.count("0") == bits.count("1"))

cases = [
    0, 65535,
    1, 32768,
    255, 65280,
    127, 511,
    0xAAAA, 0x5555,
    0xF0F0, 0x0F0F,
    0x3333, 0xCCCC,
    0x8001, 0x7FFF,
    0x00FE, 0x01FF,
    0x1234, 0xABCD,
]

cases.extend(1 << i for i in range(16))

rng = random.Random(12345)
cases.extend(rng.randrange(65536) for _ in range(20))

cases = list(dict.fromkeys(cases))
symbols = {}

output = subprocess.check_output(
    ["nm", "-S", "--radix=d", "./main"],
    text=True
)

for line in output.splitlines():
    fields = line.split()
    if len(fields) == 4:
        address, size, kind, name = fields
        symbols[name] = int(size)

formats = {
    1: "unsigned char",
    2: "unsigned short",
    4: "unsigned int",
    8: "unsigned long long"
}


def check(x):
    with socket.socket() as sock:
        sock.bind(("127.0.0.1", 0))
        port = sock.getsockname()[1]

    process = subprocess.Popen(
        ["qemu-x86_64", "-g", str(port), "./main"],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL
    )

    try:
        time.sleep(0.3)

        input_type = formats[symbols["input"]]

        cmd = [
            "gdb", "-q", "-batch", "./main",
            "-ex", f"target remote localhost:{port}",
            "-ex", f"set {{{input_type}}}&input = {x}",
            "-ex", "break done",
            "-ex", "continue"
        ]

        for name in ["res_base", "res_mod", "ok"]:
            ctype = formats[symbols[name]]
            cmd.extend([
                "-ex",
                f'printf "{name}=%u\\n", '
                f'*({ctype}*)&{name}'
            ])

        cmd.extend(["-ex", "continue"])

        result = subprocess.run(
            cmd,
            capture_output=True,
            text=True,
            timeout=30
        )

        values = dict(re.findall(
            r"^(res_base|res_mod|ok)=(\d+)$",
            result.stdout,
            re.MULTILINE
        ))

        expected = reference(x)

        passed = (
            result.returncode == 0
            and values.get("res_base") == str(expected)
            and values.get("res_mod") == str(expected)
            and values.get("ok") == "1"
        )

        print(
            f"{'PASS' if passed else 'FAIL'}: "
            f"input={x:5d}, expected={expected}, "
            f"base={values.get('res_base')}, "
            f"mod={values.get('res_mod')}"
        )

        if not passed:
            print(result.stdout)
            print(result.stderr)

        return passed

    finally:
        if process.poll() is None:
            process.terminate()
        process.wait()


passed = 0

for x in cases:
    if check(x):
        passed += 1

print(f"\nPassed: {passed}/{len(cases)}")

raise SystemExit(0 if passed == len(cases) else 1)
