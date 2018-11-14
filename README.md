# MARS — MIPS Assembler and Runtime Simulator

MARS is an integrated development environment for MIPS assembly language programming, developed by Pete Sanderson and Kenneth Vollmar as an educational tool for teaching computer architecture and assembly language.

## Features

- **Two-pass assembler** — translates MIPS assembly source into binary machine code, supporting pseudo-instructions, macros, and directives
- **MIPS-32 simulator** — executes assembled code, simulating the full MIPS datapath: integer registers, floating-point coprocessor (COP1), exception coprocessor (COP0), memory segments, and delayed branching
- **Venus IDE** — graphical environment with syntax-highlighting editor, register/memory viewers, breakpoints, single-stepping, and backstepping
- **Command-line mode** — assemble, simulate, and dump memory without the GUI
- **40+ system calls** — console I/O, file I/O, MIDI sound, random numbers, dialog boxes, and more
- **Memory dump formats** — Binary, HexText, BinaryText, Intel HEX, MIF, AsciiText, SegmentWindow
- **Educational tools** — cache simulator, branch predictor simulator, bitmap display, keyboard/display simulator, digital logic lab, instruction statistics, MIPS X-Ray, and more
- **Three memory configurations** — Default (32-bit address space), CompactDataAtZero, CompactTextAtZero

## Requirements

- Java 8 or later

## Quick Start

```bash
javac Mars.java
java Mars          # GUI mode
java Mars a.s      # assemble a.s
java Mars a.s b.s  # assemble and simulate b.s
java Mars a.s dump .text HexText hex.txt  # assemble and dump .text segment
```

For command-line options:

```bash
java Mars help
```

## Project Structure

| Directory/File | Description |
|---|---|
| `Mars.java` | Entry point |
| `mars/assembler/` | Two-pass assembler (tokenizer, symbol table, directives, macros) |
| `mars/mips/hardware/` | Simulated hardware: memory, registers, coprocessors |
| `mars/mips/instructions/` | Full MIPS instruction set (R/I/J formats, pseudo-instructions, syscalls) |
| `mars/mips/dump/` | Memory dump format implementations |
| `mars/simulator/` | Simulation engine with backstepping and exception handling |
| `mars/venus/` | Venus IDE: editor, execute pane, data/register windows, actions |
| `mars/tools/` | Educational tool plugins |
| `mars/util/` | Utilities (binary conversion, I/O, properties, fonts) |
| `docs/` | Javadoc API documentation |
| `help/` | HTML help pages |
| `images/` | Icons and images |
| `Config.properties` | Runtime limits and defaults |
| `Settings.properties` | User interface preferences |
| `Syscall.properties` | Syscall number configuration |
| `PseudoOps.txt` | Pseudo-instruction definitions |

## License

MIT License. Copyright (c) 2003–2014 Pete Sanderson and Kenneth Vollmar.
