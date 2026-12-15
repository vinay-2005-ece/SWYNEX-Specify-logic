# SWYNEX Technologies – VLSI Design Internship

## Task 02: Write Verilog – Digital Controller

### 1. Project Overview
This project implements a simple digital controller using Verilog HDL as part of the SWYNEX Technologies VLSI Design Internship.

The objective is to understand the supplied practice data, identify the required Boolean logic, implement the logic using Verilog, and verify its behaviour through simulation.

# 2. Tools Used
- HDL: Verilog
- Simulation Tool : Model Sim
- Code Editor:GVim

# 3. Input Details
The project uses the following inputs:

| Signal | Description |
| reset | Reset input |
| enable | Enable control |
| input_a | Data input A |
| input_b | Data input B |

**Output:**
- `y` – Controller output

The `case_id` field identifies each test case, and `expected_output` is the reference result in the supplied practice data. Neither is a hardware input to the Verilog module.

### 4. Logic Specification
By analysing the supplied practice data, the following Boolean expression was inferred:

**Y = (~reset) & enable & input_a & input_b**

The output becomes HIGH only when:
- reset = 0
- enable = 1
- input_a = 1
- input_b = 1

For all other binary input combinations, the output is LOW.

### 5. Verilog Implementation
The design is implemented as a combinational logic circuit using a continuous assignment statement.

The module accepts four 1-bit inputs and generates one 1-bit output.

### 6. Simulation and Verification
A Verilog testbench was developed to verify the design.

The testbench applied all 16 possible combinations of the four binary inputs and compared the observed output with the expected result.

**Simulation result:**
- Total binary combinations tested: 16
- Passed: 16
- Failed: 0
- Pass percentage: 100%

### 7. Additional Validation
The following additional checks were performed:

**T01 – Normal Input Validation**
- All 16 binary combinations were simulated.
- All combinations produced the expected output.
- Result: PASS

**T02 – Unknown Input Simulation**
- An unknown value (`X`) was applied to `input_b`.
- The output propagated as `X`, as expected for this combinational logic.
- Result: PASS for unknown-value propagation.

**T03 – Constraint Violation Check**
- An integer value of 2 was checked against the valid 1-bit input range of 0 to 1.
- The separate range check identified the value as invalid.
- Result: PASS for the range check.

### 8. Assumptions and Limitations
- The Boolean expression was inferred from the supplied practice data.
- The design is combinational; no clock or sequential behaviour was specified.
- Reset is treated as active-HIGH in the inferred logic.
- The `X` simulation demonstrates unknown-value propagation. It does not detect an empty field in a CSV file.
- The integer range check is a separate validation check; it is not connected to the 1-bit RTL input port.
- No synthesis, FPGA implementation, or hardware testing was performed.

### 9. Conclusion
The digital controller was successfully implemented using Verilog HDL and simulated using QuestaSim 10.7c.

All 16 binary input combinations passed simulation. Additional checks demonstrated unknown-value propagation and rejection of an out-of-range integer value in a separate validation check.

This task provided practical experience in Boolean logic analysis, Verilog coding, testbench development, and simulation-based verification.

### 10. Project Files
The repository contains the project source code, testbench, supplied practice data, validation records, and simulation evidence.

**Internship:** SWYNEX Technologies  
**Project:** Task 02 – Write Verilog
