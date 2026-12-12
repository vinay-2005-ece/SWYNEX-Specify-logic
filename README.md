# SWYNEX Technologies – VLSI Design Internship

## Task 01: Logic Specification and Validation

### 1. Project Overview
This project focuses on analysing the supplied synthetic practice data to specify and validate a digital logic controller as part of the SWYNEX Technologies VLSI Design Internship.

### 2. Objective
- Understand the provided practice data.
- Identify input and output parameters.
- Develop a 16-combination truth table.
- Infer the Boolean logic expression.
- Validate normal, missing-input, and constraint-violation cases.

### 3. Input Parameters

| Parameter | Description |
|---|---|
| reset | Reset input |
| enable | Enable signal |
| input_a | First logic input |
| input_b | Second logic input |
| expected_output | Expected controller output |

### 4. Inferred Boolean Expression

Y = NOT(reset) AND enable AND input_a AND input_b

This expression is inferred by analysing the 16 combinations in the supplied practice data.

### 5. Logic Assumptions
- The reset input is interpreted as active-HIGH for the inferred logic.
- When reset is 1, the output is 0 in the supplied data.
- Clock signal, clock frequency, and clock edge are not specified.
- Synchronous or asynchronous reset behavior is not specified.
- Clock-related assumptions require confirmation from the design specification.

### 6. Validation Test Cases

- **T01 – Normal input:** Valid binary inputs are checked.
- **T02 – Missing input:** A missing input is identified as INVALID.
- **T03 – Constraint violation:** A non-binary input value (2) is rejected as INVALID.

### 7. Validation Methodology
The validation process checks the input values against the binary-input requirements and compares the expected and observed results. Each test case is recorded as PASS or FAIL in the validation results file.

### 8. Tools Used
- Microsoft Excel
- Digital Logic Design concepts

### 9. Deliverables
- Logic specification and truth table
- Clock and reset assumptions
- Validation results
- Supporting evidence

### 10. Learning Outcomes
- Understanding Boolean expressions.
- Developing truth tables.
- Applying digital logic concepts.
- Performing input validation.
- Documenting engineering results.

**Intern:** ANGADI VINAY  
**Organisation:** SWYNEX Technologies  
**Project:** VLSI Design Internship – Task 01
