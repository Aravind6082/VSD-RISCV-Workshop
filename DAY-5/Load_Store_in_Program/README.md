# Experiment 10: Load/Store in Program

[Back to Day 5](../README.md) · [Makerchip links](../Makerchip_Links.md)

**Tools:** Makerchip, TL-Verilog, SandPiper / Verilator.

## Aim

Verify actual memory transfers using the sum of numbers 1–9.

## Theory and Working

After the loop, SW stores x10 at byte address 4 and LW loads the same value into x15. The test checks x15 = 45.

**Key signals:** $dmem_addr, $dmem_wr_data, $ld_data, x10, x15, *passed

## Verification and Expected Behaviour

Expected byte address 4, word index 1, stored/loaded data = 45 (0x2D). Verify loop fall-through and delayed load write-back.

## Source Code and Makerchip Links

- [Load_Store_in_Program.tlv](Load_Store_in_Program.tlv)
- [Open Makerchip: Load/Store in Program](https://myth.makerchip.com/v244/ide/~0QWfEcDN/p-0rZc2Y)

## Simulation Procedure

1. Open the supplied source or linked Makerchip project.
2. Preserve the TL-Verilog version header and macro includes.
3. Compile and simulate.
4. Compare the waveform and log with the verification targets above.

## Original Simulation Evidence

**Block diagram**

![Load/Store in Program – Block diagram](Load_Store_in_Program_Diagram.png)

**Waveform**

![Load/Store in Program – Waveform](Load_Store_in_Program_Waveform.png)

**CPU visualization**

![Load/Store in Program – CPU visualization](Load_Store_in_Program_Visualization.png)

**Simulation log**

![Load/Store in Program – Simulation log](Load_Store_in_Program_Log.png)

## Conclusion

This experiment documents load/store in program in the pipelined RISC-V design. The original simulation evidence is preserved; no new simulation was performed.
