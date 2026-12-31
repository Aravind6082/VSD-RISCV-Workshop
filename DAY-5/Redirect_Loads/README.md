# Experiment 7: Redirect Loads

[Back to Day 5](../README.md) · [Makerchip links](../Makerchip_Links.md)

**Tools:** Makerchip, TL-Verilog, SandPiper / Verilator.

## Aim

Handle load latency with invalidation and PC replay.

## Theory and Working

A valid load invalidates younger instructions and redirects the PC to the sequential successor of the load. The saved cumulative source also contains delayed load write-back and memory logic.

**Key signals:** $valid_load, $valid, $pc, $inc_pc, $load_wb

## Verification and Expected Behaviour

Check invalid cycles after LW, resumed execution, and delayed register write-back. The source loads x17 from byte address 16.

## Source Code and Makerchip Links

- [Redirect_Loads.tlv](Redirect_Loads.tlv)
- [Open Makerchip: Redirect Loads](https://myth.makerchip.com/v244/ide/~0QWfEcDN/p-088cYk)

## Simulation Procedure

1. Open the supplied source or linked Makerchip project.
2. Preserve the TL-Verilog version header and macro includes.
3. Compile and simulate.
4. Compare the waveform and log with the verification targets above.

## Original Simulation Evidence

**Block diagram**

![Redirect Loads – Block diagram](Redirect_Loads_Diagram.png)

**Waveform**

![Redirect Loads – Waveform](Redirect_Loads_Waveform.png)

**CPU visualization**

![Redirect Loads – CPU visualization](Redirect_Loads_Visualization.png)

**Simulation log**

![Redirect Loads – Simulation log](Redirect_Loads_Log.png)

## Conclusion

This experiment documents redirect loads in the pipelined RISC-V design. The original simulation evidence is preserved; no new simulation was performed.
