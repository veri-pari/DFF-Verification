# D Flip-Flop Specification

Table of Signals

| Signal | Direction | Width(bits) | Description |
|--------|-----------|--------------|------------|
| clk    | Input     | 1            | Rising-edge clock |
| reset  | Input     | 1            | Active-high synchronous reset |
| d      | Input     | 1            | Data input |
| q      | Output    | 1            | Registered data output |

No bidirectional signals are present.

**SPEC-001: Data Capture**

During normal operation, when reset is low, Q shall capture D on every rising clock edge.

**SPEC-002: Reset Behavior**

On every rising clock edge, if reset is high, Q shall become zero, regardless of D.

**SPEC-003: Hold Behavior**

Between rising clock edges, Q shall hold its value, regardless of changes on D or reset.

**SPEC-004: Initialization**

Before the first rising clock edge with reset high, Q is unspecified. On that edge, Q shall become zero, and normal operation begins thereafter.

Design assumption: Normal operation shall begin only after at least one rising clock edge with reset high.
