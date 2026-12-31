# Experiment 1: Valid Signal Generation

[Back to Day 5](../README.md) · [Makerchip links](../Makerchip_Links.md)

**Tools:** Makerchip, TL-Verilog, SandPiper / Verilator.

## Aim

Identify valid instruction transactions within the pipeline.

## Theory and Working

The validity flag accounts for reset and control-flow changes and participates in register writes, preventing invalid transactions from updating state.

**Key signals:** $valid, $reset, $rf_wr_en, branch controls

## Verification and Expected Behaviour

Inspect valid/invalid cycles. The saved source checks x10 = 45.

## Source Code and Makerchip Links

- [Valid_Signal_Generation.tlv](Valid_Signal_Generation.tlv)
- [Open Makerchip: Valid Signal Generation](https://myth.makerchip.com/v244/ide/~0VOfLcvm/p-0NDcMj)

## Simulation Procedure

1. Open the supplied source or linked Makerchip project.
2. Preserve the TL-Verilog version header and macro includes.
3. Compile and simulate.
4. Compare the waveform and log with the verification targets above.

## Original Simulation Evidence

**Block diagram**

![Valid Signal Generation – Block diagram](Valid_Signal_Generation_Diagram.png)

**Waveform**

![Valid Signal Generation – Waveform](Valid_Signal_Generation_Waveform.png)

**CPU visualization**

![Valid Signal Generation – CPU visualization](Valid_Signal_Generation_Visualization.png)

**Simulation log**

![Valid Signal Generation – Simulation log](Valid_Signal_Generation_Log.png)

## Conclusion

This experiment documents valid signal generation in the pipelined RISC-V design. The original simulation evidence is preserved; no new simulation was performed.
