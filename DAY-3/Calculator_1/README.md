# Experiment 4: Calculator 1

[Back to Day 3](../README.md)

## Aim

Implement arithmetic operator selection.

## Theory and Working

The main source computes addition, subtraction, multiplication and division from two random-derived operands. A two-bit opcode selects the result; this saved source fixes the opcode to addition.

**Key signals:** $val1, $val2, $op, $sum, $diff, $prod, $quot, $cout

## Verification and Expected Behaviour

Check that the selected addition matches the operands. Other operators are not selected by this fixed opcode; division by zero is not guarded.

> **Source note:** The alternate source originally named calucator.v is byte-identical to the pipeline error-propagation example; it is not another working calculator.

## Source Code and Makerchip Links

- [Calculator_1.v](Calculator_1.v)
- [Calculator_1_Alternate_Source.v](Calculator_1_Alternate_Source.v)
- [Open Makerchip: Calculator 1](https://www.makerchip.com/v244/ide/~0mZfKcRz/p-0ZOc7M)

## Original Simulation Evidence

**Block diagram**

![Calculator 1 – Block diagram](Calculator_1_Diagram.png)

**Waveform**

![Calculator 1 – Waveform](Calculator_1_Waveform.png)

## Simulation Procedure

1. Open the linked Makerchip project or the matching local TL-Verilog source, if available.
2. Compile and simulate in Makerchip.
3. Inspect the waveform and compare with the expected behaviour above.

## Conclusion

This exercise explores calculator 1. The original evidence is retained; the verification targets and source limitations above should be considered before claiming functional completion. No new simulation was performed.
