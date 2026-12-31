# D Flip-Flop Verification Plan

## 1. Verification Objective

Verify the functional correctness of the D flip-flop
against the requirements defined in `spec.md`.

## 2. Verification Strategy

- Requirement-based verification
- Directed testing
- Assertion-based checking
- Functional coverage
- Code coverage
- Random testing (optional, due to the simplicity of the design)

## 3. Requirement Traceability and Test Cases

| Test ID | Requirement | Test Scenario | Expected Result |
|---|---|---|---|
| TC-001 | SPEC-004 | Perform initial synchronous reset with d = 0 and d = 1 in separate simulation runs. | q becomes 0 at the first rising edge of clk with reset high, regardless of d. |
| TC-002 | SPEC-001 | Capture data with reset low after initialization. Exercise all four q transitions: 0->0, 0->1, 1->1 and 1->0. | q captures d at each rising edge of clk. |
| TC-003 | SPEC-002 | Establish q = 1 through normal data capture before each reset scenario. Assert reset with d = 0 and d = 1. Hold reset high across consecutive rising edges while varying d. | q becomes 0 at every rising edge of clk with reset high, regardless of d. |
| TC-004 | SPEC-003 | Exercise rising and falling transitions of d between rising edges of clk, with q = 0 and q = 1. | q remains unchanged between rising edges of clk. |
| TC-005 | SPEC-003 | Assert and deassert reset entirely between two rising edges of clk. Repeat with q = 0 and q = 1. | q remains unchanged throughout the reset pulse. |
| TC-006 | SPEC-001, SPEC-002 | Assert reset again during normal operation when q = 1. Deassert reset and resume data capture with d = 1 followed by d = 0. | q becomes 0 at the rising edge of clk with reset high. Normal data capture resumes at subsequent rising edges with reset low. |

## 4. Functional Coverage

| Coverage ID | Requirement | Coverage Item | Sampling Condition | Expected Bins |
|---|---|---|---|---|
| FC-001 | SPEC-001 | Data input during normal capture | Rising edge of clk after initialization, with reset low | d = 0, d = 1 |
| FC-002 | SPEC-001, SPEC-002 | Reset state | Rising edge of clk after initialization | reset = 0, reset = 1 |
| FC-003 | SPEC-001, SPEC-002 | Cross coverage: reset x d | Rising edge of clk after initialization | (0,0), (0,1), (1,0), (1,1) |
| FC-004 | SPEC-001 | Output transitions during normal data capture | Sample previous and updated q at each rising edge of clk with reset low, after initialization | 0->0, 0->1, 1->0, 1->1 |
| FC-005 | SPEC-003 | Cross coverage: input transitions x held q value | On input transitions between rising edges of clk, after initialization | d rising, d falling, reset rising, reset falling, each with q = 0 and q = 1 (8 bins) |
| FC-006 | SPEC-004 | Initialization | First rising edge of clk with reset high in each simulation run | init_d0: d = 0, init_d1: d = 1 |

### Coverage Considerations

- FC-001 and FC-002 are retained for individual
  coverage reporting, although their scenarios
  are also covered by FC-003.
- FC-004 shall exclude reset-induced output transitions.
- FC-004 shall sample the value of q before and after
  the DUT update at the same rising edge of clk.
- FC-005 shall use event-based sampling and record
  the value of q immediately before the input transition.
- FC-006 requires two independent initialization scenarios.
- Coverage results shall be accumulated across all test runs.
- Functional coverage measures scenario execution.
  Functional correctness shall be verified by assertions
  and checkers.

## 5. Assertion Plan

| Assertion ID | Requirement | Check | Trigger / Condition | Expected Behavior | Checking Method |
|---|---|---|---|---|---|
| A-001 | SPEC-001 | Correct data capture during normal operation | Rising edge of clk with reset low, after initialization | q captures the value of d sampled at the rising edge of clk. | Clock-based SVA |
| A-002 | SPEC-002 | Synchronous reset and reset priority | Rising edge of clk with reset high | q becomes 0, regardless of d. | Clock-based SVA |
| A-003 | SPEC-003 | Output stability between rising edges | Any change in q after initialization | Changes in q are permitted only during the DUT update associated with a rising edge of clk. | Event-based checker |
| A-004 | SPEC-004 | Correct initialization | First rising edge of clk with reset high | q becomes 0. | Clock-based SVA |

### Assertion Considerations

- Assertion sampling shall account for nonblocking
  assignments and SystemVerilog simulation scheduling.
- A-003 shall monitor all changes in q after
  initialization to detect unintended asynchronous
  behavior and output glitches between rising edges.
- A-004 is a special case of A-002 and is retained
  for explicit requirement traceability.
- All clock-based assertion antecedents shall be
  exercised at least once.
- The event-based checker shall be enabled and
  exercised during hold scenarios.
- All pending assertion checks shall be completed
  before simulation termination.

## 6. Design Assumption

Normal operation begins only after at least one rising
edge of clk with reset high.

No specific q value shall be expected before initialization.

## 7. Requirement Traceability Summary

| Requirement | Test Cases | Functional Coverage | Assertions |
|---|---|---|---|
| SPEC-001 | TC-002, TC-006 | FC-001, FC-002, FC-003, FC-004 | A-001 |
| SPEC-002 | TC-003, TC-006 | FC-002, FC-003 | A-002 |
| SPEC-003 | TC-004, TC-005 | FC-005 | A-003 |
| SPEC-004 | TC-001 | FC-006 | A-004 |

## 8. Verification Completion Criteria

- 100% specification requirement traceability.
- All planned directed test cases executed and passed.
- All planned assertion antecedents exercised.
- All planned checkers enabled and exercised.
- No pending assertion checks at simulation termination.
- No assertion or checker failures.
- 100% of planned functional coverage bins achieved.
- Code coverage reviewed and any exclusions justified.
- No unresolved functional defects.# D Flip-Flop Verification Plan
