# Day 1 – Introduction to RISC-V and GCC Compilation

## Overview

Day 1 focuses on understanding the RISC-V Instruction Set Architecture (ISA), C programming, native GCC compilation, RISC-V cross-compilation and processor simulation using Spike.

## Topics Covered

- Introduction to RISC-V architecture
- Instruction Set Architecture (ISA)
- Basic Linux commands
- C programming and compilation
- Native GCC and RISC-V GCC
- RISC-V assembly instructions
- Object dump and disassembly
- Compiler optimization
- Calculation of number of instructions
- Spike simulation and debugging
- Signed and unsigned integer ranges

## Tools Used

| Tool | Purpose |
|---|---|
| GitHub Codespaces | Development environment |
| GCC | Native C compilation |
| RISC-V GCC | RISC-V cross-compilation |
| Spike | RISC-V instruction set simulation |
| Vim | Source code editing |
| Objdump | Disassembly and instruction analysis |

## Task 1: Sum of Natural Numbers

A C program was used to calculate the sum of natural numbers up to a specified value.

### Native GCC Compilation

```bash
gcc sum1ton.c -o sum1ton_gcc
./sum1ton_gcc
```

GCC compiles the C source code into an executable that runs on the native processor.

### RISC-V Compilation

```bash
riscv64-unknown-elf-gcc -o sum1ton_riscv sum1ton.c
```

The RISC-V cross-compiler converts the C source code into machine instructions suitable for a RISC-V processor.

### Spike Simulation

```bash
spike pk sum1ton_riscv
```

Spike simulates the execution of RISC-V instructions without requiring a physical RISC-V processor.

## Task 2: RISC-V Object Dump

Object dump is used to convert compiled machine instructions into readable assembly instructions.

```bash
riscv64-unknown-elf-objdump -d sum1ton_riscv
```

The object dump displays instruction addresses, machine code, assembly instructions, register usage and function labels. This helps understand how high-level C programs are converted into low-level processor instructions.

## Task 3: Compiler Optimization

Compiler optimization aims to improve program execution efficiency or reduce code size, depending on the optimization level.

```bash
riscv64-unknown-elf-gcc -O1 -o sum1ton_riscv sum1ton.c
```

The generated assembly instructions can be examined to understand the effect of optimization.

### Optimization Levels

| Optimization Level | Description |
|---|---|
| -O0 | No optimization |
| -O1 | Basic optimization |
| -O2 | Additional optimization |
| -O3 | More aggressive optimization |
| -Ofast | Aggressive optimization that may relax language-standard requirements |
| -Os | Optimization for code size |

## Task 4: Calculation of Number of RISC-V Instructions

The number of instructions in a function can be calculated using the instruction addresses obtained from the RISC-V object dump when the instructions have a uniform size.

### Step 1: Generate the Object Dump

```bash
riscv64-unknown-elf-objdump -d sum1ton_riscv
```

### Step 2: Locate the Main Function

Search for the main function in the disassembled output and note the address of the first and last instructions.

### Step 3: Calculate the Number of Instructions

For a sequence containing only consecutive 32-bit RISC-V instructions, each instruction occupies 4 bytes.

**Formula:**

```
Number of instructions =
((Last instruction address - First instruction address) / 4) + 1
```

### Example Calculation

| Address | Machine Code | Instruction |
|---|---|---|
| 21174 | 00f507b3 | add a5,a0,a5 |
| 21178 | 0007c503 | lbu a0,0(a5) |
| 2117c | 40a7053b | subw a0,a4,a0 |
| 21180 | 00008067 | ret |

Given:

- Starting address = 0x21174
- Ending address = 0x21180
- Instruction size = 4 bytes

**Step 1: Calculate the address difference**

```
0x21180 - 0x21174 = 0xC
```

**Step 2: Convert hexadecimal into decimal**

```
0xC = 12 bytes
```

**Step 3: Calculate the number of instructions**

```
Number of instructions = (12 / 4) + 1
                       = 3 + 1
                       = 4
```

**Total number of instructions = 4**

The additional 1 is included because both the first and last instructions must be counted. This is an illustrative example, not a measured count of the sum program.

### Comparison of Compiler Optimization

```bash
riscv64-unknown-elf-gcc -O1 -o sum1ton_O1 sum1ton.c
riscv64-unknown-elf-gcc -Ofast -o sum1ton_Ofast sum1ton.c
```

Generate the corresponding object dumps:

```bash
riscv64-unknown-elf-objdump -d sum1ton_O1
riscv64-unknown-elf-objdump -d sum1ton_Ofast
```

Compare the number of instructions generated in the main function for both optimization levels.

### Observation

By comparing the object dumps generated using different compiler optimization levels, we can understand how optimization affects the number of instructions and program efficiency. Compiler optimization may eliminate unnecessary instructions, simplify calculations and improve register utilization. However, higher optimization levels do not always produce fewer instructions.

### Important Note

- A standard 32-bit RISC-V instruction occupies 4 bytes.
- A compressed 16-bit RISC-V instruction occupies 2 bytes.
- The address-based formula is valid only when all instructions in the selected consecutive sequence occupy 4 bytes.
- If compressed instructions are present, count the individual instructions in the disassembly.
- The calculated instruction count represents the static instruction count, not the total number of instructions executed during runtime.

## Task 5: Spike Debugging

Spike interactive debug mode helps examine processor registers and instruction execution.

```bash
spike -d pk sum1ton_riscv
```

### Basic Spike Debugging Commands

| Command | Purpose |
|---|---|
| reg 0 a0 | Display the value of register a0 on core 0 |
| reg 0 a1 | Display the value of register a1 on core 0 |
| reg 0 | Display processor registers on core 0 |
| pc 0 | Display the program counter on core 0 |
| until pc 0 address | Execute until the specified program counter address |
| Press Enter | Execute the next instruction |
| q | Exit the debugger |

Spike debugging helps understand how instructions are executed and how register values change during program execution.

## Task 6: Signed and Unsigned Integer Ranges

Experiments were performed to understand the minimum and maximum values represented by integer data types.

### Unsigned Integer Range

For an unsigned n-bit integer:

```
Minimum value = 0
Maximum value = 2^n - 1
```

For a 64-bit unsigned integer:

```
Minimum value = 0
Maximum value = 2^64 - 1
              = 18446744073709551615
```

### Signed Integer Range

For a signed n-bit integer using two's complement representation:

```
Minimum value = -2^(n-1)
Maximum value = 2^(n-1) - 1
```

For a 64-bit signed integer:

```
Minimum value = -2^63
              = -9223372036854775808
Maximum value = 2^63 - 1
              = 9223372036854775807
```

### Integer Range Comparison

| Data Type | Minimum | Maximum |
|---|---:|---:|
| Signed 8-bit | -128 | 127 |
| Unsigned 8-bit | 0 | 255 |
| Signed 16-bit | -32768 | 32767 |
| Unsigned 16-bit | 0 | 65535 |
| Signed 32-bit | -2147483648 | 2147483647 |
| Unsigned 32-bit | 0 | 4294967295 |
| Signed 64-bit | -9223372036854775808 | 9223372036854775807 |
| Unsigned 64-bit | 0 | 18446744073709551615 |

### Observation

The experiments demonstrated the importance of correct data types, type casting and integer overflow. The standard `limits.h` header provides reliable integer limit constants.

| Constant | Purpose |
|---|---|
| INT_MIN | Minimum signed int value |
| INT_MAX | Maximum signed int value |
| UINT_MAX | Maximum unsigned int value |
| LLONG_MIN | Minimum signed long long value |
| LLONG_MAX | Maximum signed long long value |
| ULLONG_MAX | Maximum unsigned long long value |

## Source Code

- `sum1ton.c` – Sum of natural numbers
- `unsignedHighest.c` – Unsigned integer range calculation
- `signedHighest.c` – Signed integer range calculation

## Screenshots

The Screenshots folder contains practical evidence of:

- C program implementation
- GCC compilation and execution
- RISC-V cross-compilation
- Assembly disassembly
- Compiler optimization
- Instruction address analysis
- Spike simulation
- Register debugging
- Signed and unsigned integer experiments
- Troubleshooting and error analysis

## Learning Outcomes

- Understood the fundamentals of RISC-V architecture.
- Understood the difference between ISA and microarchitecture.
- Learned basic Linux commands.
- Learned native and cross-compilation procedures.
- Understood the difference between GCC and RISC-V GCC.
- Executed RISC-V programs using Spike.
- Examined machine instructions using objdump.
- Learned to calculate the number of RISC-V instructions using hexadecimal instruction addresses.
- Understood the effect of compiler optimization on instruction count.
- Learned how to examine processor registers using Spike debugging.
- Understood signed and unsigned integer representation.
- Understood integer ranges, data type limitations and type casting.

## Conclusion

Day 1 provided practical exposure to the RISC-V software toolchain and helped establish a foundation for understanding processor instructions, compilation, simulation and debugging.

The practical experiments helped connect C programming with assembly instructions and provided a better understanding of instruction execution, compiler optimization, register operations and integer representation.

## Acknowledgement

This work was carried out as part of the VSD RISC-V Workshop to gain practical knowledge of RISC-V architecture, software toolchains and processor simulation.
