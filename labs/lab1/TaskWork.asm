.data
    name: .asciiz "Name: Omar Salama\n"
    id:   .asciiz "ID: 0000000000000000001\n"
    course: .asciiz "Course: CSE321-Computer-Organnization"

.text

main:
    li      $v0,    4
    la      $a0,    name
    syscall
    la      $a0,    id
    syscall
    la      $a0,    course
    syscall
    li      $v0,    10
    syscall