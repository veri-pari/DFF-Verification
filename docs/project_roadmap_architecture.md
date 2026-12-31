# Project roadmap
1. Specification — spec.md
2. Verification plan — vplan.md
3. RTL implementation — dff.sv
4. Testbench architecture  — dff_tb.sv 
5. Directed test implementation
6. Assertions and checkers
7. Functional coverage implementation
8. Simulation and debugging
9. Coverage closure and verification report

# D Flip-Flop Testbench Architecture

## 1. Overview

A self-checking SystemVerilog testbench without UVM
shall be used to verify the D flip-flop.

## 2. Architecture Diagram

```text
+----------------------------------------+
|          SystemVerilog Testbench       |
|                                        |
|   Clock Generator    Stimulus Generator|
|          |                   |         |
|         clk               d, reset     |
|          |                   |         |
|          v                   v         |
|        +-----------------------+       |
|        |     D Flip-Flop DUT   |       |
|        +-----------------------+       |
|                    |                   |
|                    q                   |
|                    |                   |
|          +---------+---------+         |
|          |                   |         |
|          v                   v         |
|      Assertions          Functional    |
|      and Checkers         Coverage     |
|                                        |
+----------------------------------------+
```

Assertions, checkers and functional coverage
also monitor clk, d and reset.

## 3. Testbench Components

| Component | Responsibility |
|---|---|
| Clock Generator | Generate a periodic clock. |
| Stimulus Generator | Drive d and reset. |
| DUT | Instantiate the D flip-flop. |
| Test Cases | Implement TC-001 through TC-006. |
| Assertions and Checkers | Implement A-001 through A-004. |
| Functional Coverage | Implement FC-001 through FC-006. |
| Test Control | Execute tests and report pass/fail results. |

## 4. Simulation Configuration

- Language: SystemVerilog
- Methodology: Self-checking testbench without UVM
- Clock period: 10 ns
- Clock frequency: 100 MHz
- Time unit: 1 ns
- Time precision: 1 ps
- Simulation platform: EDA Playground
