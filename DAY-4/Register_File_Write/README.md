# Experiment 8 – Register File Write

[Back to Day 4](../README.md)

## Introduction

This experiment is part of Day 4 – Basic RISC-V CPU Microarchitecture, using an incremental TL-Verilog processor design.

## Aim

Store results in the destination register.

## Theory and Working

The register-file write interface connects a destination index, result data and write enable. The source write-enable condition excludes x0 and reset.

**Key signals:** $rf_wr_en, $rf_wr_index, $rf_wr_data, $rd_valid, $rd

## Verification and Expected Behaviour

Observe ADD/ADDI writes and verify x0 is never written.

## Source Code and Makerchip Links

- [Register_File_Write.v](Register_File_Write.v)
- [Open Makerchip: Register File Write](https://myth.makerchip.com/v244/ide/~0zpfpcGB/p-0jQclz)

## Original Simulation Evidence

**Block diagram**

![Register File Write – Block diagram](Register_File_Write_Diagram.png)

**Waveform**

![Register File Write – Waveform](Register_File_Write_Waveform.png)

**CPU visualization**

![Register File Write – CPU visualization](Register_File_Write_Visualization.png)

## Tools Used

- Makerchip IDE
- TL-Verilog
- SandPiper / Verilator simulation environment

## Execution Procedure

Open the linked Makerchip project, or load the supplied HDL into the TL-Verilog editor. Preserve its version header and macro includes. Compile and simulate, then inspect the signals listed above.

## Result and Verification Status

The original screenshots above are the supplied simulation evidence. The expected behaviour is described in the verification section; no new compilation or simulation was performed while adding this README.

## Conclusion

This lab completes the basic arithmetic write-back path.
