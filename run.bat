@echo off
setlocal

rem Build boot and kernel images
"C:\Program Files (x86)\NASM\nasm.exe" boot\boot.asm -f bin -o boot\boot.bin
if errorlevel 1 (
    echo Failed to assemble boot loader.
    exit /b 1
)
"C:\Program Files (x86)\NASM\nasm.exe" kernel\kernel.asm -f bin -o kernel\kernel.bin
if errorlevel 1 (
    echo Failed to assemble kernel.
    exit /b 1
)

copy /b boot\boot.bin+kernel\kernel.bin boot.bin
if errorlevel 1 (
    echo Failed to build boot.bin.
    exit /b 1
)

echo Build complete: boot.bin

echo Starting NayemaOS in QEMU...
"C:\Program Files\qemu\qemu-system-i386.exe" -drive format=raw,file=boot.bin
endlocal