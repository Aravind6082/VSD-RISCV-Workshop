# Student ID Derivation

## Selection rule

The assignment handout gives formulas for a five-digit ID. A classmate's README reports faculty clarification to remove alphabetical characters and select the last five numerical digits in their original order. Applying that reported clarification to the supplied seven-digit numerical ID gives:

`2550406 → 50406`

The full alphanumeric roll number was not supplied; the numerical ID is used as provided.

| Digit position | d1 | d2 | d3 | d4 | d5 |
|---|---:|---:|---:|---:|---:|
| Digit | 5 | 0 | 4 | 0 | 6 |

## Operand calculations

| Operand | Rule | Calculation | Result |
|---|---|---|---:|
| A | First two digits | 10 × 5 + 0 | 50 |
| B | Middle digit | 4 | 4 |
| C | Last two digits | 10 × 0 + 6 | 6 |
| D | Sum of five digits | 5 + 0 + 4 + 0 + 6 | 15 |

## Assigned design

- Final digit 6 belongs to the 6–7 operation group: Y = (A × B) + C.
- Second-last digit 0 belongs to the 0–2 depth group: two stages.
- First digit 5 belongs to the 3–5 valid-control group: alternate cycles.

D is derived for completeness but is not used by the assigned equation.

## Arithmetic result

50 × 4 = 200; 200 + 6 = **206 (0xCE)**.

The earlier seven-digit interpretation is superseded by the selected five-digit ID. The corrected screenshots are the evidence included in this repository.

Source for the reported clarification: [classmate's Assignment 2 README](https://github.com/Sangathram/RISC_V_WORKSHOP/tree/main/Assignment2). The clarification has not been independently confirmed by faculty.
