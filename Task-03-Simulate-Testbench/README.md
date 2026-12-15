# SWYNEX Technologies – VLSI Design Internship

## Task 03: Testbench Simulation and Validation

### 1. Project Overview
The objective of this task is to simulate a Verilog testbench and verify the output of a digital controller using the supplied practice data.

The testbench applies input combinations to the DUT (Design Under Test), compares the observed output with the expected output, and reports PASS or FAIL.

### 2. Tools Used
- **HDL:** Verilog
- **Simulator:** ModelSim
- **Code Editor:** GVim

### 3. Project Files
- `digital_controller.v` – RTL design of the digital controller.
- `tb.v` – Verilog testbench used for simulation.
- `practice-data.csv` – Supplied input combinations and expected outputs.
- `data-dictionary.csv` – Description of the input data fields.
- `validation-template.csv` – Validation results for the test scenarios.
- `simulation-output.png` – ModelSim simulation transcript screenshot.

### 4. Design Description
The digital controller uses four inputs:

- `reset`
- `enable`
- `input_a`
- `input_b`

The output is:

`Y = (~reset) & enable & input_a & input_b`

The reset is treated as active-HIGH based on the supplied practice data.

### 5. Testbench Methodology

The testbench performs three validation scenarios.

**T01 – Normal Input Test**
- Applies all 16 possible binary input combinations.
- Compares the observed DUT output against the expected values from the practice data.
- Checks the output using case equality (`===`).

**T02 – Unknown Input Test**
- Applies an unknown (`X`) value to `input_b`.
- Checks whether the unknown value propagates to the output.

**T03 – Constraint Violation Test**
- Assigns the value `2` to a separate integer variable.
- Checks whether the value falls outside the permitted range of 0 to 1.

### 6. Simulation Results

| Test Case | Expected | Observed | Result |
|---|---|---|---|
| T01 – Normal Input | 16 expected values | 16 matching values | PASS |
| T02 – Unknown Input | X | X | PASS |
| T03 – Constraint Violation | INVALID | INVALID | PASS |

**Overall Result:**
- Normal input combinations: 16/16 PASS
- Unknown input test: PASS
- Constraint violation range check: PASS

### 7. Simulation Procedure

The following commands were used in ModelSim:

```tcl
vlib work
vlog digital_controller.v
vlog tb.v
vsim tb
run -all
```

### 8. Assumptions
- The expected output values were taken from the supplied practice data.
- Reset is interpreted as active-HIGH.
- The unknown input test uses Verilog `X` to represent an unknown input.
- The constraint violation test uses a separate integer variable to check the permitted input range.

### 9. Limitations
- The testbench does not directly read or parse the CSV file; expected values are represented using a 16-bit vector.
- The unknown input test checks X propagation and does not implement actual missing CSV field detection.
- The constraint violation test checks a separate integer variable and does not send the invalid value into the DUT's 1-bit input.
- Only simulation-based verification was performed; no hardware testing or synthesis results are claimed.

### 10. Conclusion
The Verilog testbench was successfully simulated using ModelSim. All 16 normal input combinations matched their expected outputs. The unknown input and constraint violation checks also produced the expected results.

This task provided practical experience in testbench simulation, output comparison, and validation reporting.
