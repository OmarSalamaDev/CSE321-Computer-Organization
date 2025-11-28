.data
    hello:      .asciiz "Hello, World!"
    newline:    .asciiz "\n"

.text

main:
    # Print "Hello, World!"
    li      $v0,    4               # syscall for print string
    la      $a0,    hello           # load address of hello string
    syscall                         # make syscall

    # Print a newline
    li      $v0,    4               # syscall for print string
    la      $a0,    newline         # load address of newline string
    syscall                         # make syscall

    # Exit program
    li      $v0,    10              # syscall for exit
    syscall                         # make syscall
    # End of program