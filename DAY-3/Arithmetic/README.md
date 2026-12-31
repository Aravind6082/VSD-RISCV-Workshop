# Experiment 1: Arithmetic Operations

[Back to Day 3](../README.md)

## Aim

Implement a basic unsigned addition operation.

## Theory and Working

Two 4-bit constants, 5 and 10, are added to a 5-bit output, which can accommodate the carry of two 4-bit operands.

**Key signals:** $in1, $in2, $out

## Verification and Expected Behaviour

Expected output: 15 (hexadecimal F). The supplied testbench ends after a cycle count, so check the actual output in the waveform.

## Source Code and Makerchip Links

- [Arithmetic.v](Arithmetic.v)
- [Open Makerchip: Arithmetic](https://www.makerchip.com/v244/ide/~0mZfKcRz/p-0MDc5r)

## Original Simulation Evidence

**Waveform**

![Arithmetic Operations – Waveform](Arithmetic_Waveform.png)

## Simulation Procedure

1. Open the linked Makerchip project or the matching local TL-Verilog source, if available.
2. Compile and simulate in Makerchip.
3. Inspect the waveform and compare with the expected behaviour above.

## Conclusion

This exercise explores arithmetic operations. The original evidence is retained; the verification targets and source limitations above should be considered before claiming functional completion. No new simulation was performed.
