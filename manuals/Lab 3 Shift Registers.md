## Table of Contents

- [[#1 Requirements and Deadlines]]
    
- [[#2 Assignment]]
    
- [[#3 Behavioral Overview]]
    
- [[#4 Design Specification]]
    
- [[#5 Key Design Constraints]]
    
- [[#6 Task 1: RTL Design]]
    
- [[#7 Task 2: Testbench Development]]
    
- [[#8 Task 3: Verification and Validation]]
    
- [[#9 Deliverables]]
    
- [[#10 Common Failure Modes (Read Carefully)]]
    
- [[#11 Appendix A: Module Interface]]
    
- [[#12 Summary]]

---

## 1 Requirements and Deadlines

This lab introduces **cycle-accurate sequential data movement** using shift registers.

You are expected to demonstrate:

- Correct bit ordering
    
- Correct cycle-by-cycle behavior
    
- Proper reset and control handling
    
- Strong waveform-based reasoning
    

This lab forms the foundation for buffering, serialization, and pipelined data movement in later designs.

### 1.1 Checkoffs

You should be prepared to demonstrate:

1. Correct shifting behavior across multiple cycles
    
2. Correct handling of serial and parallel inputs
    
3. Correct reset behavior
    
4. Deterministic output timing
    
5. A comprehensive testbench with waveform evidence
    

---

## 2 Assignment

The objective of this lab is to design and verify a **parameterized shift register**.

Shift registers are used extensively in:

- Serialization and deserialization
    
- Data buffering
    
- Pipeline alignment
    
- Communication interfaces
    

This lab emphasizes:

- Sequential reasoning
    
- Bit ordering discipline
    
- Timing correctness
    
- Verification through waveforms
    

---

## 3 Behavioral Overview

This section describes **what the shift register must do**, independent of implementation.

### 3.1 Supported Operating Modes

Your shift register must support the following modes:

- **Serial-In Serial-Out (SISO)**
    
- **Serial-In Parallel-Out (SIPO)**
    
- **Parallel-In Parallel-Out (PIPO)**
    

The exact mechanism used to support these modes is left to the designer.

---

### 3.2 Shifting Behavior

- Data is shifted on the **rising edge of the clock**
    
- Exactly one bit position is shifted per cycle
    
- Bit ordering (LSB-first or MSB-first) must be explicitly defined and consistent
    

Example (LSB-first, width = 4):

`Cycle:        1   2   3   4 serial_in:    1   0   1   1 reg[3:0]:   0001 0010 0101 1011`

Designers must ensure this behavior is unambiguous in both RTL and testbench.

---

### 3.3 Reset and Control Behavior

- Reset must place the register in a known state
    
- Shifting must only occur when enabled
    
- Parallel load must override shifting when asserted
    

The relative priority of control signals must be well-defined.

---

## 4 Design Specification

Your design must adhere to the following specification.

### 4.1 Functional Requirements

- Parameterizable register width
    
- Clocked operation
    
- Support for serial input
    
- Support for parallel input
    
- Support for parallel output
    

### 4.2 Timing Requirements

- All state updates must occur on the rising edge of the clock
    
- Outputs must be stable between clock edges
    
- No combinational feedback loops
    

---

## 5 Key Design Constraints

1. Sequential logic must use `always_ff`
    
2. No inferred latches are permitted
    
3. Control signal priority must be explicit
    
4. Reset behavior must be deterministic
    
5. Bit ordering must not change dynamically
    

Violations of these constraints will cause subtle failures in later labs.

---

## 6 Task 1: RTL Design

You are required to implement a shift register that meets the specification above.

### 6.1 Design Expectations

- Clean separation of control and data logic
    
- Explicit handling of reset, load, and shift conditions
    
- Parameterized width using SystemVerilog parameters
    

You are encouraged to reason about:

- Control signal priority
    
- Bit indexing
    
- Off-by-one errors during shifting
    

---

## 7 Task 2: Testbench Development

A self-checking testbench must be developed to verify the shift register.

### 7.1 Testbench Requirements

Your testbench must include:

- Clock generation
    
- Reset sequencing
    
- Directed stimulus for each operating mode
    
- Automated checking of outputs
    

### 7.2 Required Test Cases

At minimum, your testbench must verify:

- Reset behavior
    
- Serial shifting across multiple cycles
    
- Parallel load behavior
    
- Transition between modes
    
- Output stability
    

Waveforms must be used to confirm:

- Correct bit movement
    
- Correct control signal timing
    
- Absence of unintended shifts
    

---

## 8 Task 3: Verification and Validation

Run simulations and validate correctness.

You should be able to:

- Explain the contents of the register at any cycle
    
- Justify each shift operation
    
- Identify how control signals affect behavior
    
- Demonstrate correctness using waveforms
    

---

## 9 Deliverables

The following must be submitted:

- Shift register RTL source file
    
- Testbench source file
    
- Waveform evidence demonstrating correct operation
    
- Documented test cases within the testbench
    

---

## 10 Common Failure Modes (Read Carefully)

The following errors are frequently observed:

- Incorrect bit ordering
    
- Shifting occurring when disabled
    
- Parallel load and shift conflicts
    
- Off-by-one indexing errors
    
- Reset not fully clearing the register
    

These failures indicate weak sequential reasoning and must be corrected.

---

## 11 Appendix A: Module Interface

### A.1 Top-Level Module Ports

| Port Name    | Direction | Width | Description          |
| ------------ | --------- | ----- | -------------------- |
| clk          | input     | 1     | System clock         |
| nRST         | input     | 1     | Active-low reset     |
| enable       | input     | 1     | Shift enable         |
| load         | input     | 1     | Parallel load        |
| serial_in    | input     | 1     | Serial data input    |
| parallel_in  | input     | N     | Parallel load input  |
| parallel_out | output    | N     | Parallel data output |
| serial_out   | output    | 1     | Serial data output   |

The exact interpretation of these signals must be consistent with the behavioral specification.

---

## 12 Summary

This lab strengthens your understanding of **sequential data movement and timing discipline**.

A correct shift register implementation demonstrates:

- Clean SystemVerilog style
    
- Strong cycle-by-cycle reasoning
    
- Confidence with waveform-based debugging
    

These skills are essential before moving on to multi-module or protocol-driven designs.
