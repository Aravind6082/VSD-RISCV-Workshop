# Day 4 – Basic RISC-V CPU Microarchitecture

## Introduction

Day 4 develops the basic datapath of a 32-bit RISC-V processor in incremental labs, starting with program counter and instruction fetch and progressing to decoding, register-file access, basic ALU operations and control flow. The sum-of-natural-numbers program provides a focused verification case.

## Learning Objectives

- Understand PC and instruction memory.
- Decode instruction formats, immediate values and register fields.
- Implement register read/write, ADD/ADDI and branch testing.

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
| [Next Program Counter](Next_PC/) | 1 | 2 |
| [Instruction Fetch](Instruction_Fetch/) | 1 | 3 |
| [Instruction Type Decoder](Instruction_Type_Decoder/) | 1 | 3 |
| [Instruction Immediate Decode](Instruction_Immediate_Decode/) | 1 | 3 |
| [RISC-V Instruction Decoder](RISC_V_Instruction_Decoder/) | Not supplied | 3 |
| [Register File Read](Register_File_Read/) | 1 | 3 |
| [ALU Operations](ALU_Operations/) | 1 | 3 |
| [Register File Write](Register_File_Write/) | 1 | 3 |
| [Branch and Testbench](Branch_and_Testbench/) | 1 | 4 |

## How to Run

1. Open an existing project from [Makerchip Links](Makerchip_Links.md), or open the linked local HDL file in the TL-Verilog editor.
2. Preserve the version header and macro-library include, if present. The original .v files on Days 3 and 4 contain TL-Verilog rather than plain Verilog.
3. Compile and simulate. Examine the generated diagram, waveform, visualization and log where available.
4. Compare results against the experiment verification targets below. Some introductory examples use a cycle-count completion condition rather than a functional assertion.
5. If HDL is missing or mismatched, use the original saved project to obtain the matching design.

**Verification scope:** All images and HDL are the original submitted files. The designs were not recompiled or simulated during repository preparation; the expected results below are targets, not newly verified test results.

## Experiment 1: Next Program Counter

### Aim

Build a sequential program counter.

### Theory and Working

The PC initializes to zero after reset and advances by four bytes for each sequential 32-bit instruction.

**Key signals:** $reset, $pc, $inc_pc

### Verification and Expected Behaviour

Verify initialization and the 4-byte increment. Branch redirection is added later.

### Source Code and Makerchip Links

- [Next_PC.v](Next_PC/Next_PC.v)
- [Open Makerchip: Next PC](https://myth.makerchip.com/v244/ide/~0kRf6cnP/p-0Vpc2W)

### Original Simulation Evidence

**Block diagram**

![Next Program Counter – Block diagram](Next_PC/Next_PC_Diagram.png)

**Waveform**

![Next Program Counter – Waveform](Next_PC/Next_PC_Waveform.png)

---

## Experiment 2: Instruction Fetch

### Aim

Fetch an instruction using the program counter.

### Theory and Working

The enabled instruction-memory port converts a byte PC to a word index by selecting address bits above bit 1, and returns a 32-bit instruction.

**Key signals:** $imem_rd_en, $imem_rd_addr, $imem_rd_data, $instr

### Verification and Expected Behaviour

Compare sequential fetch addresses and returned instruction words with the assembled program.

### Source Code and Makerchip Links

- [Instruction_Fetch.v](Instruction_Fetch/Instruction_Fetch.v)
- [Open Makerchip: Instruction Fetch](https://myth.makerchip.com/v244/ide/~0kRf6cnP/p-0XxcBy)

### Original Simulation Evidence

**Block diagram**

![Instruction Fetch – Block diagram](Instruction_Fetch/Instruction_Fetch_Diagram.png)

**Waveform**

![Instruction Fetch – Waveform](Instruction_Fetch/Instruction_Fetch_Waveform.png)

**CPU visualization**

![Instruction Fetch – CPU visualization](Instruction_Fetch/Instruction_Fetch_Visualization.png)

---

## Experiment 3: Instruction Type Decoder

### Aim

Identify the six basic RISC-V instruction formats.

### Theory and Working

Opcode patterns in instruction bits [6:2] identify R, I, S, B, U and J formats. These flags control subsequent immediate and register-field selection.

**Key signals:** $is_r_instr, $is_i_instr, $is_s_instr, $is_b_instr, $is_u_instr, $is_j_instr

### Verification and Expected Behaviour

Inspect format flags for ADD, ADDI and BLT in the test program.

### Source Code and Makerchip Links

- [Instruction_Type_Decoder.v](Instruction_Type_Decoder/Instruction_Type_Decoder.v)
- [Open Makerchip: Instruction Type Decoder](https://myth.makerchip.com/v244/ide/~0kRf6cnP/p-011cn6)

### Original Simulation Evidence

**Block diagram**

![Instruction Type Decoder – Block diagram](Instruction_Type_Decoder/Instruction_Type_Decoder_Diagram.png)

**Waveform**

![Instruction Type Decoder – Waveform](Instruction_Type_Decoder/Instruction_Type_Decoder_Waveform.png)

**CPU visualization**

![Instruction Type Decoder – CPU visualization](Instruction_Type_Decoder/Instruction_Type_Decoder_Visualization.png)

---

## Experiment 4: Instruction Immediate Decode

### Aim

Construct immediate values from encoded instruction fields.

### Theory and Working

The immediate decoder extracts and sign-extends I/S/B/J fields and forms the shifted U-type immediate. It reconstructs the split branch/jump fields and marks valid register/function fields.

**Key signals:** $imm, $rs1_valid, $rs2_valid, $rd_valid, $funct3_valid, $funct7_valid

### Verification and Expected Behaviour

Check positive ADDI immediate 10 and negative branch displacement -8.

### Source Code and Makerchip Links

- [Instruction_Immediate_Decode.v](Instruction_Immediate_Decode/Instruction_Immediate_Decode.v)
- [Open Makerchip: Instruction Immediate Decode](https://myth.makerchip.com/v244/ide/~0kRf6cnP/p-05ncgp)

### Original Simulation Evidence

**Block diagram**

![Instruction Immediate Decode – Block diagram](Instruction_Immediate_Decode/Instruction_Immediate_Decode_Diagram.png)

**Waveform**

![Instruction Immediate Decode – Waveform](Instruction_Immediate_Decode/Instruction_Immediate_Decode_Waveform.png)

**CPU visualization**

![Instruction Immediate Decode – CPU visualization](Instruction_Immediate_Decode/Instruction_Immediate_Decode_Visualization.png)

---

## Experiment 5: RISC-V Instruction Decoder

### Aim

Recognize individual instructions using opcode and function fields.

### Theory and Working

The instruction decoder combines opcode, funct3 and relevant funct7 information to distinguish operations within each instruction format. These flags control the ALU and branch logic.

**Key signals:** $opcode, $funct3, $funct7, $dec_bits, operation decode flags

### Verification and Expected Behaviour

Compare the actual instruction stream with its decode flags.

> **Source note:** No standalone HDL was supplied for this folder. Both related original project links are included; subsequent saved processor sources contain instruction decoding.

### Source Code and Makerchip Links

- No standalone HDL supplied for this experiment.
- [Open Makerchip: RISC-V Instruction Decode](https://myth.makerchip.com/v244/ide/~0kRf6cnP/p-096cRA)
- [Open Makerchip: Instruction Decode (additional project)](https://myth.makerchip.com/v244/ide/~0kRf6cnP/p-00qcJj)

### Original Simulation Evidence

**Block diagram**

![RISC-V Instruction Decoder – Block diagram](RISC_V_Instruction_Decoder/RISC_V_Instruction_Decoder_Diagram.png)

**Waveform**

![RISC-V Instruction Decoder – Waveform](RISC_V_Instruction_Decoder/RISC_V_Instruction_Decoder_Waveform.png)

**CPU visualization**

![RISC-V Instruction Decoder – CPU visualization](RISC_V_Instruction_Decoder/RISC_V_Instruction_Decoder_Visualization.png)

---

## Experiment 6: Register File Read

### Aim

Retrieve two source operands from the register file.

### Theory and Working

Source register indices drive the read ports, while validity signals enable reads for the appropriate instruction types. The saved cumulative source includes decoding and addition logic.

**Key signals:** $rf_rd_en1, $rf_rd_en2, $rf_rd_index1, $rf_rd_index2, $rf_rd_data1, $rf_rd_data2

### Verification and Expected Behaviour

Check rs1/rs2 index values and returned register contents.

### Source Code and Makerchip Links

- [Register_File_Read.v](Register_File_Read/Register_File_Read.v)
- [Open Makerchip: Register File Read](https://myth.makerchip.com/v244/ide/~0kRf6cnP/p-0jQcl1)

### Original Simulation Evidence

**Block diagram**

![Register File Read – Block diagram](Register_File_Read/Register_File_Read_Diagram.png)

**Waveform**

![Register File Read – Waveform](Register_File_Read/Register_File_Read_Waveform.png)

**CPU visualization**

![Register File Read – CPU visualization](Register_File_Read/Register_File_Read_Visualization.png)

---

## Experiment 7: ALU Operations

### Aim

Execute arithmetic using instruction decoding and source operands.

### Theory and Working

The saved incremental ALU selects register-plus-immediate addition for ADDI and register-plus-register addition for ADD, then feeds the write-back interface.

**Key signals:** $is_add, $is_addi, $src1_value, $src2_value, $imm, $result

### Verification and Expected Behaviour

Compare the expected 32-bit sum to the ALU result. Other operations are developed on Day 5.

### Source Code and Makerchip Links

- [ALU_Operations.v](ALU_Operations/ALU_Operations.v)
- [Open Makerchip: ALU Operations](https://myth.makerchip.com/v244/ide/~0kRf6cnP/p-0nQclO)

### Original Simulation Evidence

**Block diagram**

![ALU Operations – Block diagram](ALU_Operations/ALU_Operations_Diagram.png)

**Waveform**

![ALU Operations – Waveform](ALU_Operations/ALU_Operations_Waveform.png)

**CPU visualization**

![ALU Operations – CPU visualization](ALU_Operations/ALU_Operations_Visualization.png)

---

## Experiment 8: Register File Write

### Aim

Store results in the destination register.

### Theory and Working

The register-file write interface connects a destination index, result data and write enable. The source write-enable condition excludes x0 and reset.

**Key signals:** $rf_wr_en, $rf_wr_index, $rf_wr_data, $rd_valid, $rd

### Verification and Expected Behaviour

Observe ADD/ADDI writes and verify x0 is never written.

### Source Code and Makerchip Links

- [Register_File_Write.v](Register_File_Write/Register_File_Write.v)
- [Open Makerchip: Register File Write](https://myth.makerchip.com/v244/ide/~0zpfpcGB/p-0jQclz)

### Original Simulation Evidence

**Block diagram**

![Register File Write – Block diagram](Register_File_Write/Register_File_Write_Diagram.png)

**Waveform**

![Register File Write – Waveform](Register_File_Write/Register_File_Write_Waveform.png)

**CPU visualization**

![Register File Write – CPU visualization](Register_File_Write/Register_File_Write_Visualization.png)

---

## Experiment 9: Branch and Testbench

### Aim

Implement conditional control flow and functional verification of the sum program.

### Theory and Working

The branch comparator evaluates equality and signed/unsigned comparisons. A taken branch selects its target PC; otherwise execution proceeds sequentially. The included test checks x10 for 45.

**Key signals:** $taken_br, $br_tgt_pc, $pc, $imm, x10, *passed

### Verification and Expected Behaviour

Expected sum 1 + 2 + … + 9 = 45. Check loop fall-through and the supplied log.

### Source Code and Makerchip Links

- [Branch_and_Testbench.v](Branch_and_Testbench/Branch_and_Testbench.v)
- [Open Makerchip: Branch and Testbench](https://myth.makerchip.com/v244/ide/~0kRf6cnP/p-0rZcwW)

### Original Simulation Evidence

**Block diagram**

![Branch and Testbench – Block diagram](Branch_and_Testbench/Branch_and_Testbench_Diagram.png)

**Waveform**

![Branch and Testbench – Waveform](Branch_and_Testbench/Branch_and_Testbench_Waveform.png)

**CPU visualization**

![Branch and Testbench – CPU visualization](Branch_and_Testbench/Branch_and_Testbench_Visualization.png)

**Supplied simulation log (originally named Simulation Passed)**

![Branch and Testbench – Supplied simulation log (originally named Simulation Passed)](Branch_and_Testbench/Branch_and_Testbench_Simulation_Passed.png)

---

## Repository Notes

The original Day 4 archive contained nested and copied folders. Exactly 60 byte-identical redundant entries were omitted after hashing; every unique payload was retained (the link list was reformatted). The RISC-V Instruction Decoder lab has screenshots and links but no standalone HDL.

- Original HDL entries retained: 8.
- Original screenshot entries retained: 27.
- HDL and screenshot bytes are unchanged. Only names, paths and link descriptions were standardized.
- [Makerchip Links](Makerchip_Links.md) lists all original URLs. Their accessibility has not been verified.
- [File Manifest](File_Manifest.csv) records original and corrected paths, source checksums and duplicate disposition.

## Conclusion

The incremental datapath brings together the PC, fetch/decode, register access, basic arithmetic and branches. The expected sum of 45 provides a functional target before pipelining.
