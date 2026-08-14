BITS 16
ORG 0x7C00

start:
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax

    mov [boot_drive], dl

    call login_screen

    mov bx, 0x1000
    mov ah, 0x02
    mov al, 4
    mov ch, 0
    mov cl, 2
    mov dh, 0
    mov dl, [boot_drive]

    int 0x13

    jmp 0x0000:0x1000

boot_drive db 0

; ---------------- LOGIN SCREEN (SIMULATED)
login_screen:
    mov si, login_ui
    call print

.wait:
    mov ah, 0
    int 16h

    cmp al, 13
    jne .wait

    ret

print:
.next:
    lodsb
    cmp al, 0
    je .done
    mov ah, 0x0E
    int 10h
    jmp .next
.done:
    ret

login_ui db 13,10
db "======================",13,10
db "     NayemaOS v6     ",13,10
db "   Login Required    ",13,10
db " Press ENTER to boot ",13,10
db "======================",13,10,0

times 510-($-$$) db 0
dw 0xAA55
