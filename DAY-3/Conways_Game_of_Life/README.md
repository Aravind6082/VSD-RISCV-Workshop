# Experiment 12: Conway’s Game of Life

[Back to Day 3](../README.md)

## Aim

Explore replicated logic using a 10 × 10 grid.

## Theory and Working

The source uses /yy and /xx behavioural hierarchy, counts neighbouring live cells, and applies survival and birth rules every cycle. It includes population-based testbench logic.

**Key signals:** $alive, $row_cnt, $cnt, $alive_cnt, $stop_cnt

## Verification and Expected Behaviour

Inspect successive generations and neighbour counts. Verify the initialization signal, whose randomization macro is commented out in the saved source.

> **Source note:** The source was incorrectly named cycle calculator with validity.v; its contents identify it as the Conway example. It was moved without changing any HDL bytes.

## Source Code and Makerchip Links

- [Conways_Game_of_Life.v](Conways_Game_of_Life.v)
- [Open Makerchip: Conway’s Game of Life](https://www.makerchip.com/v244/ide/~0R6fkc27/p-0pwc9G)

## Original Simulation Evidence

**Block diagram**

![Conway’s Game of Life – Block diagram](Conways_Game_of_Life_Diagram.png)

**Waveform**

![Conway’s Game of Life – Waveform](Conways_Game_of_Life_Waveform.png)

## Simulation Procedure

1. Open the linked Makerchip project or the matching local TL-Verilog source, if available.
2. Compile and simulate in Makerchip.
3. Inspect the waveform and compare with the expected behaviour above.

## Conclusion

This exercise explores conway’s game of life. The original evidence is retained; the verification targets and source limitations above should be considered before claiming functional completion. No new simulation was performed.
