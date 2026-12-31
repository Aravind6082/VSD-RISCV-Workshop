# Experiment 7: Counter and Calculator

[Back to Day 3](../README.md)

## Aim

Combine arithmetic operations and sequential control.

## Theory and Working

The saved code contains result selection, sum/difference/product/guarded quotient and an output condition that forces zero during reset or invalid transactions.

**Key signals:** $op, $valid, $reset, $sum, $diff, $prod, $quot, $out

## Verification and Expected Behaviour

Review reset and validity behaviour in the original project.

> **Source note:** The local file appears incomplete: operand/valid definitions and staging indentation need checking in the saved Makerchip version.

## Source Code and Makerchip Links

- [Counter_and_Calculator.v](Counter_and_Calculator.v)
- [Open Makerchip: Counter and Calculator](https://www.makerchip.com/v244/ide/~0R6fkc27/p-078czy)

## Original Simulation Evidence

**Block diagram**

![Counter and Calculator – Block diagram](Counter_and_Calculator_Diagram.png)

**Waveform**

![Counter and Calculator – Waveform](Counter_and_Calculator_Waveform.png)

## Simulation Procedure

1. Open the linked Makerchip project or the matching local TL-Verilog source, if available.
2. Compile and simulate in Makerchip.
3. Inspect the waveform and compare with the expected behaviour above.

## Conclusion

This exercise explores counter and calculator. The original evidence is retained; the verification targets and source limitations above should be considered before claiming functional completion. No new simulation was performed.
