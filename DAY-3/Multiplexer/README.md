# Experiment 3: Multiplexer (MUX)

[Back to Day 3](../README.md)

## Aim

Use a select signal to choose one of multiple input values.

## Theory and Working

A MUX is combinational selection logic. The original screenshot documents the exercise, but the local HDL originally named mux.v contains an incrementing counter.

**Key signals:** Select, data inputs, output; local source has $num

## Verification and Expected Behaviour

Recover the intended circuit from the saved Makerchip project, then check the selected input against the output.

> **Source note:** The supplied Mux.v is byte-identical to Counter.v and is not a correct standalone MUX implementation. It is preserved rather than replaced with invented code.

## Source Code and Makerchip Links

- [Mux.v](Mux.v)
- [Open Makerchip: Multiplexer](https://www.makerchip.com/v244/ide/~0mZfKcRz/p-0Pmc4x)

## Original Simulation Evidence

**Waveform**

![Multiplexer (MUX) – Waveform](Mux_Waveform.png)

## Simulation Procedure

1. Open the linked Makerchip project or the matching local TL-Verilog source, if available.
2. Compile and simulate in Makerchip.
3. Inspect the waveform and compare with the expected behaviour above.

## Conclusion

This exercise explores multiplexer (mux). The original evidence is retained; the verification targets and source limitations above should be considered before claiming functional completion. No new simulation was performed.
