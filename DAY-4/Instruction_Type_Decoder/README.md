# Experiment 3 – Instruction Type Decoder

[Back to Day 4](../README.md)

## Introduction

This experiment is part of Day 4 – Basic RISC-V CPU Microarchitecture, using an incremental TL-Verilog processor design.

## Aim

Identify the six basic RISC-V instruction formats.

## Theory and Working

Opcode patterns in instruction bits [6:2] identify R, I, S, B, U and J formats. These flags control subsequent immediate and register-field selection.

**Key signals:** $is_r_instr, $is_i_instr, $is_s_instr, $is_b_instr, $is_u_instr, $is_j_instr

## Verification and Expected Behaviour

Inspect format flags for ADD, ADDI and BLT in the test program.

## Source Code and Makerchip Links

- [Instruction_Type_Decoder.v](Instruction_Type_Decoder.v)
- [Open Makerchip: Instruction Type Decoder](https://myth.makerchip.com/v244/ide/~0kRf6cnP/p-011cn6)

## Original Simulation Evidence

**Block diagram**

![Instruction Type Decoder – Block diagram](Instruction_Type_Decoder_Diagram.png)

**Waveform**

![Instruction Type Decoder – Waveform](Instruction_Type_Decoder_Waveform.png)

**CPU visualization**

![Instruction Type Decoder – CPU visualization](Instruction_Type_Decoder_Visualization.png)

## Tools Used

- Makerchip IDE
- TL-Verilog
- SandPiper / Verilator simulation environment

## Execution Procedure

Open the linked Makerchip project, or load the supplied HDL into the TL-Verilog editor. Preserve its version header and macro includes. Compile and simulate, then inspect the signals listed above.

## Result and Verification Status

The original screenshots above are the supplied simulation evidence. The expected behaviour is described in the verification section; no new compilation or simulation was performed while adding this README.

## Conclusion

This lab establishes format classification for subsequent decoding.
