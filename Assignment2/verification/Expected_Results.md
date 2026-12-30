# Expected Results

## Arithmetic golden model

```text
selected_id = 50406
A = 50
B = 4
C = 6
D = 15
product = A * B = 200
Y = product + C = 206
```

| Signal | Width | Expected decimal | Expected hex |
|---|---:|---:|---|
| a | 8 | 50 | 0x32 |
| b | 8 | 4 | 0x04 |
| c | 8 | 6 | 0x06 |
| product | 16 | 200 | 0x00C8 |
| y | 17 | 206 | 0x000CE |

## Verification criteria

- Two arithmetic stages: multiply then add.
- Valid input alternates after reset.
- Valid_s1 and valid_out follow the matching transaction one and two stages later.
- A valid Y always equals 206.
- No valid arithmetic mismatch is permitted.
- The run completes and the simulator reports a pass.

A valid result is checked with `*failed = $valid_out && ($y != 17'd206);`. This checks arithmetic for valid transactions but does not by itself test whether all expected valid pulses occur. The waveform supplies additional evidence of validity propagation.
