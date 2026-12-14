
set pagination off
set confirm off

target remote localhost:1234
set {unsigned short}&input = 65535

break solve_base
continue

set $return_address = *(unsigned long long*)$rsp
set $count = 0

while $pc != $return_address
    stepi
    set $count = $count + 1
end

printf "\nBASE instructions: %d\n", $count

delete breakpoints

break solve_mod
continue

set $return_address = *(unsigned long long*)$rsp
set $count = 0

while $pc != $return_address
    stepi
    set $count = $count + 1
end

printf "\nMOD instructions: %d\n", $count

delete breakpoints
continue
