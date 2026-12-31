# Experiment 6 – Register File Read

[Back to Day 4](../README.md)

## Introduction

This experiment is part of Day 4 – Basic RISC-V CPU Microarchitecture, using an incremental TL-Verilog processor design.

## Aim

Retrieve two source operands from the register file.

## Theory and Working

Source register indices drive the read ports, while validity signals enable reads for the appropriate instruction types. The saved cumulative source includes decoding and addition logic.

**Key signals:** $rf_rd_en1, $rf_rd_en2, $rf_rd_index1, $rf_rd_index2, $rf_rd_data1, $rf_rd_data2

## Verification and Expected Behaviour

Check rs1/rs2 index values and returned register contents.

## Source Code and Makerchip Links

- [Register_File_Read.v](Register_File_Read.v)
- [Open Makerchip: Register File Read](https://myth.makerchip.com/v244/ide/~0kRf6cnP/p-0jQcl1)

## Original Simulation Evidence

**Block diagram**

![Register File Read – Block diagram](Register_File_Read_Diagram.png)

**Waveform**

![Register File Read – Waveform](Register_File_Read_Waveform.png)

**CPU visualization**

![Register File Read – CPU visualization](Register_File_Read_Visualization.png)

## Tools Used

- Makerchip IDE
- TL-Verilog
- SandPiper / Verilator simulation environment

## Execution Procedure

Open the linked Makerchip project, or load the supplied HDL into the TL-Verilog editor. Preserve its version header and macro includes. Compile and simulate, then inspect the signals listed above.

## Result and Verification Status

The original screenshots above are the supplied simulation evidence. The expected behaviour is described in the verification section; no new compilation or simulation was performed while adding this README.

## Conclusion

This lab connects decoded register indices to the operand read ports.
