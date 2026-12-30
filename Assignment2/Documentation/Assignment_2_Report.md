# Assignment 2: Student-ID-Based Pipelined Arithmetic Using TL-Verilog

**Numerical ID:** 2550406  
**Selected ID:** 50406  
**Department:** ECE | **Institution:** Anurag University  
**Platform:** Makerchip

## 1. Objective

Design and simulate a personalized arithmetic pipeline in TL-Verilog, derive its numerical parameters from the student ID, and validate arithmetic correctness and transaction-valid alignment.

## 2. Student ID and operand derivation

The assignment uses a five-digit ID. Following the faculty clarification reported in the classmate's README (not independently confirmed), the last five digits of 2550406 are selected: 50406.

A = 10 × 5 + 0 = 50; B = 4; C = 10 × 0 + 6 = 6; D = 5 + 0 + 4 + 0 + 6 = 15.

## 3. Assigned operation, depth and valid control

The final digit (6) selects Y = (A × B) + C. The second-last digit (0) requires two stages. The first digit (5) requires acceptance on alternate cycles.

## 4. Manual arithmetic

Y = (50 × 4) + 6 = 200 + 6 = **206 (0xCE)**. The intermediate product is 200 (0xC8).

## 5. Implementation

Open the [complete TL-Verilog source](../source/pipelined_arithmetic.tlv). At @0, input operands are assigned and a one-bit toggle inverts its previous state after reset. valid_in is gated by reset. At @1, multiplication produces a 16-bit result while validity is carried forward. At @2, aligned C is added to the product in a 17-bit output, and valid_out is produced from valid_s1.

Key design body:

```verilog
|arithmetic
   @0
      $reset = *reset;
      $a[7:0] = 8'd50;
      $b[7:0] = 8'd4;
      $c[7:0] = 8'd6;
      $toggle = $reset ? 1'b0 : !>>1$toggle;
      $valid_in = !$reset && $toggle;
   @1
      $product[15:0] = $a * $b;
      $valid_s1 = $valid_in;
   @2
      $y[16:0] = $product + $c;
      $valid_out = $valid_s1;
      *failed = $valid_out && ($y != 17'd206);
```

The full source preserves the observed m5 module macro but its unseen outer header/footer are reconstructed; see the reproduction note in the verification report.

## 6. Pipeline diagram and justification

![Actual architecture](../screenshots/01_Pipeline_Architecture.png)

The input boundary is @0 and the two arithmetic processing stages are @1 and @2. Partitioning multiplication and addition provides separate combinational arithmetic stages and the specified two-cycle pipeline latency. TL-Verilog aligns C and the transaction valid signal to the stage where each is consumed. The 16-bit product and 17-bit sum provide sufficient width.

## 7. Waveform and theoretical correlation

![Actual waveform](../screenshots/02_Simulation_Waveform.png)

The actual waveform shows the operands 0x32, 0x04, 0x06, product 0xC8 and Y 0xCE. Input validity alternates after reset, and the stage valid signals are delayed in sequence. Because the operands are constant, the numeric output may appear even during invalid cycles; it is only meaningful when valid_out is 1.

## 8. Cycle-by-cycle propagation

| Cycle relative to final reset | Valid in | Valid s1 | Valid out | Qualified result |
|---:|---:|---:|---:|---|
| 0 | 0 | 0 | 0 | — |
| 1 | 1 | 0 | 0 | — |
| 2 | 0 | 1 | 0 | — |
| 3 | 1 | 0 | 1 | 206 |
| 4 | 0 | 1 | 0 | — |
| 5 | 1 | 0 | 1 | 206 |
| 6 | 0 | 1 | 0 | — |
| 7 | 1 | 0 | 1 | 206 |

This is theoretical relative timing rather than an exported waveform trace. See [extended timing analysis](Cycle_by_Cycle_Analysis.md).

## 9. Simulation results

![Passing simulation log](../screenshots/03_Simulation_Log.png)

The observed result 206 matches the manual calculation. The actual corrected Makerchip log reports **Simulation PASSED!!!** and **TLV Exit Code: 0**. The evidence does not establish physical timing closure or independent testing of the reconstructed package wrapper.

## 10. Submission requirement mapping

| Handout requirement | Repository evidence |
|---|---|
| 1. ID and operands | Section 2 / [ID derivation](Student_ID_Derivation.md) |
| 2. Operation | Section 3 |
| 3. Depth | Sections 3 and 6 |
| 4. Valid control | Sections 3 and 5 |
| 5. Makerchip simulation | Sections 7 and 9 |
| 6. Manual result | Section 4 |
| 7. Source and waveform | Section 5 / Section 7 |
| 8. Theory versus actual waveform | Section 7 / [analysis](Waveform_Analysis.md) |
| 9. Cycle propagation | Section 8 |
| 10. Partition justification | Section 6 / [architecture](Pipeline_Architecture.md) |

## Conclusion

The corrected two-stage design implements the assigned multiply-add operation and generates valid outputs on alternate cycles. The observed 206 (0xCE) matches the calculated result. The full five-digit derivation, implementation, simulation evidence, timing explanation and verification are included in this repository.
