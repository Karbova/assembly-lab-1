
.RECIPEPREFIX := >

.PHONY: all part1 part2 test check sanitize valgrind clean

all: part1 part2

part1:
>$(MAKE) -C part1 all

part2:
>$(MAKE) -C part2 all

test:
>$(MAKE) -C part1 test
>$(MAKE) -C part2 test
>@echo "=== ALL LAB TESTS PASSED ==="

check:
>$(MAKE) -C part1 check

sanitize:
>$(MAKE) -C part2 sanitize

valgrind:
>$(MAKE) -C part2 valgrind

clean:
>$(MAKE) -C part1 clean
>$(MAKE) -C part2 clean

.PHONY: experiments benchmark-run

experiments:
>$(MAKE) -C part2 experiments

benchmark-run:
>$(MAKE) -C part2 benchmark-run
