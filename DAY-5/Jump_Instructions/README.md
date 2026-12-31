# Experiment 11: Jump Instructions

[Back to Day 5](../README.md) · [Makerchip links](../Makerchip_Links.md)

**Tools:** Makerchip, TL-Verilog, SandPiper / Verilator.

## Aim

Implement JAL and JALR redirects and return-address writes.

## Theory and Working

JAL selects a PC-relative target; JALR selects a register-plus-immediate target with bit zero cleared. Valid jump logic suppresses younger wrong-path transactions, and the link value is PC + 4.

**Key signals:** $is_jump, $valid_jump, $jalr_tgt_pc, $br_tgt_pc, $inc_pc, x7, x15

## Verification and Expected Behaviour

Expected x15 = 45 and x7 = 44 (0x2C) for JAL at PC 40. The supplied test executes JAL; JALR needs its own directed test.

> **Source note:** No separate Jump Instructions Makerchip URL was included. The saved local HDL and original evidence are supplied.

## Source Code and Makerchip Links

- [Jump_Instructions.tlv](Jump_Instructions.tlv)

## Simulation Procedure

1. Open the supplied source or linked Makerchip project.
2. Preserve the TL-Verilog version header and macro includes.
3. Compile and simulate.
4. Compare the waveform and log with the verification targets above.

## Original Simulation Evidence

**Block diagram**

![Jump Instructions – Block diagram](Jump_Instructions_Diagram.png)

**Waveform**

![Jump Instructions – Waveform](Jump_Instructions_Waveform.png)

**CPU visualization**

![Jump Instructions – CPU visualization](Jump_Instructions_Visualization.png)

**Simulation log**

![Jump Instructions – Simulation log](Jump_Instructions_Log.png)

## Conclusion

This experiment documents jump instructions in the pipelined RISC-V design. The original simulation evidence is preserved; no new simulation was performed.
