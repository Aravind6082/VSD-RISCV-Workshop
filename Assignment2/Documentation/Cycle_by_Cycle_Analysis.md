# Cycle-by-Cycle Analysis

## Timing convention

The following theoretical table uses relative cycles, where cycle 0 is the final reset cycle after the pipeline has had time to clear its validity state. The first cycle following reset release is cycle 1. These relative labels need not match the Makerchip waveform's displayed cycle counter.

A valid transaction accepted at @0 in cycle n appears at @1 in cycle n+1 and @2 in cycle n+2. Bubbles are nonvalid transaction slots.

| Relative cycle | Reset | Toggle | Valid in | Valid s1 | Valid out | Accepted transaction | Valid product | Valid result |
|---:|---:|---:|---:|---:|---:|---|---|---|
| 0 | 1 | 0 | 0 | 0 | 0 | — | — | — |
| 1 | 0 | 1 | 1 | 0 | 0 | T1 | — | — |
| 2 | 0 | 0 | 0 | 1 | 0 | — | T1: 200 | — |
| 3 | 0 | 1 | 1 | 0 | 1 | T2 | — | T1: 206 |
| 4 | 0 | 0 | 0 | 1 | 0 | — | T2: 200 | — |
| 5 | 0 | 1 | 1 | 0 | 1 | T3 | — | T2: 206 |
| 6 | 0 | 0 | 0 | 1 | 0 | — | T3: 200 | — |
| 7 | 0 | 1 | 1 | 0 | 1 | T4 | — | T3: 206 |
| 8 | 0 | 0 | 0 | 1 | 0 | — | T4: 200 | — |
| 9 | 0 | 1 | 1 | 0 | 1 | T5 | — | T4: 206 |

A dash denotes no valid transaction, not necessarily a zero or unknown data bus. The raw product and Y may remain C8 and CE, respectively.

## Transaction walkthrough

1. T1 is accepted with A = 50, B = 4 and C = 6 in relative cycle 1.
2. Cycle 2 generates the aligned product 200 in @1 while input valid is low.
3. Cycle 3 adds the corresponding C to produce 206 and asserts output valid. T2 can be accepted concurrently.
4. Subsequent accepted transactions behave identically, with output bubbles separating them.

## Reset and verification limitations

valid_s1 and valid_out follow delayed valid_in, so validity clears through the stages rather than necessarily clearing immediately when reset asserts. The table assumes sufficient reset cycles. The output checker qualifies comparison by valid_out. The provided design tests constant operands, not arbitrary varying inputs or reset interrupts.

![Actual waveform](../screenshots/02_Simulation_Waveform.png)
