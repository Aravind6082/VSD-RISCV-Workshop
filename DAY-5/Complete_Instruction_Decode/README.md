# Experiment 5: Complete Instruction Decode

[Back to Day 5](../README.md) · [Makerchip links](../Makerchip_Links.md)

**Tools:** Makerchip, TL-Verilog, SandPiper / Verilator.

## Aim

Extend recognition to the integer instruction families introduced in the workshop.

## Theory and Working

Opcode and function bits generate arithmetic, branch, memory and jump flags. Recognizing an opcode does not alone prove that it executes fully or handles every exception.

**Key signals:** $dec_bits, ALU flags, branch flags, memory/jump decode flags

## Verification and Expected Behaviour

Compare supported encodings against their individual flags; test unsupported cases separately.

> **Source note:** The uploaded code is byte-identical to Complete ALU, representing a cumulative checkpoint.

## Source Code and Makerchip Links

- [Complete_Instruction_Decode.tlv](Complete_Instruction_Decode.tlv)
- [Open Makerchip: Complete Instruction Decode](https://myth.makerchip.com/v244/ide/~0v2fjckr/p-0XxcO3)

## Simulation Procedure

1. Open the supplied source or linked Makerchip project.
2. Preserve the TL-Verilog version header and macro includes.
3. Compile and simulate.
4. Compare the waveform and log with the verification targets above.

## Original Simulation Evidence

**Block diagram**

![Complete Instruction Decode – Block diagram](Complete_Instruction_Decode_Diagram.png)

**Waveform**

![Complete Instruction Decode – Waveform](Complete_Instruction_Decode_Waveform.png)

**CPU visualization**

![Complete Instruction Decode – CPU visualization](Complete_Instruction_Decode_Visualization.png)

**Simulation log**

![Complete Instruction Decode – Simulation log](Complete_Instruction_Decode_Log.png)

## Conclusion

This experiment documents complete instruction decode in the pipelined RISC-V design. The original simulation evidence is preserved; no new simulation was performed.
