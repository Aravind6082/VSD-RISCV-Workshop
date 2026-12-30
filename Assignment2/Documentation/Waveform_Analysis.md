# Waveform Analysis

![Actual Makerchip waveform](../screenshots/02_Simulation_Waveform.png)

## Signal legend and observed values

| Signal | Meaning | Observed value |
|---|---|---|
| clk | Clock | Periodic transitions |
| reset / @0$reset | Reset signal | Asserted then deasserted |
| @0$a | First operand | 0x32 = 50 |
| @0$b | Second operand | 0x04 = 4 |
| @0$c | Addend | 0x06 = 6 |
| @0$toggle | Previous-state toggle | Alternates after reset |
| @0$valid_in | Input qualification | Alternates after reset |
| @1$product | Intermediate product | 0xC8 = 200 |
| @1$valid_s1 | Stage-1 validity | Alternate-cycle valid delayed by one stage |
| @2$y | Final arithmetic output | 0xCE = 206 |
| @2$valid_out | Output qualification | Alternate-cycle valid delayed by two stages |

## Theoretical interpretation

When reset is high, toggle and input valid are zero. The toggle updates to the complement of its preceding value after reset is released, so valid_in alternates between 1 and 0. The stage-1 valid follows one cycle later and output valid follows another cycle later. After pipeline startup, a valid transaction has result 206.

The input data are constants in this experiment, so the product and output settle to their arithmetic values even when the corresponding valid signal is low. The design does not use conditional clock enables to stop arithmetic on invalid cycles. Thus the raw bus can remain at CE during a bubble; downstream logic must ignore it.

## Correlation with actual simulation

The screenshot shows the operands 32, 4 and 6 in hexadecimal, the product C8, and the output CE. The valid traces alternate after reset, with the stage-to-stage shifts expected from the architecture. The output is meaningful whenever valid_out is asserted. Startup values before pipeline filling are not part of the valid transaction stream.

The waveform is original user-provided evidence, converted to PNG without changing the captured content. The theoretical timing table is available in [cycle-by-cycle analysis](Cycle_by_Cycle_Analysis.md).
