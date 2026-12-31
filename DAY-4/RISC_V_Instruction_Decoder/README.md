# Experiment 5 – RISC-V Instruction Decoder

[Back to Day 4](../README.md)

## Introduction

This experiment is part of Day 4 – Basic RISC-V CPU Microarchitecture, using an incremental TL-Verilog processor design.

## Aim

Recognize individual instructions using opcode and function fields.

## Theory and Working

The instruction decoder combines opcode, funct3 and relevant funct7 information to distinguish operations within each instruction format. These flags control the ALU and branch logic.

**Key signals:** $opcode, $funct3, $funct7, $dec_bits, operation decode flags

## Verification and Expected Behaviour

Compare the actual instruction stream with its decode flags.

> **Source note:** No standalone HDL was supplied for this folder. Both related original project links are included; subsequent saved processor sources contain instruction decoding.

## Source Code and Makerchip Links

- No standalone HDL supplied for this experiment.
- [Open Makerchip: RISC-V Instruction Decode](https://myth.makerchip.com/v244/ide/~0kRf6cnP/p-096cRA)
- [Open Makerchip: Instruction Decode (additional project)](https://myth.makerchip.com/v244/ide/~0kRf6cnP/p-00qcJj)

## Original Simulation Evidence

**Block diagram**

![RISC-V Instruction Decoder – Block diagram](RISC_V_Instruction_Decoder_Diagram.png)

**Waveform**

![RISC-V Instruction Decoder – Waveform](RISC_V_Instruction_Decoder_Waveform.png)

**CPU visualization**

![RISC-V Instruction Decoder – CPU visualization](RISC_V_Instruction_Decoder_Visualization.png)

## Tools Used

- Makerchip IDE
- TL-Verilog
- SandPiper / Verilator simulation environment

## Execution Procedure

Open one of the original Makerchip project links to obtain the design. No standalone HDL is present in this experiment folder.

## Result and Verification Status

The original screenshots above are the supplied simulation evidence. The expected behaviour is described in the verification section; no new compilation or simulation was performed while adding this README.

## Conclusion

This lab introduces operation-level decoding for execution and control flow.
