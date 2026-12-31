# Experiment 3: Register File Bypass

[Back to Day 5](../README.md) · [Makerchip links](../Makerchip_Links.md)

**Tools:** Makerchip, TL-Verilog, SandPiper / Verilator.

## Aim

Resolve read-after-write dependencies by forwarding results.

## Theory and Working

If an older writing instruction has a destination matching a younger source operand, bypass logic selects that write-back value instead of stale register-file data.

**Key signals:** Source indices, older write enable/index/data, operand values

## Verification and Expected Behaviour

Observe a dependent instruction receiving the forwarded value and ensure x0 remains zero.

> **Source note:** No standalone source was included for this lab. The original Makerchip link and subsequent cumulative HDL are available.

## Source Code and Makerchip Links

- No standalone HDL supplied for this experiment.
- [Open Makerchip: Register File Bypass](https://myth.makerchip.com/v244/ide/~0VOfLcvm/p-0kQcq8)

## Simulation Procedure

1. Open the supplied source or linked Makerchip project.
2. Preserve the TL-Verilog version header and macro includes.
3. Compile and simulate.
4. Compare the waveform and log with the verification targets above.

## Original Simulation Evidence

**Block diagram**

![Register File Bypass – Block diagram](Register_File_Bypass_Diagram.png)

**Waveform**

![Register File Bypass – Waveform](Register_File_Bypass_Waveform.png)

**CPU visualization**

![Register File Bypass – CPU visualization](Register_File_Bypass_Visualization.png)

**Supplied simulation log (originally named Simulation Passed)**

![Register File Bypass – Supplied simulation log (originally named Simulation Passed)](Register_File_Bypass_Simulation_Passed.png)

## Conclusion

This experiment documents register file bypass in the pipelined RISC-V design. The original simulation evidence is preserved; no new simulation was performed.
