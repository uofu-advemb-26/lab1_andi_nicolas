CPP=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-cpp
CC=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-gcc
AS=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-as

%.i: %.c
	$(CPP) $< > $@

%.o: %.s
	$(AS) $< -o $@

%.s: %.i
	$(CC) -S $< -o $@

clean:
	rm -f *.i *.s *.o

.PHONY: clean