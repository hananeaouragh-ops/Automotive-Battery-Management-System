# Functional test plan

Educational simulation only. Thresholds are configurable design assumptions, not battery-cell manufacturer specifications.

| ID | Requirement | Input / scenario | Expected result |
|---|---|---|---|
| T01 | Normal operation | SOC 50%, 0 A, 3.5–3.8 V, 25 °C | Both permissions enabled |
| T02 | SOC estimation | +50 A for 1 s | SOC decreases by 0.02778 percentage points |
| T03 | SOC estimation | -50 A for 1 s | SOC increases by 0.02778 percentage points |
| T04 | Undervoltage | Vmin = 2.8 V | Discharge disabled; bit 0 |
| T05 | Overvoltage | Vmax = 4.2 V | Charge disabled; bit 1 |
| T06 | Thermal limit | T = 50 °C | Both disabled; bit 2 |
| T07 | Current limit | I = 101 A | Both disabled; bit 3 |
| T08 | Invalid sensor | NaN voltage | Both disabled; bit 4 |
| T09 | Multiple faults | UV + OV + high T | Both disabled; code 7 |
| T10 | SOC saturation | SOC near 0, discharge | SOC = 0; discharge disabled |
| T11 | SOC saturation | SOC near 100, charge | SOC = 100; charge disabled |
| T12 | Voltage consistency | Vmin > Vmax | Both disabled; bit 4 |

## Execution report — 2026-12-07

Environment: MATLAB Online. The reported test runner output was:

```text
PASS: 12 BMS unit scenarios.
```

All T01–T12 assertions passed (12/12). This is a unit-test result for the MATLAB controller, not a claim that all fault cases were executed in Simulink.

### Simulink nominal integration test

| Signal | Expected | Observed | Result |
|---|---:|---:|---|
| SOC (%) | 78.6556 (rounded) | 78.6556 | PASS |
| Charge enable | 1 | 1 | PASS |
| Discharge enable | 1 | 1 | PASS |
| Fault code | 0 | 0 | PASS |

Initial SOC: 80%; current: 20 A; min/max cell voltage: 3.5/3.8 V; temperature: 25 °C; stop time: 120 s; sample time: 1 s. The generator produced `automotive_bms_demo.slx`.

A Raspberry Pi toolchain registration warning was reported during model execution; outputs were returned successfully. No physical battery, hardware-in-the-loop, or production safety validation was performed.
