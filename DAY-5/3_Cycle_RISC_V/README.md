# Experiment 2: 3-Cycle RISC-V Processor

[Back to Day 5](../README.md) · [Makerchip links](../Makerchip_Links.md)

**Tools:** Makerchip, TL-Verilog, SandPiper / Verilator.

## Aim

Distribute CPU processing across pipeline stages.

## Theory and Working

The captured cumulative processor uses @0 for PC, @1 for fetch/decode, @2 for register reads and @3 for execution/write-back. This organization provides a foundation for hazard handling.

**Key signals:** $pc, $instr, register-file ports, $result, $valid

## Verification and Expected Behaviour

Follow an instruction through the stages and compare its result with the register write-back.

> **Source note:** The uploaded HDL is byte-identical to the Branches source; lab-specific images remain separate.

## Source Code and Makerchip Links

- [3_Cycle_RISC_V.tlv](3_Cycle_RISC_V.tlv)
- [Open Makerchip: 3-Cycle RISC-V (project 1)](https://myth.makerchip.com/v244/ide/~0VOfLcvm/p-0ZOcom)
- [Open Makerchip: 3-Cycle RISC-V (project 2)](https://myth.makerchip.com/v244/ide/~0VOfLcvm/p-00qcrN)

## Simulation Procedure

1. Open the supplied source or linked Makerchip project.
2. Preserve the TL-Verilog version header and macro includes.
3. Compile and simulate.
4. Compare the waveform and log with the verification targets above.

## Original Simulation Evidence

**Block diagram**

![3-Cycle RISC-V Processor – Block diagram](3_Cycle_RISC_V_Diagram.png)

**Waveform**

![3-Cycle RISC-V Processor – Waveform](3_Cycle_RISC_V_Waveform.png)

**CPU visualization**

![3-Cycle RISC-V Processor – CPU visualization](3_Cycle_RISC_V_Visualization.png)

**Supplied simulation log (originally named Simulation Passed)**

![3-Cycle RISC-V Processor – Supplied simulation log (originally named Simulation Passed)](3_Cycle_RISC_V_Simulation_Passed.png)

## Conclusion

This experiment documents 3-cycle risc-v processor in the pipelined RISC-V design. The original simulation evidence is preserved; no new simulation was performed.
