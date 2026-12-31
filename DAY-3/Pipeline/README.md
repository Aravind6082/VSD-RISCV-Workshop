# Experiment 2: Pipelining

[Back to Day 3](../README.md)

## Aim

Explore transaction alignment and staged error propagation.

## Theory and Working

The |comp pipeline accumulates error indications at stages @1, @3 and @6, demonstrating the alignment of signals across pipeline stages.

**Key signals:** $err1, $err2, $err3

## Verification and Expected Behaviour

Inspect the three error flags through their pipeline stages; the supplied design has a cycle-count completion condition.

## Source Code and Makerchip Links

- [Pipeline.v](Pipeline.v)
- [Open Makerchip: Pipeline](https://www.makerchip.com/v244/ide/~0mZfKcRz/p-0Aqc9L)

## Original Simulation Evidence

**Block diagram**

![Pipelining – Block diagram](Pipeline_Diagram.png)

**Waveform**

![Pipelining – Waveform](Pipeline_Waveform.png)

## Simulation Procedure

1. Open the linked Makerchip project or the matching local TL-Verilog source, if available.
2. Compile and simulate in Makerchip.
3. Inspect the waveform and compare with the expected behaviour above.

## Conclusion

This exercise explores pipelining. The original evidence is retained; the verification targets and source limitations above should be considered before claiming functional completion. No new simulation was performed.
