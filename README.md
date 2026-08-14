# NayemaOS v1.1

NayemaOS is a personalized hobby OS bootloader and kernel built in x86 assembly with integrated personal productivity modules.

## Project structure

- `boot/boot.asm` - Stage 1 bootloader that loads the kernel from the second sector.
- `kernel/kernel.asm` - Custom kernel with splash screen, smart shell, and integrated modules.
- `run.bat` - Build and launch script for Windows.
- `Makefile` - Alternative build description for GNU Make.

## Features

### Enhanced UI & Visuals
- **Splash Screen** - Beautiful ASCII art logo on boot with colored display
- **Organized Layout** - Section headers with borders for better readability
- **Color Scheme** - 8 distinct colors for different output types
- **Status Indicators** - Visual feedback for commands and operations

### Personal Modules
- **Study Intelligence** - Study plans, Pomodoro tracking, weak subject detection
- **Daily Planner** - Schedule management with exam countdown
- **Smart Notes** - Note organization with tags and quick access
- **Prayer Dashboard** - Prayer times, Quranic progress, duas
- **Habit Tracker** - Habit streaks, daily completion status
- **AI Assistant** - Study hints, note summarization, guidance

### Productivity Features
- **TODO List** - Task management with completion tracking
- **Personal Stats** - Study hours, streaks, productivity metrics
- **System Time** - Current date/time with timezone info
- **Weather Updates** - Current weather and conditions
- **User Profile** - Personal information and achievement tracking
- **Focus Mode** - Pomodoro-based deep work sessions

### System Utilities
- **Shell Commands** - Interactive command parser with input history
- **File System** - Built-in smart files (notes, logs, tags)
- **Memory Management** - Heap allocator with allocation tracking
- **System Info** - Module status and memory information

## Commands

### Personal Productivity
```
study      - Study intelligence module
plan       - Daily planner
notes      - Smart notes system
prayer     - Prayer dashboard
habit      - Habit tracker
ai         - AI assistant
```

### Utilities
```
todo       - TODO list manager
stats      - Personal statistics
time       - System time & date
weather    - Current weather
profile    - User profile
focus      - Focus mode
```

### File & System
```
ls         - List files
cat        - View file contents
mem        - Memory information
info       - System modules
```

### Control
```
help       - Show all commands
clear      - Clear screen
echo       - Echo text
alloc      - Allocate memory
reboot     - Restart system
shutdown   - Shutdown OS
```

## Build and Run

### Requirements
- NASM assembler (https://www.nasm.us/)
- QEMU emulator (https://www.qemu.org/)
- Both should be in system PATH

### Quick Start
```bash
run.bat                    # Build and launch
```

### Manual Build
```bash
nasm -f bin boot\boot.asm -o boot\boot.bin
nasm -f bin kernel\kernel.asm -o kernel\kernel.bin
copy /b boot\boot.bin+kernel\kernel.bin boot.bin
qemu-system-x86_64 -drive format=raw,file=boot.bin
```

## Architecture

- **Mode**: 16-bit Real Mode with BIOS interrupts
- **Memory Layout**:
  - `0x7C00` - Boot sector
  - `0x1000` - Kernel code
  - `0x2000` - Heap space (24KB available)
- **Display**: 80x25 text mode with 16 colors
- **Storage**: In-memory RAM filesystem

## Customization

Edit `kernel/kernel.asm` to:
- Modify personal data (name, goals, schedule)
- Add new commands
- Update file contents
- Adjust color scheme
- Add new features

## Notes

This project demonstrates OS bootloader development, kernel initialization, and shell programming in x86 assembly. All code runs in real mode and uses BIOS interrupts for I/O operations.
