# Automotive Battery Management System (BMS)

Educational automotive embedded control project — MATLAB / Simulink.

## Scope

A newly implemented supervisory controller for a simplified 50 Ah battery, with state-of-charge estimation by coulomb counting, voltage/temperature/current monitoring, fault encoding and independent charge/discharge permissions. The controller is intended for simulation and learning, not deployment to a real battery pack.

## Architecture

```mermaid
flowchart TD
 A[Current measurement] --> B[SOC estimator]
 C[Min/max cell voltage] --> D[Fault detection]
 E[Temperature] --> D
 A --> D
 B --> F[Charge/discharge permissions]
 D --> F
 B --> G[SOC output]
 D --> H[Fault code]
```

### SOC estimation

SOC(k+1) = clamp(SOC(k) - 100 × I × Δt / (3600 × Q), 0, 100)

Positive current denotes discharge. Q = 50 Ah and Δt = 1 s are demonstration assumptions.

### Fault code

| Bit | Condition |
|---|---|
| 0 | Minimum cell voltage ≤ 2.8 V |
| 1 | Maximum cell voltage ≥ 4.2 V |
| 2 | Temperature outside 0–50 °C (inclusive limits) |
| 3 | Absolute current > 100 A |
| 4 | Invalid sensor data or SOC |

The limits are illustrative, not manufacturer specifications. Permissions are logical signals only; physical contactors, sensing circuits, hysteresis, balancing, thermal dynamics and production-grade safety mechanisms are outside this scope.

## Repository structure

| File | Purpose |
|---|---|
| matlab/bms_step.m | Discrete supervisory controller |
| matlab/test_bms.m | 12 assertion-based unit scenarios |
| matlab/run_demo.m | Synthetic input traces and plots |
| matlab/build_bms_model.m | Generates a Simulink model (.slx) |
| docs/test-plan.md | Requirement-to-test mapping |

## Getting started

From the repository root in MATLAB:

```matlab
addpath('matlab');
test_bms
run_demo
build_bms_model
sim('automotive_bms_demo')
```

The generator requires Simulink and MATLAB Function block support. It creates a local model with a one-second discrete SOC feedback loop, constant sensor inputs and logged outputs. The MATLAB demo uses synthetic input traces, not real vehicle data.

## Validation status

- Controller and 12 expected unit-test scenarios implemented.
- MATLAB demonstration and Simulink model-generation scripts provided.
- Execution in MATLAB/Simulink is pending. No measured results or physical validation are claimed.

## Background

The public [BMS reference project](https://github.com/sourikchoudhury/Battery-Management-System-Simulink) was consulted for context. This repository contains newly written educational scripts, not a redistribution of its model or results.

## Next steps

Execute the tests, capture actual MATLAB/Simulink results, extend the battery model, introduce fault injection and document validation limitations.
