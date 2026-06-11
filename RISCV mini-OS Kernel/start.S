.section .text
.global start

start:
    #Setting mstatus for S-Mode(01)
    li t0, (1<<11)
    csrs mstatus, t0
    li t0, (1<<12)
    csrc mstatus, t0

    #Setting mepc C Kernel
    la t0, kernel_main
    csrw mepc, t0

    #Disable Virtual Memory
    csrw satp, x0

    #Delegate Traps and Interrupts to S-Mode
    li t0, 0xffff
    csrw medeleg, t0
    csrw mideleg, t0

    #Enable Supervisor Interrupts
    li t0, (1<<1)   #Software
    csrs sie, t0
    li t0, (1<<5)   #Timer
    csrs sie, t0
    li t0, (1<<9)   #External
    csrs sie, t0

    #Physical Memory Protection
    li t0, -1
    csrw pmpaddr0, t0
    li t0, 0xf
    csrw pmpcfg0, t0

    #Change to S-Mode
    mret