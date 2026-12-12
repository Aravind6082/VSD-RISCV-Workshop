# Day 2 – RISC-V ABI, Assembly Programming and RTL Simulation

## Overview
Practical exploration of the RISC-V Application Binary Interface (ABI), C and assembly integration, PicoRV32 and RTL simulation.

## Topics Covered
- RISC-V ABI and register conventions
- C and assembly integration and disassembly
- PicoRV32 processor and RV32IM instruction set
- Verilog RTL and testbench analysis
- Firmware generation and simulation troubleshooting

## Tools Used
GitHub Codespaces, RISC-V GCC, objdump, PicoRV32, Icarus Verilog, Python and Linux shell.

## Task 1: RISC-V ABI
The ABI defines conventions for communication between compiled programs and assembly routines.

| Register | Purpose |
|---|---|
| a0–a7 | Function arguments |
| a0–a1 | Return values |
| ra | Return address |
| sp | Stack pointer |
| t0–t6 | Temporary registers |
| s0–s11 | Saved registers |

## Task 2: C and Assembly Integration
The custom C program `1ton_custom.c` and assembly file `load.S` demonstrate interaction between C and assembly. Disassembly can be examined using:

```bash
riscv64-unknown-elf-objdump -d program.elf
```

Replace `program.elf` with the actual compiled executable.

## Task 3: PicoRV32 and Testbench
PicoRV32 is a compact RISC-V processor core implemented in Verilog. The practical covers its module declaration, configuration parameters and testbench. RV32IM combines the 32-bit base integer instruction set with the multiplication and division extension.

## Task 4: Firmware Generation and RTL Simulation

```text
C source -> RISC-V GCC -> ELF executable
         -> HEX firmware -> PicoRV32 + testbench -> simulation output
```

Generated firmware includes `firmware.hex` and `firmware32.hex`.

```bash
bash rv32im.sh
```

The simulation displayed the sum of natural numbers from 1 to 9 (45). A TRAP message was also observed; its cause requires verification before concluding that termination was normal.

## Source Code
- `1ton_custom.c`
- `1to9_custom.c`
- `load.S`
- `picorv32.v`
- `testbench.v`
- `rv32im.sh`

## Screenshots
The Screenshots folder is intended to contain the 12 practical screenshots covering C and assembly code, disassembly, PicoRV32, testbench, compilation troubleshooting, firmware and simulation output.

## Learning Outcomes
- Understand RISC-V ABI and C/assembly interaction.
- Examine processor RTL and testbenches.
- Understand firmware generation and RTL simulation.
- Connect software instructions to hardware execution.

## Acknowledgement
This work was carried out as part of the VSD RISC-V Workshop. PicoRV32 and third-party source code retain their original authorship and licenses.
