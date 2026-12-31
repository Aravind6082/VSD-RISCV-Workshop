# Experiment 7 – ALU Operations

[Back to Day 4](../README.md)

## Introduction

This experiment is part of Day 4 – Basic RISC-V CPU Microarchitecture, using an incremental TL-Verilog processor design.

## Aim

Execute arithmetic using instruction decoding and source operands.

## Theory and Working

The saved incremental ALU selects register-plus-immediate addition for ADDI and register-plus-register addition for ADD, then feeds the write-back interface.

**Key signals:** $is_add, $is_addi, $src1_value, $src2_value, $imm, $result

## Verification and Expected Behaviour

Compare the expected 32-bit sum to the ALU result. Other operations are developed on Day 5.

## Source Code and Makerchip Links

- [ALU_Operations.v](ALU_Operations.v)
- [Open Makerchip: ALU Operations](https://myth.makerchip.com/v244/ide/~0kRf6cnP/p-0nQclO)

## Original Simulation Evidence

**Block diagram**

![ALU Operations – Block diagram](ALU_Operations_Diagram.png)

**Waveform**

![ALU Operations – Waveform](ALU_Operations_Waveform.png)

**CPU visualization**

![ALU Operations – CPU visualization](ALU_Operations_Visualization.png)

## Tools Used

- Makerchip IDE
- TL-Verilog
- SandPiper / Verilator simulation environment

## Execution Procedure

Open the linked Makerchip project, or load the supplied HDL into the TL-Verilog editor. Preserve its version header and macro includes. Compile and simulate, then inspect the signals listed above.

## Result and Verification Status

The original screenshots above are the supplied simulation evidence. The expected behaviour is described in the verification section; no new compilation or simulation was performed while adding this README.

## Conclusion

This lab introduces ADD and ADDI execution and result generation.
