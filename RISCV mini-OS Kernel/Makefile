CC = riscv64-elf-gcc
CFLAGS = -Wall -Wextra -O0 -g -ffreestanding -nostdlib -nostartfiles -mcmodel=medany

OBJS = boot.o start.o uart.o kernel.o
TARGET = os.elf

all: $(TARGET)

$(TARGET): $(OBJS) os.ld
	$(CC) $(CFLAGS) -T os.ld -o $(TARGET) $(OBJS)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

%.o: %.S
	$(CC) $(CFLAGS) -c $< -o $@

run: $(TARGET)
	qemu-system-riscv64 -machine virt -bios none -kernel $(TARGET) -m 128M -smp 4 -nographic

clean:
	rm -f *.o $(TARGET)