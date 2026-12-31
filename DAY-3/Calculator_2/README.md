# Experiment 5: Calculator 2

[Back to Day 3](../README.md)

## Aim

Review arithmetic result selection and the calculator simulation.

## Theory and Working

The main supplied file implements the same arithmetic and opcode selection as Calculator 1. Its separate alternate file contains staged error propagation.

**Key signals:** $val1, $val2, $op, $cout

## Verification and Expected Behaviour

Compare the captured waveform and selected operation against the saved project.

> **Source note:** The main Calculator 1 and Calculator 2 sources are byte-identical; the alternate matches the pipeline source. Both sets of screenshots and all supplied source entries are retained.

## Source Code and Makerchip Links

- [Calculator_2.v](Calculator_2.v)
- [Calculator_2_Alternate_Source.v](Calculator_2_Alternate_Source.v)
- [Open Makerchip: Calculator 2](https://www.makerchip.com/v244/ide/~0mZfKcRz/p-0RYcr2)

## Original Simulation Evidence

**Block diagram**

![Calculator 2 – Block diagram](Calculator_2_Diagram.png)

**Waveform**

![Calculator 2 – Waveform](Calculator_2_Waveform.png)

## Simulation Procedure

1. Open the linked Makerchip project or the matching local TL-Verilog source, if available.
2. Compile and simulate in Makerchip.
3. Inspect the waveform and compare with the expected behaviour above.

## Conclusion

This exercise explores calculator 2. The original evidence is retained; the verification targets and source limitations above should be considered before claiming functional completion. No new simulation was performed.
