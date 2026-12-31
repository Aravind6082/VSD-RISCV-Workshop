# Experiment 9 – Branch and Testbench

[Back to Day 4](../README.md)

## Introduction

This experiment is part of Day 4 – Basic RISC-V CPU Microarchitecture, using an incremental TL-Verilog processor design.

## Aim

Implement conditional control flow and functional verification of the sum program.

## Theory and Working

The branch comparator evaluates equality and signed/unsigned comparisons. A taken branch selects its target PC; otherwise execution proceeds sequentially. The included test checks x10 for 45.

**Key signals:** $taken_br, $br_tgt_pc, $pc, $imm, x10, *passed

## Verification and Expected Behaviour

Expected sum 1 + 2 + … + 9 = 45. Check loop fall-through and the supplied log.

## Source Code and Makerchip Links

- [Branch_and_Testbench.v](Branch_and_Testbench.v)
- [Open Makerchip: Branch and Testbench](https://myth.makerchip.com/v244/ide/~0kRf6cnP/p-0rZcwW)

## Original Simulation Evidence

**Block diagram**

![Branch and Testbench – Block diagram](Branch_and_Testbench_Diagram.png)

**Waveform**

![Branch and Testbench – Waveform](Branch_and_Testbench_Waveform.png)

**CPU visualization**

![Branch and Testbench – CPU visualization](Branch_and_Testbench_Visualization.png)

**Supplied simulation log (originally named Simulation Passed)**

![Branch and Testbench – Supplied simulation log (originally named Simulation Passed)](Branch_and_Testbench_Simulation_Passed.png)

## Tools Used

- Makerchip IDE
- TL-Verilog
- SandPiper / Verilator simulation environment

## Execution Procedure

Open the linked Makerchip project, or load the supplied HDL into the TL-Verilog editor. Preserve its version header and macro includes. Compile and simulate, then inspect the signals listed above.

## Result and Verification Status

The original screenshots above are the supplied simulation evidence. The expected behaviour is described in the verification section; no new compilation or simulation was performed while adding this README.

## Conclusion

This lab integrates conditional control flow with a functional sum-program test targeting 45.
