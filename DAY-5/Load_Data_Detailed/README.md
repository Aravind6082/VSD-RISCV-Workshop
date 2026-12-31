# Experiment 9: Load Data – Detailed Implementation

[Back to Day 5](../README.md) · [Makerchip links](../Makerchip_Links.md)

**Tools:** Makerchip, TL-Verilog, SandPiper / Verilator.

## Aim

Examine memory operation and delayed load-register update in the cumulative design.

## Theory and Working

The saved design computes the effective byte address, derives the word index and chooses delayed loaded data for write-back. Its source also contains the later JAL self-loop test.

**Key signals:** $valid_load, $load_wb, $dmem_addr, $ld_data, $rf_wr_index, $rf_wr_data

## Verification and Expected Behaviour

The saved test checks x15 = 45 after loading from byte address 4 and x7 = 44 after JAL.

> **Source note:** The uploaded source is byte-identical to Jump Instructions; both experiment folders and their distinct screenshots are preserved.

## Source Code and Makerchip Links

- [Load_Data_Detailed.tlv](Load_Data_Detailed.tlv)
- [Open Makerchip: Load Data – Detailed](https://myth.makerchip.com/v244/ide/~0QWfEcDN/p-0lQcXV)

## Simulation Procedure

1. Open the supplied source or linked Makerchip project.
2. Preserve the TL-Verilog version header and macro includes.
3. Compile and simulate.
4. Compare the waveform and log with the verification targets above.

## Original Simulation Evidence

**Block diagram**

![Load Data – Detailed Implementation – Block diagram](Load_Data_Detailed_Diagram.png)

**Waveform**

![Load Data – Detailed Implementation – Waveform](Load_Data_Detailed_Waveform.png)

**CPU visualization**

![Load Data – Detailed Implementation – CPU visualization](Load_Data_Detailed_Visualization.png)

**Simulation log**

![Load Data – Detailed Implementation – Simulation log](Load_Data_Detailed_Log.png)

## Conclusion

This experiment documents load data – detailed implementation in the pipelined RISC-V design. The original simulation evidence is preserved; no new simulation was performed.
