all:
	nasm -f bin boot/boot.asm -o boot/boot.bin
	nasm -f bin kernel/kernel.asm -o kernel/kernel.bin
	cat boot/boot.bin kernel/kernel.bin > boot.bin

run: all
	qemu-system-x86_64 -drive format=raw,file=boot.bin

clean:
	rm -f boot.bin boot/boot.bin kernel/kernel.bin
