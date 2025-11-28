.data
    nl:        .asciiz "\n"
    numberPrompt:   .asciiz "Enter n: "
    prompt:         .asciiz "Enter an Integer: "
    result:         .asciiz "The Avg is: "

.text

main:
    li      $v0, 4
    la      $a0, numberPrompt
    syscall

    li      $v0, 5
    syscall
    move    $t0, $v0         

    li      $t1, 0
    mtc1    $zero, $f0       

loop:
    bge     $t1, $t0, calc_avg   

    li      $v0, 4
    la      $a0, prompt
    syscall

    li      $v0, 5
    syscall
    mtc1    $v0, $f2
    cvt.s.w $f2, $f2

    add.s   $f0, $f0, $f2

    addi    $t1, $t1, 1

    j       loop

calc_avg:
    mtc1    $t0, $f4
    cvt.s.w $f4, $f4

    div.s   $f6, $f0, $f4

    li      $v0, 4
    la      $a0, result
    syscall

    mov.s   $f12, $f6
    li      $v0, 2
    syscall

    li      $v0, 4
    la      $a0, nl
    syscall

    jr		$ra
