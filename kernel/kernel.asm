BITS 16
ORG 0x1000

start:
call clear
call ui_header

main:
mov si, prompt
call print

mov di, buffer
call input

mov si, buffer
call get_cmd

; ================= COMMANDS =================

mov si, cmd_buf
mov di, cmd_help
call cmp
jc help

mov si, cmd_buf
mov di, cmd_ls
call cmp
jc ls

mov si, cmd_buf
mov di, cmd_mkdir
call cmp
jc mkdir

mov si, cmd_buf
mov di, cmd_touch
call cmp
jc touch

mov si, cmd_buf
mov di, cmd_about
call cmp
jc about

mov si, cmd_buf
mov di, cmd_clear
call cmp
jc clear_cmd

; -------- SCHEDULERS --------

mov si, cmd_buf
mov di, cmd_fcfs
call cmp
jc fcfs

mov si, cmd_buf
mov di, cmd_sjf
call cmp
jc sjf

mov si, cmd_buf
mov di, cmd_rr
call cmp
jc rr

; -------- MEMORY SCREEN (NEW) --------

mov si, cmd_buf
mov di, cmd_memory
call cmp
jc memory

; ========================================

mov si, unknown
call print
jmp main

; ================= UI =================

ui_header:
mov si, header
call print
ret

clear:
mov ah,0
mov al,3
int 10h
ret

print:
.next:
lodsb
cmp al,0
je .done
mov ah,0x0E
int 10h
jmp .next
.done:
ret

input:
.next:
mov ah,0
int 16h

cmp al,13
je .done

mov [di],al
inc di

mov ah,0x0E
int 10h
jmp .next

.done:
mov byte [di],0
ret

; ================= PARSER =================

get_cmd:
mov di, cmd_buf
.loop:
mov al,[si]
cmp al,' '
je .done
cmp al,0
je .done
mov [di],al
inc si
inc di
jmp .loop
.done:
mov byte [di],0
ret

; ================= COMPARE =================

cmp:
.loop:
mov al,[si]
mov bl,[di]
cmp al,bl
jne .fail
cmp al,0
je .ok
inc si
inc di
jmp .loop
.ok:
stc
ret
.fail:
clc
ret

; ================= COMMANDS =================

help:
mov si, help_msg
call print
jmp main

ls:
mov si, file_ui
call print
jmp main

mkdir:
mov si, mkdir_msg
call print
jmp main

touch:
mov si, touch_msg
call print
jmp main

about:
mov si, about_msg
call print
jmp main

clear_cmd:
call clear
call ui_header
jmp main

; ================= SCHEDULERS =================

fcfs:
mov si, fcfs_msg
call print
jmp main

sjf:
mov si, sjf_msg
call print
jmp main

rr:
mov si, rr_msg
call print
jmp main

; ================= MEMORY SCREEN (NEW FEATURE) =================

memory:
mov si, mem_title
call print

mov si, mem_bar
call print

mov si, mem_usage
call print

jmp main

; ================= DATA =================

prompt db 13,10,"NayemaOS v8> ",0
unknown db 13,10,"Unknown command",13,10,0

cmd_buf times 16 db 0

cmd_help db "help",0
cmd_ls db "ls",0
cmd_mkdir db "mkdir",0
cmd_touch db "touch",0
cmd_about db "about",0
cmd_clear db "clear",0

cmd_fcfs db "fcfs",0
cmd_sjf db "sjf",0
cmd_rr db "rr",0
cmd_memory db "memory",0

header db 13,10
db "========================",13,10
db "   NayemaOS v8 SHELL   ",13,10
db "========================",13,10,0

help_msg db 13,10,"ls mkdir touch about clear fcfs sjf rr memory",13,10,0

file_ui db 13,10,"root/ system/ user/",13,10,0

mkdir_msg db 13,10,"Directory created (sim)",13,10,0
touch_msg db 13,10,"File created (sim)",13,10,0

about_msg db 13,10,"NayemaOS v8 - Stable OS Simulator",13,10,0

fcfs_msg db 13,10,"FCFS: P1 -> P2 -> P3",13,10,0
sjf_msg db 13,10,"SJF: P2 -> P1 -> P3",13,10,0
rr_msg db 13,10,"RR: P1 P2 P3 cycles",13,10,0

; -------- MEMORY UI (SIMULATION) --------

mem_title db 13,10,"[ MEMORY USAGE ]",13,10,0

mem_bar db 13,10
db "RAM: [##########------] 65%",13,10,0

mem_usage db 13,10
db "Used: 65KB / 100KB (simulated)",13,10,0

buffer times 64 db 0
