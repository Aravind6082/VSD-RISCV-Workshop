# Experiment 6: Counter

[Back to Day 3](../README.md)

## Aim

Implement sequential counting with reset.

## Theory and Working

The 32-bit counter uses the preceding value (>>1), adds one, and initializes to 1 on reset.

**Key signals:** $reset, $num

## Verification and Expected Behaviour

Verify reset to 1 followed by consecutive increments.

## Source Code and Makerchip Links

- [Counter.v](Counter.v)
- [Open Makerchip: Counter](https://www.makerchip.com/v244/ide/~0zpfpcyB/p-024cVK)

## Original Simulation Evidence

**Waveform**

![Counter – Waveform](Counter_Waveform.png)

## Simulation Procedure

1. Open the linked Makerchip project or the matching local TL-Verilog source, if available.
2. Compile and simulate in Makerchip.
3. Inspect the waveform and compare with the expected behaviour above.

## Conclusion

This exercise explores counter. The original evidence is retained; the verification targets and source limitations above should be considered before claiming functional completion. No new simulation was performed.
