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

Execution status: **not yet run in MATLAB/Simulink**. Expected values are not recorded test results.
