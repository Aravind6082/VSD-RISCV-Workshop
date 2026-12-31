# Experiment 8: Load Data

[Back to Day 5](../README.md) · [Makerchip links](../Makerchip_Links.md)

**Tools:** Makerchip, TL-Verilog, SandPiper / Verilator.

## Aim

Integrate word-addressed memory with delayed register write-back.

## Theory and Working

Effective address = source register + immediate. Address bits [5:2] select among sixteen 32-bit words (64 bytes total). @4 drives read/write controls and @5 receives the load data. The source stores at byte address 16 and loads x17.

**Key signals:** $dmem_wr_en, $dmem_rd_en, $dmem_addr, $dmem_wr_data, $ld_data, $rf_wr_data

## Verification and Expected Behaviour

Expected data = 45; byte address 16, word index 4, destination x17. Check the store and delayed load in the saved waveform.

## Source Code and Makerchip Links

- [Load_Data.tlv](Load_Data.tlv)
- [Open Makerchip: Load Data](https://myth.makerchip.com/v244/ide/~0QWfEcDN/p-05nc6o)

## Simulation Procedure

1. Open the supplied source or linked Makerchip project.
2. Preserve the TL-Verilog version header and macro includes.
3. Compile and simulate.
4. Compare the waveform and log with the verification targets above.

## Original Simulation Evidence

**Block diagram**

![Load Data – Block diagram](Load_Data_Diagram.png)

**Waveform**

![Load Data – Waveform](Load_Data_Waveform.png)

**CPU visualization**

![Load Data – CPU visualization](Load_Data_Visualization.png)

**Simulation log**

![Load Data – Simulation log](Load_Data_Log.png)

## Conclusion

This experiment documents load data in the pipelined RISC-V design. The original simulation evidence is preserved; no new simulation was performed.
