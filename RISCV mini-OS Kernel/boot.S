.section .text.boot
.global _start

_start:
    #Reading the Hart ID
    csrr t0,mhartid

    #Only using Hart 0
    bnez t0,park

    #Intializing Stack Pointer for Kernel
    la sp, __stack_top

    #Jumping to C entry Pointer
    call start

park:
    #Putting extra cores to sleep
    wfi
    j park