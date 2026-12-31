# Experiment 1 – Next Program Counter

[Back to Day 4](../README.md)

## Introduction

This experiment is part of Day 4 – Basic RISC-V CPU Microarchitecture, using an incremental TL-Verilog processor design.

## Aim

Build a sequential program counter.

## Theory and Working

The PC initializes to zero after reset and advances by four bytes for each sequential 32-bit instruction.

**Key signals:** $reset, $pc, $inc_pc

## Verification and Expected Behaviour

Verify initialization and the 4-byte increment. Branch redirection is added later.

## Source Code and Makerchip Links

- [Next_PC.v](Next_PC.v)
- [Open Makerchip: Next PC](https://myth.makerchip.com/v244/ide/~0kRf6cnP/p-0Vpc2W)

## Original Simulation Evidence

**Block diagram**

![Next Program Counter – Block diagram](Next_PC_Diagram.png)

**Waveform**

![Next Program Counter – Waveform](Next_PC_Waveform.png)

## Tools Used

- Makerchip IDE
- TL-Verilog
- SandPiper / Verilator simulation environment

## Execution Procedure

Open the linked Makerchip project, or load the supplied HDL into the TL-Verilog editor. Preserve its version header and macro includes. Compile and simulate, then inspect the signals listed above.

## Result and Verification Status

The original screenshots above are the supplied simulation evidence. The expected behaviour is described in the verification section; no new compilation or simulation was performed while adding this README.

## Conclusion

This lab introduces sequential PC generation, the foundation of instruction fetching.
