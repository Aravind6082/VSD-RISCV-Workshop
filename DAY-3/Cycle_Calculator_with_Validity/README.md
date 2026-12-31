# Experiment 9: Cycle Calculator with Validity

[Back to Day 3](../README.md)

## Aim

Use valid transactions to control arithmetic processing.

## Theory and Working

A validity/reset condition allows arithmetic on selected transactions and initialization during reset. The supplied Cycle Calculator HDL already contains this logic.

**Key signals:** $valid, $valid_or_reset, $reset, $out

## Verification and Expected Behaviour

Compare enabled and disabled transaction cycles and verify reset initializes the feedback state.

> **Source note:** No distinct matching HDL was supplied: the file originally named cycle calculator with validity.v actually contains Conway's Game of Life. See [Cycle Calculator source](../Cycle_Calculator/Cycle_Calculator.v) for the available gated implementation.

## Source Code and Makerchip Links

- No standalone HDL supplied for this experiment.
- [Open Makerchip: Cycle Calculator with Validity](https://www.makerchip.com/v244/ide/~0R6fkc27/p-00qckj)

## Original Simulation Evidence

**Block diagram**

![Cycle Calculator with Validity – Block diagram](Cycle_Calculator_with_Validity_Diagram.png)

**Waveform**

![Cycle Calculator with Validity – Waveform](Cycle_Calculator_with_Validity_Waveform.png)

## Simulation Procedure

1. Open the linked Makerchip project or the matching local TL-Verilog source, if available.
2. Compile and simulate in Makerchip.
3. Inspect the waveform and compare with the expected behaviour above.

## Conclusion

This exercise explores cycle calculator with validity. The original evidence is retained; the verification targets and source limitations above should be considered before claiming functional completion. No new simulation was performed.
