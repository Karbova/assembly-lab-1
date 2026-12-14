
CC = gcc
NASM = nasm
AR = ar

CFLAGS = -Wall -Wextra -std=c11 -O2 -g
ASMFLAGS = -f elf64 -g -F dwarf

.RECIPEPREFIX := >

OBJECTS = reference.o inline.o solve.o

TESTS = test_basic test_asm test_inline \
        test_random test_edge test_callback \
        test_abi test_abi_extended \
        test_abi_negative test_guard test_cli

.PHONY: all test clean sanitize valgrind

all: lab lab_static lab_dynamic


gen_offsets: gen_offsets.c lab.h
>$(CC) $(CFLAGS) gen_offsets.c -o $@

offsets.inc: gen_offsets
>./gen_offsets > offsets.inc


solve.o: solve.asm offsets.inc
>$(NASM) $(ASMFLAGS) solve.asm -o $@

hostile.o: hostile.asm
>$(NASM) $(ASMFLAGS) hostile.asm -o $@

abi_check.o: abi_check.asm
>$(NASM) $(ASMFLAGS) abi_check.asm -o $@

abi_bad.o: abi_bad.asm
>$(NASM) $(ASMFLAGS) abi_bad.asm -o $@


main.o: main.c lab.h rng.h
>$(CC) $(CFLAGS) -c main.c -o $@

reference.o: reference.c lab.h
>$(CC) $(CFLAGS) -c reference.c -o $@

inline.o: inline.c lab.h
>$(CC) $(CFLAGS) -c inline.c -o $@


liblab.a: solve.o
>$(AR) rcs $@ solve.o

liblab.so: solve.o
>$(CC) -shared -Wl,-soname,liblab.so -o $@ solve.o


lab: main.o $(OBJECTS)
>$(CC) $^ -o $@

lab_static: main.o reference.o inline.o liblab.a
>$(CC) $^ -o $@

lab_dynamic: main.o reference.o inline.o liblab.so
>$(CC) main.o reference.o inline.o -L. -llab -Wl,-rpath,'$$ORIGIN' -o $@


test_basic: test_basic.c reference.o lab.h
>$(CC) $(CFLAGS) test_basic.c reference.o -o $@

test_asm: test_asm.c solve.o lab.h
>$(CC) $(CFLAGS) test_asm.c solve.o -o $@

test_inline: test_inline.c inline.o lab.h
>$(CC) $(CFLAGS) test_inline.c inline.o -o $@


test_random: test_random.c $(OBJECTS) lab.h rng.h
>$(CC) $(CFLAGS) test_random.c $(OBJECTS) -o $@

test_edge: test_edge.c $(OBJECTS) lab.h
>$(CC) $(CFLAGS) test_edge.c $(OBJECTS) -o $@


test_callback: test_callback.c $(OBJECTS) hostile.o lab.h rng.h
>$(CC) $(CFLAGS) test_callback.c $(OBJECTS) hostile.o -o $@

test_abi: test_abi.c $(OBJECTS) abi_check.o lab.h
>$(CC) $(CFLAGS) test_abi.c $(OBJECTS) abi_check.o -o $@

test_abi_extended: test_abi_extended.c $(OBJECTS) abi_check.o lab.h
>$(CC) $(CFLAGS) test_abi_extended.c $(OBJECTS) abi_check.o -o $@

test_abi_negative: test_abi_negative.c abi_check.o abi_bad.o lab.h
>$(CC) $(CFLAGS) test_abi_negative.c abi_check.o abi_bad.o -o $@


test_guard: test_guard.c $(OBJECTS) lab.h
>$(CC) $(CFLAGS) test_guard.c $(OBJECTS) -o $@


test_cli: test_cli.c lab
>$(CC) $(CFLAGS) test_cli.c -o $@


test: all $(TESTS)
>@echo "=== BASIC C TESTS ==="
>./test_basic
>@echo "=== BASIC NASM TESTS ==="
>./test_asm
>@echo "=== BASIC INLINE TESTS ==="
>./test_inline
>@echo "=== RANDOM TESTS ==="
>./test_random
>@echo "=== EDGE TESTS ==="
>./test_edge
>@echo "=== CALLBACK TESTS ==="
>./test_callback
>@echo "=== ABI TESTS ==="
>./test_abi
>@echo "=== EXTENDED ABI TESTS ==="
>./test_abi_extended
>@echo "=== NEGATIVE ABI TESTS ==="
>./test_abi_negative
>@echo "=== GUARD PAGE TESTS ==="
>./test_guard
>@echo "=== CLI TESTS ==="
>./test_cli
>@echo "=== STATIC LIBRARY ==="
>./lab_static 4 4 1 2 --seed 12345 --quiet
>@echo "=== DYNAMIC LIBRARY ==="
>./lab_dynamic 4 4 1 2 --seed 12345 --quiet
>@echo "=== ALL TESTS PASSED ==="


SANFLAGS = -Wall -Wextra -std=c11 -O1 -g \
           -fsanitize=address,undefined \
           -fno-omit-frame-pointer \
           -fno-sanitize-recover=all

test_random_san: test_random.c reference.c inline.c solve.o lab.h rng.h
>$(CC) $(SANFLAGS) test_random.c reference.c inline.c solve.o -o $@

test_edge_san: test_edge.c reference.c inline.c solve.o lab.h
>$(CC) $(SANFLAGS) test_edge.c reference.c inline.c solve.o -o $@

sanitize: test_random_san test_edge_san
>./test_random_san
>./test_edge_san


valgrind: lab
>valgrind --leak-check=full --track-origins=yes --error-exitcode=1 ./lab 100 100 15 20 --seed 12345 --impl asm --quiet
>valgrind --leak-check=full --track-origins=yes --error-exitcode=1 ./lab 100 100 15 20 --seed 12345 --impl asm --inplace --quiet

clean:
>rm -f *.o liblab.a liblab.so
>rm -f lab lab_static lab_dynamic
>rm -f gen_offsets offsets.inc
>rm -f $(TESTS)
>rm -f test_random_san test_edge_san lab_san
>rm -f benchmark benchmark_all
>rm -f demo overlap overlap_asan
>rm -f clobber_O0 clobber_O2
>rm -f test_inline_clang cli_case_output.txt



CLANG = clang
OBJCOPY = objcopy
OBJDUMP = objdump

.PHONY: experiments benchmark-run

experiments: benchmark_all

benchmark_all: benchmark.c reference.c inline.o solve.o lab.h rng.h
>mkdir -p codegen
>set -e; for cc in $(CC) $(CLANG); do \
    for opt in 0 1 2 3; do \
        $$cc -std=c11 -O$$opt -c reference.c \
            -o codegen/$${cc}_O$${opt}.o; \
        $$cc -std=c11 -O$$opt -S -masm=intel reference.c \
            -o codegen/$${cc}_O$${opt}.s; \
        $(OBJDUMP) -dr -Mintel codegen/$${cc}_O$${opt}.o \
            > codegen/$${cc}_O$${opt}_disasm.txt; \
        $(OBJCOPY) --redefine-sym solve_c=solve_$${cc}_O$${opt} \
            codegen/$${cc}_O$${opt}.o \
            codegen/bench_$${cc}_O$${opt}.o; \
    done; \
done
>$(CC) $(CFLAGS) benchmark.c codegen/bench_*.o inline.o solve.o -o $@

benchmark-run: benchmark_all
>./benchmark_all
