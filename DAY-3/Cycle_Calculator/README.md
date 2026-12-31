# Experiment 8: Cycle Calculator

[Back to Day 3](../README.md)

## Aim

Understand sequential feedback between calculator transactions.

## Theory and Working

The supplied pipeline alternates the valid flag, feeds back the previous output with two-cycle alignment, uses a fixed second operand of 3 and selects addition. Arithmetic is guarded by a validity/reset condition.

**Key signals:** $valid, $valid_or_reset, $val1, $val2, $out

## Verification and Expected Behaviour

Inspect alternate valid cycles and additions of 3 after reset, accounting for pipeline timing.

## Source Code and Makerchip Links

- [Cycle_Calculator.v](Cycle_Calculator.v)
- [Open Makerchip: Cycle Calculator](https://www.makerchip.com/v244/ide/~0R6fkc27/p-096czA)

## Original Simulation Evidence

**Block diagram**

![Cycle Calculator – Block diagram](Cycle_Calculator_Diagram.png)

**Waveform**

![Cycle Calculator – Waveform](Cycle_Calculator_Waveform.png)

## Simulation Procedure

1. Open the linked Makerchip project or the matching local TL-Verilog source, if available.
2. Compile and simulate in Makerchip.
3. Inspect the waveform and compare with the expected behaviour above.

## Conclusion

This exercise explores cycle calculator. The original evidence is retained; the verification targets and source limitations above should be considered before claiming functional completion. No new simulation was performed.
