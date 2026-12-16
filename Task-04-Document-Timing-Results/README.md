# SWYNEX Technologies – VLSI Design Internship

# Task 04: Document Timing and Results

## 1. Project Overview

This project documents the simulation timing and verification results of a digital controller using Verilog and ModelSim.

The digital controller has four inputs:

- `reset`
- `enable`
- `input_a`
- `input_b`

It produces one output:

- `y`

The implemented Boolean logic is:

```verilog
y = (~reset) & enable & input_a & input_b;
```

The objective is to verify the digital controller using the supplied practice data, observe signal behaviour through waveforms, and document simulation timing assumptions and validation results.

## 2. Tools Used

The following tools were used:

- Verilog HDL – RTL design and testbench development.
- ModelSim – RTL simulation and waveform observation.
- GVim – Editing Verilog source and testbench files.

## 3. Simulation Setup

The simulation was performed using the following files:

1. `digital_controller.v` – RTL design.
2. `tb.v` – Testbench.
3. `practice-data.csv` – Supplied practice input data.
4. `data-dictionary.csv` – Input field descriptions.
5. `validation-template.csv` – Validation result documentation.

The following ModelSim commands were used:

```tcl
vlib work
vlog digital_controller.v
vlog tb.v
vsim tb
add wave *
run -all
```

The testbench applied all 16 combinations of the four input signals and compared the observed output with the expected values from the practice data.

## 4. Timing Assumptions

The following timescale declaration was added to the Verilog design and testbench:

```verilog
`timescale 1ns/1ps
```

This specifies:

- Time unit: 1 nanosecond (ns).
- Time precision: 1 picosecond (ps).

The testbench uses a `#10` delay between consecutive input combinations.

Therefore, each test case is applied for 10 ns.

The simulation timing is:

| Test section | Simulation duration |
|---|---:|
| T01 – 16 normal input combinations | 160 ns |
| T02 – Unknown input test | 10 ns |
| T03 – Constraint violation check | No additional delay |
| Total simulation time | 170 ns |

**Important timing note:**

The digital controller is a combinational circuit. It does not contain a clock signal. The 10 ns delay is used only to allow the testbench to apply and observe each input combination.

It does not represent the actual propagation delay of physical hardware.

No physical timing analysis or hardware signoff was performed.

## 5. Validation Results

Three validation scenarios were performed.

### T01 – Normal Input Validation

- Expected result: Output matches the supplied practice data.
- Observed result: All 16 input combinations produced the expected output.
- Status: PASS.

Only the combination `reset=0, enable=1, input_a=1, input_b=1` produced output `y=1`. All other combinations produced `y=0`.

### T02 – Unknown Input Validation

- Test condition: `input_b = 1'bx`.
- Expected result: Output becomes X because the unknown input propagates through the combinational logic.
- Observed result: `y = X`.
- Status: PASS.

This test demonstrates unknown-state propagation in Verilog. It is a simulation test and does not represent direct detection of an empty CSV field.

### T03 – Constraint Violation Validation

- Test condition: An integer variable `invalid_input` was assigned the value 2.
- Expected result: INVALID.
- Observed result: INVALID.
- Status: PASS.

The testbench identified the value as outside the permitted binary range of 0 to 1.

This is a separate testbench range check. It is not a direct violation applied to the DUT's one-bit input port.

## 6. Waveform Observations

The ModelSim waveform was used to observe the behaviour of the digital controller.

The following signals were monitored:

- `reset`
- `enable`
- `input_a`
- `input_b`
- `y`

Observations:

1. The output remained LOW for input combinations that did not satisfy the Boolean expression.
2. When `reset=0`, `enable=1`, `input_a=1`, and `input_b=1`, the output became HIGH.
3. During the unknown input test, `input_b` was X and the output `y` also became X.
4. The waveform confirmed the expected combinational behaviour of the design.

**Waveform evidence:** `task04_waveform.png`

**Transcript evidence:** `task04_transcript.png`

## 7. Assumptions

The following assumptions were considered:

1. All input signals are single-bit binary signals.
2. Reset is treated as active-HIGH based on the supplied practice data.
3. The design is combinational and does not use a clock.
4. The expected output values were taken from the supplied practice data.
5. The unknown input test was used to observe Verilog X-state propagation.
6. The integer range check was used as a separate constraint validation example.
7. The timescale and testbench delays define simulation timing only.

## 8. Limitations

1. No physical hardware implementation was performed.
2. No actual propagation delay was measured.
3. No clock frequency or clock-edge analysis was performed because the design has no clock.
4. The X-state test does not directly validate missing or empty CSV fields.
5. The constraint violation test uses an integer testbench variable rather than applying an out-of-range value to the one-bit DUT input.
6. The simulation results are limited to the supplied practice data and the documented synthetic test cases.

## 9. Conclusion

The digital controller was successfully simulated using Verilog and ModelSim.

All 16 normal input combinations matched the expected output values
