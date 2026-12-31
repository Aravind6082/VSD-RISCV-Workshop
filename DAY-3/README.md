# Day 3 – TL-Verilog and Makerchip Labs

## Introduction

Day 3 introduces transaction-level Verilog through arithmetic, combinational and sequential logic, pipelines, calculators, validity and behavioural hierarchy. These introductory labs establish the hardware-design concepts used to build the RISC-V CPU on subsequent days.

## Learning Objectives

- Understand pipe signals, widths and combinational logic.
- Use pipeline stages, reset, feedback and validity.
- Explore replicated logic using behavioural hierarchy.

## Tools and Environment

| Tool | Purpose |
|---|---|
| Makerchip IDE | Edit, compile and simulate hardware designs |
| TL-Verilog | Transaction-level RTL and pipeline staging |
| SandPiper / Verilator | HDL translation and simulation within the Makerchip environment |
| GitHub | Documentation and source version control |

## Experiment Index

| Experiment | Local HDL | Original screenshots |
|---|---|---|
| [Arithmetic Operations](Arithmetic/) | 1 | 1 |
| [Pipelining](Pipeline/) | 1 | 2 |
| [Multiplexer (MUX)](Multiplexer/) | 1 | 1 |
| [Calculator 1](Calculator_1/) | 2 | 2 |
| [Calculator 2](Calculator_2/) | 2 | 2 |
| [Counter](Counter/) | 1 | 1 |
| [Counter and Calculator](Counter_and_Calculator/) | 1 | 2 |
| [Cycle Calculator](Cycle_Calculator/) | 1 | 2 |
| [Cycle Calculator with Validity](Cycle_Calculator_with_Validity/) | Not supplied | 2 |
| [Calculator with Single-Value Memory](Calculator_with_Single_Value_Memory/) | Not supplied | 2 |
| [3D Distance Calculator](3D_Distance_Calculator/) | Not supplied | 2 |
| [Conway’s Game of Life](Conways_Game_of_Life/) | 1 | 2 |

## How to Run

1. Open an existing project from [Makerchip Links](Makerchip_Links.md), or open the linked local HDL file in the TL-Verilog editor.
2. Preserve the version header and macro-library include, if present. The original .v files on Days 3 and 4 contain TL-Verilog rather than plain Verilog.
3. Compile and simulate. Examine the generated diagram, waveform, visualization and log where available.
4. Compare results against the experiment verification targets below. Some introductory examples use a cycle-count completion condition rather than a functional assertion.
5. If HDL is missing or mismatched, use the original saved project to obtain the matching design.

**Verification scope:** All images and HDL are the original submitted files. The designs were not recompiled or simulated during repository preparation; the expected results below are targets, not newly verified test results.

## Experiment 1: Arithmetic Operations

### Aim

Implement a basic unsigned addition operation.

### Theory and Working

Two 4-bit constants, 5 and 10, are added to a 5-bit output, which can accommodate the carry of two 4-bit operands.

**Key signals:** $in1, $in2, $out

### Verification and Expected Behaviour

Expected output: 15 (hexadecimal F). The supplied testbench ends after a cycle count, so check the actual output in the waveform.

### Source Code and Makerchip Links

- [Arithmetic.v](Arithmetic/Arithmetic.v)
- [Open Makerchip: Arithmetic](https://www.makerchip.com/v244/ide/~0mZfKcRz/p-0MDc5r)

### Original Simulation Evidence

**Waveform**

![Arithmetic Operations – Waveform](Arithmetic/Arithmetic_Waveform.png)

---

## Experiment 2: Pipelining

### Aim

Explore transaction alignment and staged error propagation.

### Theory and Working

The |comp pipeline accumulates error indications at stages @1, @3 and @6, demonstrating the alignment of signals across pipeline stages.

**Key signals:** $err1, $err2, $err3

### Verification and Expected Behaviour

Inspect the three error flags through their pipeline stages; the supplied design has a cycle-count completion condition.

### Source Code and Makerchip Links

- [Pipeline.v](Pipeline/Pipeline.v)
- [Open Makerchip: Pipeline](https://www.makerchip.com/v244/ide/~0mZfKcRz/p-0Aqc9L)

### Original Simulation Evidence

**Block diagram**

![Pipelining – Block diagram](Pipeline/Pipeline_Diagram.png)

**Waveform**

![Pipelining – Waveform](Pipeline/Pipeline_Waveform.png)

---

## Experiment 3: Multiplexer (MUX)

### Aim

Use a select signal to choose one of multiple input values.

### Theory and Working

A MUX is combinational selection logic. The original screenshot documents the exercise, but the local HDL originally named mux.v contains an incrementing counter.

**Key signals:** Select, data inputs, output; local source has $num

### Verification and Expected Behaviour

Recover the intended circuit from the saved Makerchip project, then check the selected input against the output.

> **Source note:** The supplied Mux.v is byte-identical to Counter.v and is not a correct standalone MUX implementation. It is preserved rather than replaced with invented code.

### Source Code and Makerchip Links

- [Mux.v](Multiplexer/Mux.v)
- [Open Makerchip: Multiplexer](https://www.makerchip.com/v244/ide/~0mZfKcRz/p-0Pmc4x)

### Original Simulation Evidence

**Waveform**

![Multiplexer (MUX) – Waveform](Multiplexer/Mux_Waveform.png)

---

## Experiment 4: Calculator 1

### Aim

Implement arithmetic operator selection.

### Theory and Working

The main source computes addition, subtraction, multiplication and division from two random-derived operands. A two-bit opcode selects the result; this saved source fixes the opcode to addition.

**Key signals:** $val1, $val2, $op, $sum, $diff, $prod, $quot, $cout

### Verification and Expected Behaviour

Check that the selected addition matches the operands. Other operators are not selected by this fixed opcode; division by zero is not guarded.

> **Source note:** The alternate source originally named calucator.v is byte-identical to the pipeline error-propagation example; it is not another working calculator.

### Source Code and Makerchip Links

- [Calculator_1.v](Calculator_1/Calculator_1.v)
- [Calculator_1_Alternate_Source.v](Calculator_1/Calculator_1_Alternate_Source.v)
- [Open Makerchip: Calculator 1](https://www.makerchip.com/v244/ide/~0mZfKcRz/p-0ZOc7M)

### Original Simulation Evidence

**Block diagram**

![Calculator 1 – Block diagram](Calculator_1/Calculator_1_Diagram.png)

**Waveform**

![Calculator 1 – Waveform](Calculator_1/Calculator_1_Waveform.png)

---

## Experiment 5: Calculator 2

### Aim

Review arithmetic result selection and the calculator simulation.

### Theory and Working

The main supplied file implements the same arithmetic and opcode selection as Calculator 1. Its separate alternate file contains staged error propagation.

**Key signals:** $val1, $val2, $op, $cout

### Verification and Expected Behaviour

Compare the captured waveform and selected operation against the saved project.

> **Source note:** The main Calculator 1 and Calculator 2 sources are byte-identical; the alternate matches the pipeline source. Both sets of screenshots and all supplied source entries are retained.

### Source Code and Makerchip Links

- [Calculator_2.v](Calculator_2/Calculator_2.v)
- [Calculator_2_Alternate_Source.v](Calculator_2/Calculator_2_Alternate_Source.v)
- [Open Makerchip: Calculator 2](https://www.makerchip.com/v244/ide/~0mZfKcRz/p-0RYcr2)

### Original Simulation Evidence

**Block diagram**

![Calculator 2 – Block diagram](Calculator_2/Calculator_2_Diagram.png)

**Waveform**

![Calculator 2 – Waveform](Calculator_2/Calculator_2_Waveform.png)

---

## Experiment 6: Counter

### Aim

Implement sequential counting with reset.

### Theory and Working

The 32-bit counter uses the preceding value (>>1), adds one, and initializes to 1 on reset.

**Key signals:** $reset, $num

### Verification and Expected Behaviour

Verify reset to 1 followed by consecutive increments.

### Source Code and Makerchip Links

- [Counter.v](Counter/Counter.v)
- [Open Makerchip: Counter](https://www.makerchip.com/v244/ide/~0zpfpcyB/p-024cVK)

### Original Simulation Evidence

**Waveform**

![Counter – Waveform](Counter/Counter_Waveform.png)

---

## Experiment 7: Counter and Calculator

### Aim

Combine arithmetic operations and sequential control.

### Theory and Working

The saved code contains result selection, sum/difference/product/guarded quotient and an output condition that forces zero during reset or invalid transactions.

**Key signals:** $op, $valid, $reset, $sum, $diff, $prod, $quot, $out

### Verification and Expected Behaviour

Review reset and validity behaviour in the original project.

> **Source note:** The local file appears incomplete: operand/valid definitions and staging indentation need checking in the saved Makerchip version.

### Source Code and Makerchip Links

- [Counter_and_Calculator.v](Counter_and_Calculator/Counter_and_Calculator.v)
- [Open Makerchip: Counter and Calculator](https://www.makerchip.com/v244/ide/~0R6fkc27/p-078czy)

### Original Simulation Evidence

**Block diagram**

![Counter and Calculator – Block diagram](Counter_and_Calculator/Counter_and_Calculator_Diagram.png)

**Waveform**

![Counter and Calculator – Waveform](Counter_and_Calculator/Counter_and_Calculator_Waveform.png)

---

## Experiment 8: Cycle Calculator

### Aim

Understand sequential feedback between calculator transactions.

### Theory and Working

The supplied pipeline alternates the valid flag, feeds back the previous output with two-cycle alignment, uses a fixed second operand of 3 and selects addition. Arithmetic is guarded by a validity/reset condition.

**Key signals:** $valid, $valid_or_reset, $val1, $val2, $out

### Verification and Expected Behaviour

Inspect alternate valid cycles and additions of 3 after reset, accounting for pipeline timing.

### Source Code and Makerchip Links

- [Cycle_Calculator.v](Cycle_Calculator/Cycle_Calculator.v)
- [Open Makerchip: Cycle Calculator](https://www.makerchip.com/v244/ide/~0R6fkc27/p-096czA)

### Original Simulation Evidence

**Block diagram**

![Cycle Calculator – Block diagram](Cycle_Calculator/Cycle_Calculator_Diagram.png)

**Waveform**

![Cycle Calculator – Waveform](Cycle_Calculator/Cycle_Calculator_Waveform.png)

---

## Experiment 9: Cycle Calculator with Validity

### Aim

Use valid transactions to control arithmetic processing.

### Theory and Working

A validity/reset condition allows arithmetic on selected transactions and initialization during reset. The supplied Cycle Calculator HDL already contains this logic.

**Key signals:** $valid, $valid_or_reset, $reset, $out

### Verification and Expected Behaviour

Compare enabled and disabled transaction cycles and verify reset initializes the feedback state.

> **Source note:** No distinct matching HDL was supplied: the file originally named cycle calculator with validity.v actually contains Conway's Game of Life. See [Cycle Calculator source](Cycle_Calculator/Cycle_Calculator.v) for the available gated implementation.

### Source Code and Makerchip Links

- No standalone HDL supplied for this experiment.
- [Open Makerchip: Cycle Calculator with Validity](https://www.makerchip.com/v244/ide/~0R6fkc27/p-00qckj)

### Original Simulation Evidence

**Block diagram**

![Cycle Calculator with Validity – Block diagram](Cycle_Calculator_with_Validity/Cycle_Calculator_with_Validity_Diagram.png)

**Waveform**

![Cycle Calculator with Validity – Waveform](Cycle_Calculator_with_Validity/Cycle_Calculator_with_Validity_Waveform.png)

---

## Experiment 10: Calculator with Single-Value Memory

### Aim

Explore retaining one calculator value for reuse later.

### Theory and Working

A single-value memory retains a selected calculation result and makes it available for a later operation. The supplied diagram and waveform document the exercise; the exact memory-control encoding needs to be recovered from the saved project.

**Key signals:** Calculator result, stored value, memory control, opcode

### Verification and Expected Behaviour

Observe the stored value across save and recall operations in the original project.

> **Source note:** No matching standalone HDL was supplied.

### Source Code and Makerchip Links

- No standalone HDL supplied for this experiment.
- [Open Makerchip: Calculator with Single-Value Memory](https://www.makerchip.com/v244/ide/~0R6fkc27/p-0kQckL)

### Original Simulation Evidence

**Block diagram**

![Calculator with Single-Value Memory – Block diagram](Calculator_with_Single_Value_Memory/Calculator_with_Single_Value_Memory_Diagram.png)

**Waveform**

![Calculator with Single-Value Memory – Waveform](Calculator_with_Single_Value_Memory/Calculator_with_Single_Value_Memory_Waveform.png)

---

## Experiment 11: 3D Distance Calculator

### Aim

Explore behavioural hierarchy for replicated coordinate calculations.

### Theory and Working

The intended 3D Euclidean distance is sqrt(x² + y² + z²). The supplied screenshots visibly show a two-coordinate version with two squared terms; they do not establish a completed 3D extension.

**Key signals:** Coordinate values, squared values, sum of squares, square-root output

### Verification and Expected Behaviour

Check the original project for three coordinate instances and three squared terms before claiming 3D completion.

> **Source note:** No matching standalone HDL was supplied. The original screenshots and link are retained.

### Source Code and Makerchip Links

- No standalone HDL supplied for this experiment.
- [Open Makerchip: 3D Distance Calculator](https://www.makerchip.com/v244/ide/~0R6fkc27/p-0oRcD4)

### Original Simulation Evidence

**Block diagram**

![3D Distance Calculator – Block diagram](3D_Distance_Calculator/3D_Distance_Calculator_Diagram.png)

**Waveform**

![3D Distance Calculator – Waveform](3D_Distance_Calculator/3D_Distance_Calculator_Waveform.png)

---

## Experiment 12: Conway’s Game of Life

### Aim

Explore replicated logic using a 10 × 10 grid.

### Theory and Working

The source uses /yy and /xx behavioural hierarchy, counts neighbouring live cells, and applies survival and birth rules every cycle. It includes population-based testbench logic.

**Key signals:** $alive, $row_cnt, $cnt, $alive_cnt, $stop_cnt

### Verification and Expected Behaviour

Inspect successive generations and neighbour counts. Verify the initialization signal, whose randomization macro is commented out in the saved source.

> **Source note:** The source was incorrectly named cycle calculator with validity.v; its contents identify it as the Conway example. It was moved without changing any HDL bytes.

### Source Code and Makerchip Links

- [Conways_Game_of_Life.v](Conways_Game_of_Life/Conways_Game_of_Life.v)
- [Open Makerchip: Conway’s Game of Life](https://www.makerchip.com/v244/ide/~0R6fkc27/p-0pwc9G)

### Original Simulation Evidence

**Block diagram**

![Conway’s Game of Life – Block diagram](Conways_Game_of_Life/Conways_Game_of_Life_Diagram.png)

**Waveform**

![Conway’s Game of Life – Waveform](Conways_Game_of_Life/Conways_Game_of_Life_Waveform.png)

---

## Repository Notes

The original Day 3 archive has mislabeled/duplicate source files and missing standalone HDL. Each supplied code file and screenshot has been preserved; limitations are noted per experiment.

- Original HDL entries retained: 11.
- Original screenshot entries retained: 21.
- HDL and screenshot bytes are unchanged. Only names, paths and link descriptions were standardized.
- [Makerchip Links](Makerchip_Links.md) lists all original URLs. Their accessibility has not been verified.
- [File Manifest](File_Manifest.csv) records original and corrected paths, source checksums and duplicate disposition.

## Conclusion

These labs introduce the transaction-level design skills needed for the later RISC-V CPU exercises. The provided evidence illustrates the learning process, with source limitations disclosed above.
