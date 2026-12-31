# Day 5 – Complete Pipelined RISC-V CPU Microarchitecture

## Introduction

Day 5 extends the basic processor with a staged datapath, transaction validity, register forwarding, branch redirection, expanded ALU operations and word-level data memory. The cumulative checkpoints also implement jump logic and selected program-based tests.

## Learning Objectives

- Generate validity and handle pipeline hazards.
- Implement forwarding, branches and expanded ALU decoding.
- Integrate load replay, word memory, write-back and jumps.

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
| [Valid Signal Generation](Valid_Signal_Generation/) | 1 | 4 |
| [3-Cycle RISC-V Processor](3_Cycle_RISC_V/) | 1 | 4 |
| [Register File Bypass](Register_File_Bypass/) | Not supplied | 4 |
| [Branches](Branches/) | 1 | 4 |
| [Complete Instruction Decode](Complete_Instruction_Decode/) | 1 | 4 |
| [Complete ALU](Complete_ALU/) | 1 | 4 |
| [Redirect Loads](Redirect_Loads/) | 1 | 4 |
| [Load Data](Load_Data/) | 1 | 4 |
| [Load Data – Detailed Implementation](Load_Data_Detailed/) | 1 | 4 |
| [Load/Store in Program](Load_Store_in_Program/) | 1 | 4 |
| [Jump Instructions](Jump_Instructions/) | 1 | 4 |

## How to Run

1. Open an existing project from [Makerchip Links](Makerchip_Links.md), or open the linked local HDL file in the TL-Verilog editor.
2. Preserve the version header and macro-library include, if present. The original .v files on Days 3 and 4 contain TL-Verilog rather than plain Verilog.
3. Compile and simulate. Examine the generated diagram, waveform, visualization and log where available.
4. Compare results against the experiment verification targets below. Some introductory examples use a cycle-count completion condition rather than a functional assertion.
5. If HDL is missing or mismatched, use the original saved project to obtain the matching design.

**Verification scope:** All images and HDL are the original submitted files. The designs were not recompiled or simulated during repository preparation; the expected results below are targets, not newly verified test results.

## Experiment 1: Valid Signal Generation

### Aim

Identify valid instruction transactions within the pipeline.

### Theory and Working

The validity flag accounts for reset and control-flow changes and participates in register writes, preventing invalid transactions from updating state.

**Key signals:** $valid, $reset, $rf_wr_en, branch controls

### Verification and Expected Behaviour

Inspect valid/invalid cycles. The saved source checks x10 = 45.

### Source Code and Makerchip Links

- [Valid_Signal_Generation.tlv](Valid_Signal_Generation/Valid_Signal_Generation.tlv)
- [Open Makerchip: Valid Signal Generation](https://myth.makerchip.com/v244/ide/~0VOfLcvm/p-0NDcMj)

### Original Simulation Evidence

**Block diagram**

![Valid Signal Generation – Block diagram](Valid_Signal_Generation/Valid_Signal_Generation_Diagram.png)

**Waveform**

![Valid Signal Generation – Waveform](Valid_Signal_Generation/Valid_Signal_Generation_Waveform.png)

**CPU visualization**

![Valid Signal Generation – CPU visualization](Valid_Signal_Generation/Valid_Signal_Generation_Visualization.png)

**Simulation log**

![Valid Signal Generation – Simulation log](Valid_Signal_Generation/Valid_Signal_Generation_Log.png)

---

## Experiment 2: 3-Cycle RISC-V Processor

### Aim

Distribute CPU processing across pipeline stages.

### Theory and Working

The captured cumulative processor uses @0 for PC, @1 for fetch/decode, @2 for register reads and @3 for execution/write-back. This organization provides a foundation for hazard handling.

**Key signals:** $pc, $instr, register-file ports, $result, $valid

### Verification and Expected Behaviour

Follow an instruction through the stages and compare its result with the register write-back.

> **Source note:** The uploaded HDL is byte-identical to the Branches source; lab-specific images remain separate.

### Source Code and Makerchip Links

- [3_Cycle_RISC_V.tlv](3_Cycle_RISC_V/3_Cycle_RISC_V.tlv)
- [Open Makerchip: 3-Cycle RISC-V (project 1)](https://myth.makerchip.com/v244/ide/~0VOfLcvm/p-0ZOcom)
- [Open Makerchip: 3-Cycle RISC-V (project 2)](https://myth.makerchip.com/v244/ide/~0VOfLcvm/p-00qcrN)

### Original Simulation Evidence

**Block diagram**

![3-Cycle RISC-V Processor – Block diagram](3_Cycle_RISC_V/3_Cycle_RISC_V_Diagram.png)

**Waveform**

![3-Cycle RISC-V Processor – Waveform](3_Cycle_RISC_V/3_Cycle_RISC_V_Waveform.png)

**CPU visualization**

![3-Cycle RISC-V Processor – CPU visualization](3_Cycle_RISC_V/3_Cycle_RISC_V_Visualization.png)

**Supplied simulation log (originally named Simulation Passed)**

![3-Cycle RISC-V Processor – Supplied simulation log (originally named Simulation Passed)](3_Cycle_RISC_V/3_Cycle_RISC_V_Simulation_Passed.png)

---

## Experiment 3: Register File Bypass

### Aim

Resolve read-after-write dependencies by forwarding results.

### Theory and Working

If an older writing instruction has a destination matching a younger source operand, bypass logic selects that write-back value instead of stale register-file data.

**Key signals:** Source indices, older write enable/index/data, operand values

### Verification and Expected Behaviour

Observe a dependent instruction receiving the forwarded value and ensure x0 remains zero.

> **Source note:** No standalone source was included for this lab. The original Makerchip link and subsequent cumulative HDL are available.

### Source Code and Makerchip Links

- No standalone HDL supplied for this experiment.
- [Open Makerchip: Register File Bypass](https://myth.makerchip.com/v244/ide/~0VOfLcvm/p-0kQcq8)

### Original Simulation Evidence

**Block diagram**

![Register File Bypass – Block diagram](Register_File_Bypass/Register_File_Bypass_Diagram.png)

**Waveform**

![Register File Bypass – Waveform](Register_File_Bypass/Register_File_Bypass_Waveform.png)

**CPU visualization**

![Register File Bypass – CPU visualization](Register_File_Bypass/Register_File_Bypass_Visualization.png)

**Supplied simulation log (originally named Simulation Passed)**

![Register File Bypass – Supplied simulation log (originally named Simulation Passed)](Register_File_Bypass/Register_File_Bypass_Simulation_Passed.png)

---

## Experiment 4: Branches

### Aim

Resolve conditional branches in a pipelined processor.

### Theory and Working

The branch comparator determines whether the branch is taken, generates a target address and redirects the PC. Validity logic suppresses wrong-path instructions.

**Key signals:** $taken_br, $valid_taken_br, $br_tgt_pc, $pc, $valid

### Verification and Expected Behaviour

Observe taken BLT redirects and normal sequential flow when the loop condition becomes false.

> **Source note:** The source matches the 3-Cycle RISC-V source byte-for-byte.

### Source Code and Makerchip Links

- [Branches.tlv](Branches/Branches.tlv)
- [Open Makerchip: Branches](https://myth.makerchip.com/v244/ide/~0VOfLcvm/p-0pwcxL)

### Original Simulation Evidence

**Block diagram**

![Branches – Block diagram](Branches/Branches_Diagram.png)

**Waveform**

![Branches – Waveform](Branches/Branches_Waveform.png)

**CPU visualization**

![Branches – CPU visualization](Branches/Branches_Visualization.png)

**Supplied simulation log (originally named Simulation Passed)**

![Branches – Supplied simulation log (originally named Simulation Passed)](Branches/Branches_Simulation_Passed.png)

---

## Experiment 5: Complete Instruction Decode

### Aim

Extend recognition to the integer instruction families introduced in the workshop.

### Theory and Working

Opcode and function bits generate arithmetic, branch, memory and jump flags. Recognizing an opcode does not alone prove that it executes fully or handles every exception.

**Key signals:** $dec_bits, ALU flags, branch flags, memory/jump decode flags

### Verification and Expected Behaviour

Compare supported encodings against their individual flags; test unsupported cases separately.

> **Source note:** The uploaded code is byte-identical to Complete ALU, representing a cumulative checkpoint.

### Source Code and Makerchip Links

- [Complete_Instruction_Decode.tlv](Complete_Instruction_Decode/Complete_Instruction_Decode.tlv)
- [Open Makerchip: Complete Instruction Decode](https://myth.makerchip.com/v244/ide/~0v2fjckr/p-0XxcO3)

### Original Simulation Evidence

**Block diagram**

![Complete Instruction Decode – Block diagram](Complete_Instruction_Decode/Complete_Instruction_Decode_Diagram.png)

**Waveform**

![Complete Instruction Decode – Waveform](Complete_Instruction_Decode/Complete_Instruction_Decode_Waveform.png)

**CPU visualization**

![Complete Instruction Decode – CPU visualization](Complete_Instruction_Decode/Complete_Instruction_Decode_Visualization.png)

**Simulation log**

![Complete Instruction Decode – Simulation log](Complete_Instruction_Decode/Complete_Instruction_Decode_Log.png)

---

## Experiment 6: Complete ALU

### Aim

Extend the datapath beyond ADD and ADDI.

### Theory and Working

The saved ALU selects arithmetic, bitwise, shift and comparison results from decoded flags and includes upper-immediate logic in the cumulative source. The original screenshots document the datapath, not exhaustive instruction verification.

**Key signals:** $src1_value, $src2_value, $imm, $result, ALU flags

### Verification and Expected Behaviour

Compare selected results with operands, including directed signed comparison and shift cases.

> **Source note:** The source matches Complete Instruction Decode byte-for-byte; the two sets of screenshots remain separate.

### Source Code and Makerchip Links

- [Complete_ALU.tlv](Complete_ALU/Complete_ALU.tlv)
- [Open Makerchip: Complete ALU](https://myth.makerchip.com/v244/ide/~0v2fjckr/p-024c8O)

### Original Simulation Evidence

**Block diagram**

![Complete ALU – Block diagram](Complete_ALU/Complete_ALU_Diagram.png)

**Waveform**

![Complete ALU – Waveform](Complete_ALU/Complete_ALU_Waveform.png)

**CPU visualization**

![Complete ALU – CPU visualization](Complete_ALU/Complete_ALU_Visualization.png)

**Supplied simulation log (originally named Simulation Passed)**

![Complete ALU – Supplied simulation log (originally named Simulation Passed)](Complete_ALU/Complete_ALU_Simulation_Passed.png)

---

## Experiment 7: Redirect Loads

### Aim

Handle load latency with invalidation and PC replay.

### Theory and Working

A valid load invalidates younger instructions and redirects the PC to the sequential successor of the load. The saved cumulative source also contains delayed load write-back and memory logic.

**Key signals:** $valid_load, $valid, $pc, $inc_pc, $load_wb

### Verification and Expected Behaviour

Check invalid cycles after LW, resumed execution, and delayed register write-back. The source loads x17 from byte address 16.

### Source Code and Makerchip Links

- [Redirect_Loads.tlv](Redirect_Loads/Redirect_Loads.tlv)
- [Open Makerchip: Redirect Loads](https://myth.makerchip.com/v244/ide/~0QWfEcDN/p-088cYk)

### Original Simulation Evidence

**Block diagram**

![Redirect Loads – Block diagram](Redirect_Loads/Redirect_Loads_Diagram.png)

**Waveform**

![Redirect Loads – Waveform](Redirect_Loads/Redirect_Loads_Waveform.png)

**CPU visualization**

![Redirect Loads – CPU visualization](Redirect_Loads/Redirect_Loads_Visualization.png)

**Simulation log**

![Redirect Loads – Simulation log](Redirect_Loads/Redirect_Loads_Log.png)

---

## Experiment 8: Load Data

### Aim

Integrate word-addressed memory with delayed register write-back.

### Theory and Working

Effective address = source register + immediate. Address bits [5:2] select among sixteen 32-bit words (64 bytes total). @4 drives read/write controls and @5 receives the load data. The source stores at byte address 16 and loads x17.

**Key signals:** $dmem_wr_en, $dmem_rd_en, $dmem_addr, $dmem_wr_data, $ld_data, $rf_wr_data

### Verification and Expected Behaviour

Expected data = 45; byte address 16, word index 4, destination x17. Check the store and delayed load in the saved waveform.

### Source Code and Makerchip Links

- [Load_Data.tlv](Load_Data/Load_Data.tlv)
- [Open Makerchip: Load Data](https://myth.makerchip.com/v244/ide/~0QWfEcDN/p-05nc6o)

### Original Simulation Evidence

**Block diagram**

![Load Data – Block diagram](Load_Data/Load_Data_Diagram.png)

**Waveform**

![Load Data – Waveform](Load_Data/Load_Data_Waveform.png)

**CPU visualization**

![Load Data – CPU visualization](Load_Data/Load_Data_Visualization.png)

**Simulation log**

![Load Data – Simulation log](Load_Data/Load_Data_Log.png)

---

## Experiment 9: Load Data – Detailed Implementation

### Aim

Examine memory operation and delayed load-register update in the cumulative design.

### Theory and Working

The saved design computes the effective byte address, derives the word index and chooses delayed loaded data for write-back. Its source also contains the later JAL self-loop test.

**Key signals:** $valid_load, $load_wb, $dmem_addr, $ld_data, $rf_wr_index, $rf_wr_data

### Verification and Expected Behaviour

The saved test checks x15 = 45 after loading from byte address 4 and x7 = 44 after JAL.

> **Source note:** The uploaded source is byte-identical to Jump Instructions; both experiment folders and their distinct screenshots are preserved.

### Source Code and Makerchip Links

- [Load_Data_Detailed.tlv](Load_Data_Detailed/Load_Data_Detailed.tlv)
- [Open Makerchip: Load Data – Detailed](https://myth.makerchip.com/v244/ide/~0QWfEcDN/p-0lQcXV)

### Original Simulation Evidence

**Block diagram**

![Load Data – Detailed Implementation – Block diagram](Load_Data_Detailed/Load_Data_Detailed_Diagram.png)

**Waveform**

![Load Data – Detailed Implementation – Waveform](Load_Data_Detailed/Load_Data_Detailed_Waveform.png)

**CPU visualization**

![Load Data – Detailed Implementation – CPU visualization](Load_Data_Detailed/Load_Data_Detailed_Visualization.png)

**Simulation log**

![Load Data – Detailed Implementation – Simulation log](Load_Data_Detailed/Load_Data_Detailed_Log.png)

---

## Experiment 10: Load/Store in Program

### Aim

Verify actual memory transfers using the sum of numbers 1–9.

### Theory and Working

After the loop, SW stores x10 at byte address 4 and LW loads the same value into x15. The test checks x15 = 45.

**Key signals:** $dmem_addr, $dmem_wr_data, $ld_data, x10, x15, *passed

### Verification and Expected Behaviour

Expected byte address 4, word index 1, stored/loaded data = 45 (0x2D). Verify loop fall-through and delayed load write-back.

### Source Code and Makerchip Links

- [Load_Store_in_Program.tlv](Load_Store_in_Program/Load_Store_in_Program.tlv)
- [Open Makerchip: Load/Store in Program](https://myth.makerchip.com/v244/ide/~0QWfEcDN/p-0rZc2Y)

### Original Simulation Evidence

**Block diagram**

![Load/Store in Program – Block diagram](Load_Store_in_Program/Load_Store_in_Program_Diagram.png)

**Waveform**

![Load/Store in Program – Waveform](Load_Store_in_Program/Load_Store_in_Program_Waveform.png)

**CPU visualization**

![Load/Store in Program – CPU visualization](Load_Store_in_Program/Load_Store_in_Program_Visualization.png)

**Simulation log**

![Load/Store in Program – Simulation log](Load_Store_in_Program/Load_Store_in_Program_Log.png)

---

## Experiment 11: Jump Instructions

### Aim

Implement JAL and JALR redirects and return-address writes.

### Theory and Working

JAL selects a PC-relative target; JALR selects a register-plus-immediate target with bit zero cleared. Valid jump logic suppresses younger wrong-path transactions, and the link value is PC + 4.

**Key signals:** $is_jump, $valid_jump, $jalr_tgt_pc, $br_tgt_pc, $inc_pc, x7, x15

### Verification and Expected Behaviour

Expected x15 = 45 and x7 = 44 (0x2C) for JAL at PC 40. The supplied test executes JAL; JALR needs its own directed test.

> **Source note:** No separate Jump Instructions Makerchip URL was included. The saved local HDL and original evidence are supplied.

### Source Code and Makerchip Links

- [Jump_Instructions.tlv](Jump_Instructions/Jump_Instructions.tlv)

### Original Simulation Evidence

**Block diagram**

![Jump Instructions – Block diagram](Jump_Instructions/Jump_Instructions_Diagram.png)

**Waveform**

![Jump Instructions – Waveform](Jump_Instructions/Jump_Instructions_Waveform.png)

**CPU visualization**

![Jump Instructions – CPU visualization](Jump_Instructions/Jump_Instructions_Visualization.png)

**Simulation log**

![Jump Instructions – Simulation log](Jump_Instructions/Jump_Instructions_Log.png)

---

## Repository Notes

Identical HDL checkpoints in different named experiments were retained with their original screenshots. Register File Bypass has no standalone HDL. The examples test selected instructions; they do not prove complete RV32I compliance.

- Original HDL entries retained: 10.
- Original screenshot entries retained: 44.
- HDL and screenshot bytes are unchanged. Only names, paths and link descriptions were standardized.
- [Makerchip Links](Makerchip_Links.md) lists all original URLs. Their accessibility has not been verified.
- [File Manifest](File_Manifest.csv) records original and corrected paths, source checksums and duplicate disposition.

## Conclusion

The lab checkpoints show the progression toward a pipelined CPU with forwarding, branches, integer ALU logic, memory access and jumps. Further instruction-specific tests are needed for full architectural verification.
