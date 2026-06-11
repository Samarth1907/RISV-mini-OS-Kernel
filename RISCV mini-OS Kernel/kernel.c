
#include <stdint.h>
#include <stddef.h>

void uart_init();
void uart_puts(const char* s);

extern void trap_vector();

#define stvec_write(x) asm volatile("csrw stvec, %0" : : "r" (x))

void kernel_main(){
    uart_init();
    uart_puts("Boot Sequence Complete\n");
    uart_puts("Welcome to Kernel\n");

    // 1. Configure the Trap Vector
    stvec_write((uint64_t)trap_vector);
    uart_puts("Trap handler successfully installed.\n");
    
    while(1);
}