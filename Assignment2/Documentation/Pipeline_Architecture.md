# Pipeline Architecture

## Data path

```mermaid
flowchart LR
    subgraph I["@0 Input boundary"]
        A["A = 50"]
        B["B = 4"]
        C["C = 6"]
        V["Toggle and valid_in"]
    end
    subgraph P["@1 Multiply"]
        M["Product = 200"]
        CF["Aligned C"]
        V1["valid_s1"]
    end
    subgraph S["@2 Add"]
        ADD["Y = 206"]
        VO["valid_out"]
    end
    A --> M
    B --> M
    C --> CF --> ADD
    M --> ADD
    V --> V1 --> VO
```

![Generated Makerchip architecture](../screenshots/01_Pipeline_Architecture.png)

## Stage responsibilities

- **@0:** Provide fixed operands; reset the toggle to zero. After reset, the toggle inverts its prior-cycle state. Input valid is asserted only when reset is low and toggle is high.
- **@1:** Compute the product and propagate the transaction validity. C is carried through to the following stage by TL-Verilog alignment.
- **@2:** Add C to the product, propagate valid_s1 to valid_out, and check the arithmetic result only for valid outputs.

## Width analysis

| Signal | Bits | Reason |
|---|---:|---|
| a,b,c | 8 each | Selected operands fit unsigned 8-bit inputs |
| product | 16 | Full product of two unsigned 8-bit operands fits: 255 × 255 = 65025 |
| y | 17 | Conservatively accommodates a 16-bit product plus an 8-bit addend; 65025 + 255 = 65280 |
| reset, toggle, valid_in, valid_s1, valid_out | 1 each | Boolean state or control |

## Partition justification

The multiplication and addition are split into separate processing stages, meeting the required depth and avoiding a combined multiply-add combinational path in one stage. The actual critical path and clock rate would require a separate timing analysis; this simulation does not measure them. The stage references cause TL-Verilog to align earlier operands automatically, avoiding hand-written delay registers. Validity follows the same stage progression as data.

A transaction accepted at @0 reaches @2 two cycles later. Because only alternate cycles are accepted, the steady-state valid output rate is one transaction per two cycles, not one per cycle. The datapath may still produce a numerical value in the intervening invalid cycles.
