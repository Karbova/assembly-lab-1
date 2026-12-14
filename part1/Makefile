
.RECIPEPREFIX := >

NASM = nasm
LD = ld
NASMFLAGS = -f elf64 -g -F dwarf
LDFLAGS = -static -no-pie

.PHONY: all test clean

all: main selftest

main.o: main.asm
>$(NASM) $(NASMFLAGS) $< -o $@

main: main.o
>$(LD) $(LDFLAGS) $< -o $@

selftest.o: main.asm
>$(NASM) $(NASMFLAGS) -DSELFTEST=1 $< -o $@

selftest: selftest.o
>$(LD) $(LDFLAGS) $< -o $@

test: all
>./main
>./selftest
>@echo "PASS: normal mode"
>@echo "PASS: all 65536 inputs compared"

clean:
>rm -f main selftest *.o

.PHONY: check

check: main
>python3 check.py
