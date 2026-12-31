# Experiment 2 – Instruction Fetch

[Back to Day 4](../README.md)

## Introduction

This experiment is part of Day 4 – Basic RISC-V CPU Microarchitecture, using an incremental TL-Verilog processor design.

## Aim

Fetch an instruction using the program counter.

## Theory and Working

The enabled instruction-memory port converts a byte PC to a word index by selecting address bits above bit 1, and returns a 32-bit instruction.

**Key signals:** $imem_rd_en, $imem_rd_addr, $imem_rd_data, $instr

## Verification and Expected Behaviour

Compare sequential fetch addresses and returned instruction words with the assembled program.

## Source Code and Makerchip Links

- [Instruction_Fetch.v](Instruction_Fetch.v)
- [Open Makerchip: Instruction Fetch](https://myth.makerchip.com/v244/ide/~0kRf6cnP/p-0XxcBy)

## Original Simulation Evidence

**Block diagram**

![Instruction Fetch – Block diagram](Instruction_Fetch_Diagram.png)

**Waveform**

![Instruction Fetch – Waveform](Instruction_Fetch_Waveform.png)

**CPU visualization**

![Instruction Fetch – CPU visualization](Instruction_Fetch_Visualization.png)

## Tools Used

- Makerchip IDE
- TL-Verilog
- SandPiper / Verilator simulation environment

## Execution Procedure

Open the linked Makerchip project, or load the supplied HDL into the TL-Verilog editor. Preserve its version header and macro includes. Compile and simulate, then inspect the signals listed above.

## Result and Verification Status

The original screenshots above are the supplied simulation evidence. The expected behaviour is described in the verification section; no new compilation or simulation was performed while adding this README.

## Conclusion

This lab connects the program counter to instruction memory and introduces instruction retrieval.
