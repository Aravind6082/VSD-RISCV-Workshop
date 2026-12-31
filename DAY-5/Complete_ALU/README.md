# Experiment 6: Complete ALU

[Back to Day 5](../README.md) · [Makerchip links](../Makerchip_Links.md)

**Tools:** Makerchip, TL-Verilog, SandPiper / Verilator.

## Aim

Extend the datapath beyond ADD and ADDI.

## Theory and Working

The saved ALU selects arithmetic, bitwise, shift and comparison results from decoded flags and includes upper-immediate logic in the cumulative source. The original screenshots document the datapath, not exhaustive instruction verification.

**Key signals:** $src1_value, $src2_value, $imm, $result, ALU flags

## Verification and Expected Behaviour

Compare selected results with operands, including directed signed comparison and shift cases.

> **Source note:** The source matches Complete Instruction Decode byte-for-byte; the two sets of screenshots remain separate.

## Source Code and Makerchip Links

- [Complete_ALU.tlv](Complete_ALU.tlv)
- [Open Makerchip: Complete ALU](https://myth.makerchip.com/v244/ide/~0v2fjckr/p-024c8O)

## Simulation Procedure

1. Open the supplied source or linked Makerchip project.
2. Preserve the TL-Verilog version header and macro includes.
3. Compile and simulate.
4. Compare the waveform and log with the verification targets above.

## Original Simulation Evidence

**Block diagram**

![Complete ALU – Block diagram](Complete_ALU_Diagram.png)

**Waveform**

![Complete ALU – Waveform](Complete_ALU_Waveform.png)

**CPU visualization**

![Complete ALU – CPU visualization](Complete_ALU_Visualization.png)

**Supplied simulation log (originally named Simulation Passed)**

![Complete ALU – Supplied simulation log (originally named Simulation Passed)](Complete_ALU_Simulation_Passed.png)

## Conclusion

This experiment documents complete alu in the pipelined RISC-V design. The original simulation evidence is preserved; no new simulation was performed.
