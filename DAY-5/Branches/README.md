# Experiment 4: Branches

[Back to Day 5](../README.md) · [Makerchip links](../Makerchip_Links.md)

**Tools:** Makerchip, TL-Verilog, SandPiper / Verilator.

## Aim

Resolve conditional branches in a pipelined processor.

## Theory and Working

The branch comparator determines whether the branch is taken, generates a target address and redirects the PC. Validity logic suppresses wrong-path instructions.

**Key signals:** $taken_br, $valid_taken_br, $br_tgt_pc, $pc, $valid

## Verification and Expected Behaviour

Observe taken BLT redirects and normal sequential flow when the loop condition becomes false.

> **Source note:** The source matches the 3-Cycle RISC-V source byte-for-byte.

## Source Code and Makerchip Links

- [Branches.tlv](Branches.tlv)
- [Open Makerchip: Branches](https://myth.makerchip.com/v244/ide/~0VOfLcvm/p-0pwcxL)

## Simulation Procedure

1. Open the supplied source or linked Makerchip project.
2. Preserve the TL-Verilog version header and macro includes.
3. Compile and simulate.
4. Compare the waveform and log with the verification targets above.

## Original Simulation Evidence

**Block diagram**

![Branches – Block diagram](Branches_Diagram.png)

**Waveform**

![Branches – Waveform](Branches_Waveform.png)

**CPU visualization**

![Branches – CPU visualization](Branches_Visualization.png)

**Supplied simulation log (originally named Simulation Passed)**

![Branches – Supplied simulation log (originally named Simulation Passed)](Branches_Simulation_Passed.png)

## Conclusion

This experiment documents branches in the pipelined RISC-V design. The original simulation evidence is preserved; no new simulation was performed.
