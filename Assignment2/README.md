# Assignment 2 | TL-Verilog Pipelined Arithmetic

![Language: TL-Verilog](https://img.shields.io/badge/Language-TL--Verilog-blue)
![Platform: Makerchip](https://img.shields.io/badge/Platform-Makerchip-orange)
![Pipeline: 2 stages](https://img.shields.io/badge/Pipeline-2%20Stages-purple)
![Observed result: 206](https://img.shields.io/badge/Observed%20Result-206-green)

## Student Information

| Parameter | Details |
|---|---|
| Name | Ch.Aravind Reddy |
| Student ID | 25EG504E06 |
| Numerical Student ID | 2550406 |
| Selected five-digit ID | 50406 |
| Institution | Anurag University |
| Department | Electronics and Communication Engineering (ECE) |
| Assignment | 2 |
| Design language | TL-Verilog |
| Simulation environment | Makerchip |

## Project Overview

A two-stage pipelined multiply-add circuit computes **Y = (A × B) + C**. A reset-initialized toggle accepts a new valid transaction on alternate clock cycles. TL-Verilog stage alignment carries operands and valid signals to the corresponding arithmetic stage.

## Student ID Selection

`2550406 → 50406`

The last five numerical digits are selected, following the faculty clarification reported in a classmate's [Assignment 2 README](https://github.com/Sangathram/RISC_V_WORKSHOP/tree/main/Assignment2). This clarification is reported by the classmate, not independently authenticated here. The assignment PDF specifies a five-digit ID.

## Design Specifications

| Parameter | Value |
|---|---|
| A | 50 |
| B | 4 |
| C | 6 |
| D | 15 (derived but unused) |
| Operation | Y = (A × B) + C |
| Processing stages | 2 |
| Valid control | Alternate cycles |
| Intermediate product | 200 (0xC8) |
| Expected output | 206 |
| Observed output | 206 (0xCE) |
| Simulation | PASSED |
| TLV exit code | 0 |

## Manual Calculation

`Y = (50 × 4) + 6 = 200 + 6 = 206 = 0xCE`

## Pipeline Architecture

![Actual Makerchip pipeline architecture](screenshots/01_Pipeline_Architecture.png)

| Stage | Function |
|---|---|
| @0 | Initialize operands; reset and generate alternate-cycle input valid |
| @1 | Multiply A and B; forward C and valid indication |
| @2 | Add aligned C to product; generate output and valid indication |

The input boundary @0 is not a third arithmetic stage. The two processing stages are @1 and @2.

## Actual Simulation Waveform

![Actual simulation waveform](screenshots/02_Simulation_Waveform.png)

The waveform shows A = 0x32, B = 0x04, C = 0x06, product = 0xC8 and Y = 0xCE. After reset, valid_in, valid_s1 and valid_out alternate with the appropriate stage delays. A stable numerical output during an invalid cycle is not a valid transaction.

## Simulation Results

| Signal | Expected | Observed | Status |
|---|---|---|---|
| Product | 200 | 0xC8 | Match |
| Output Y | 206 | 0xCE | Match |
| Valid control | Alternate cycles | Alternating waveform | Match |
| Simulation completion | Pass | Simulation PASSED!!! | Pass |
| TLV exit code | 0 | 0 | Match |

## Simulation Log

![Actual simulation log](screenshots/03_Simulation_Log.png)

The captured log is from the corrected Makerchip run, dated 30 December 2026. It shows Verilator 5.054, Simulation PASSED!!! and TLV Exit Code: 0.

## Repository Structure

```text
Assignment2/
├── README.md
├── source/
│   └── pipelined_arithmetic.tlv
├── screenshots/
│   ├── 01_Pipeline_Architecture.png
│   ├── 02_Simulation_Waveform.png
│   └── 03_Simulation_Log.png
├── Documentation/
│   ├── Assignment_2_Report.md
│   ├── Student_ID_Derivation.md
│   ├── Pipeline_Architecture.md
│   ├── Waveform_Analysis.md
│   ├── Cycle_by_Cycle_Analysis.md
│   └── Questions_and_Answers.md
└── verification/
    ├── Expected_Results.md
    └── Simulation_Results.md
```

## Documentation and Source

| Document | Link |
|---|---|
| Complete report | [Assignment report](Documentation/Assignment_2_Report.md) |
| ID derivation | [Student ID derivation](Documentation/Student_ID_Derivation.md) |
| Pipeline architecture | [Architecture](Documentation/Pipeline_Architecture.md) |
| Waveform analysis | [Waveform analysis](Documentation/Waveform_Analysis.md) |
| Cycle-by-cycle analysis | [Timing table](Documentation/Cycle_by_Cycle_Analysis.md) |
| Viva preparation | [Questions and answers](Documentation/Questions_and_Answers.md) |
| Expected results | [Expected](verification/Expected_Results.md) |
| Actual results | [Observed](verification/Simulation_Results.md) |
| TL-Verilog source | [Source](source/pipelined_arithmetic.tlv) |

## How to Run

1. Open [Makerchip](https://makerchip.com/ide/) and load a working TL-Verilog project or template.
2. Open the included source. The screenshot verifies the macro `m5_makerchip_module` and arithmetic body; the unseen version declaration, wrapper and completion/footer are reconstructed.
3. If opening the full file fails to preprocess, keep the working template's version declaration, macro/include configuration and footer unchanged. Copy only the `|arithmetic` body between the template's TLV and SV sections. Ensure no duplicate testbench pass/fail assignments remain.
4. Compile and simulate. Confirm the DIAGRAM, WAVEFORM and LOG views.
5. Check the expected product (`C8`), final output (`CE`), alternating valid signals, and a passing log.
6. Save the complete successful editor source locally (the evidence shows a Makerchip online saving error).

The source in this repository has not independently been recompiled after reconstruction. The actual successful run is documented by the screenshots; it is not a claim of fresh testing of the packaged wrapper.

## Conclusion

The actual simulation demonstrates the expected multiply-add result of 206 with two arithmetic stages and alternate-cycle valid control. The design preserves data/valid alignment and uses sufficient arithmetic widths.

---

**Student ID 2550406 | ECE | Anurag University**
