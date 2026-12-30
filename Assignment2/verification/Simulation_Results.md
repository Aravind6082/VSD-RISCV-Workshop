# Actual Simulation Results

## Captured Makerchip run

| Check | Expected | Evidence | Assessment |
|---|---|---|---|
| A | 50 | Waveform 32 hex | Match |
| B | 4 | Waveform 4 hex | Match |
| C | 6 | Waveform 6 hex | Match |
| Product | 200 | Waveform C8 hex | Match |
| Y | 206 | Waveform CE hex | Match |
| Stage partition | @1 multiply, @2 add | Architecture diagram | Match |
| Input valid | Alternate cycles | Waveform alternating | Match |
| Valid pipeline | Stage delays | Waveform stage signals | Match |
| Simulation completion | Pass | Simulation PASSED!!! | Pass |
| TLV exit code | 0 | LOG footer: 0 | Match |

## Original evidence

- [Pipeline architecture](../screenshots/01_Pipeline_Architecture.png) — source and generated architecture.
- [Simulation waveform](../screenshots/02_Simulation_Waveform.png) — source and signal traces.
- [Simulation log](../screenshots/03_Simulation_Log.png) — successful SandPiper/Verilator run.

![Passing simulation log](../screenshots/03_Simulation_Log.png)

The log identifies Verilator 5.054 and reports successful simulation. It also reports SandPiper-generated signal declarations and flops/latches; those statistics are not timing or physical verification metrics.

## Source reproducibility

The successful editor screenshot visibly contains `m5_makerchip_module`, the fixed operands, toggle logic, both arithmetic stages, and the valid-qualified mismatch check. Lines above the macro and below the visible check are not captured. The packaged version declaration, wrapper, completion check and closing lines are reconstructed from the conversation and conventional Makerchip structure; the full file has not been independently recompiled. Preserve the successful template's macro configuration if preprocessing fails.

A red online saving error is visible in the captured interface; successful simulation does not imply successful cloud saving. Retain a local copy of the full original editor code. No old Y = 6 screenshot is included.
