# Experiment 4 – Instruction Immediate Decode

[Back to Day 4](../README.md)

## Introduction

This experiment is part of Day 4 – Basic RISC-V CPU Microarchitecture, using an incremental TL-Verilog processor design.

## Aim

Construct immediate values from encoded instruction fields.

## Theory and Working

The immediate decoder extracts and sign-extends I/S/B/J fields and forms the shifted U-type immediate. It reconstructs the split branch/jump fields and marks valid register/function fields.

**Key signals:** $imm, $rs1_valid, $rs2_valid, $rd_valid, $funct3_valid, $funct7_valid

## Verification and Expected Behaviour

Check positive ADDI immediate 10 and negative branch displacement -8.

## Source Code and Makerchip Links

- [Instruction_Immediate_Decode.v](Instruction_Immediate_Decode.v)
- [Open Makerchip: Instruction Immediate Decode](https://myth.makerchip.com/v244/ide/~0kRf6cnP/p-05ncgp)

## Original Simulation Evidence

**Block diagram**

![Instruction Immediate Decode – Block diagram](Instruction_Immediate_Decode_Diagram.png)

**Waveform**

![Instruction Immediate Decode – Waveform](Instruction_Immediate_Decode_Waveform.png)

**CPU visualization**

![Instruction Immediate Decode – CPU visualization](Instruction_Immediate_Decode_Visualization.png)

## Tools Used

- Makerchip IDE
- TL-Verilog
- SandPiper / Verilator simulation environment

## Execution Procedure

Open the linked Makerchip project, or load the supplied HDL into the TL-Verilog editor. Preserve its version header and macro includes. Compile and simulate, then inspect the signals listed above.

## Result and Verification Status

The original screenshots above are the supplied simulation evidence. The expected behaviour is described in the verification section; no new compilation or simulation was performed while adding this README.

## Conclusion

This lab establishes immediate reconstruction and field validity for operand selection.
