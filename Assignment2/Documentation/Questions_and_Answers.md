# Viva Questions and Answers

1. **What is TL-Verilog?** A transaction-level hardware description approach that represents pipeline stages and signal alignment explicitly.
2. **Which platform is used?** Makerchip, using SandPiper translation and Verilator simulation.
3. **How was the five-digit ID selected?** The last five numerical digits of 2550406 are 50406, following reported faculty clarification.
4. **What are A, B, C and D?** 50, 4, 6 and 15, respectively.
5. **How does the final digit determine the operation?** Digit 6 selects Y = (A × B) + C.
6. **Why are there two processing stages?** The second-last digit 0 selects the two-stage group.
7. **Why alternate-cycle control?** The first digit of 50406 is 5, selecting alternate-cycle input validity.
8. **What happens in stage @0?** Operands are initialized, the reset is sampled and input validity is generated.
9. **What happens in @1 and @2?** Multiplication is performed in @1, followed by addition in @2.
10. **Why is @0 not a third processing stage?** It is the input preparation boundary; the two arithmetic operations are in @1 and @2.
11. **What does `>>1$toggle` represent?** The prior transaction position, one cycle earlier for this same-stage feedback expression.
12. **What is the product?** 200 decimal, or C8 hexadecimal.
13. **What is the final result?** 206 decimal, or CE hexadecimal.
14. **Why is D unused?** The assigned multiply-add equation contains only A, B and C.
15. **What is the purpose of valid_out?** It indicates whether Y represents an accepted transaction.
16. **What is pipeline latency?** Two cycles from input acceptance at @0 to valid output at @2.
17. **What is the steady-state valid throughput?** One valid result every two cycles, because of the alternate-cycle input rule.
18. **Why use a 16-bit product?** It can hold the full multiplication of two unsigned 8-bit operands.
19. **Why use a 17-bit output?** It conservatively accommodates addition of a 16-bit product and 8-bit C.
20. **Why can Y equal CE when valid_out is low?** The operands are constant and the datapath is not gated by valid; only valid_out qualifies the transaction.
21. **What does the failure condition do?** It flags a mismatch if a valid result differs from 206.
22. **How is the simulation result verified?** The waveform displays C8 and CE, and the log reports Simulation PASSED!!! with TLV Exit Code: 0.
23. **Does the screenshot show physical timing closure?** No. This is functional simulation, not synthesis or static timing analysis.
24. **Is the bundled source identical to the entire original editor?** The visible arithmetic body and module macro were transcribed from evidence, but unseen header/footer lines were reconstructed. Use the original working template configuration if needed.
