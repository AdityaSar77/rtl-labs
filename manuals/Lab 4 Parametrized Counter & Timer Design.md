**Lab Manual**

---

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

This lab introduces **parameterized counters and timers**, which are foundational to control logic, scheduling, buffering, and protocol timing.

You are expected to demonstrate:

- Precise cycle-by-cycle behavior
    
- Correct control signal priority
    
- Correct rollover and boundary handling
    
- Strong waveform-based reasoning
    

This lab is a prerequisite for all future multi-cycle and control-driven designs.

### 1.1 Checkoffs

You should be prepared to demonstrate:

1. Correct counting behavior across multiple cycles
    
2. Correct handling of enable, reset, and load signals
    
3. Correct rollover and terminal count signaling
    
4. Deterministic output timing
    
5. A comprehensive testbench with waveform evidence
    

---

## 2 Assignment

The objective of this lab is to design and verify a **parameterized counter / timer module**.

Counters and timers are used extensively in:

- FSM timing
    
- Delay generation
    
- Timeouts
    
- Scheduling and arbitration
    
- Performance measurement
    

This lab emphasizes:

- Sequential control priority
    
- Boundary-condition reasoning
    
- Verification of corner cases
    

---

## 3 Behavioral Overview

This section describes **what the counter must do**, independent of implementation.

### 3.1 Counting Behavior

- The counter increments or decrements by one per enabled clock cycle
    
- Counting occurs on the rising edge of the clock
    
- When disabled, the counter holds its current value
    

The direction of counting (up or down) must be explicitly defined.

---

### 3.2 Terminal Count and Rollover

- The counter must support a programmable terminal value
    
- When the terminal value is reached:
    
    - A terminal count indicator must assert
        
    - The counter may either:
        
        - Rollover to zero, or
            
        - Hold its value
            

The chosen behavior must be explicitly documented and consistently implemented.

---

### 3.3 Load and Reset Behavior

- Reset places the counter into a known state
    
- A load operation sets the counter to a specified value
    
- Load must have higher priority than counting
    

The relative priority of reset, load, and enable must be unambiguous.

---

## 4 Design Specification

Your design must adhere to the following specification.

### 4.1 Functional Requirements

- Parameterizable counter width
    
- Clocked operation
    
- Enable control
    
- Load control with load value
    
- Terminal count indicator
    

### 4.2 Timing Requirements

- All state updates occur on the rising edge of the clock
    
- Outputs must remain stable between clock edges
    
- No combinational feedback paths
    

---

## 5 Key Design Constraints

1. Sequential logic must use `always_ff`
    
2. No inferred latches are permitted
    
3. Control signal priority must be explicit and documented
    
4. Terminal count behavior must be deterministic
    
5. Counter width must be sufficient to represent all values
    

Violating these constraints will result in subtle timing and correctness bugs.

---

## 6 Task 1: RTL Design

You are required to implement a parameterized counter / timer module.

### 6.1 Design Expectations

- Clean separation of control and data logic
    
- Explicit handling of reset, load, enable, and terminal count
    
- Parameterized width using SystemVerilog parameters
    

You are encouraged to reason carefully about:

- Off-by-one errors
    
- Comparison timing for terminal count
    
- Interaction between load and terminal conditions
    

---

## 7 Task 2: Testbench Development

A self-checking testbench must be developed to verify the counter.

### 7.1 Testbench Requirements

Your testbench must include:

- Clock generation
    
- Reset sequencing
    
- Directed stimulus for enable, load, and terminal conditions
    
- Automated checking of outputs
    

### 7.2 Required Test Cases

At minimum, your testbench must verify:

- Reset behavior
    
- Counting with enable asserted
    
- Holding behavior when disabled
    
- Load operation correctness
    
- Terminal count assertion timing
    
- Rollover or hold behavior (as implemented)
    

Waveforms must be used to confirm:

- Correct count progression
    
- Correct terminal signaling
    
- Correct control priority
    

---

## 8 Task 3: Verification and Validation

Run simulations and validate correctness.

You should be able to:

- Predict the counter value at any cycle
    
- Explain why the terminal count asserts when it does
    
- Justify the behavior after terminal count
    
- Identify incorrect behavior via waveform inspection
    

---

## 9 Deliverables

The following must be submitted:

- Counter / timer RTL source file
    
- Testbench source file
    
- Waveform evidence demonstrating correct behavior
    
- Documented test cases within the testbench
    

---

## 10 Common Failure Modes (Read Carefully)

The following errors are frequently observed:

- Off-by-one terminal count detection
    
- Load and enable priority inversion
    
- Counter incrementing when disabled
    
- Terminal count asserted for multiple cycles unintentionally
    
- Incorrect counter width sizing
    

These failures indicate weak control-priority reasoning and must be corrected.

---

## 11 Appendix A: Module Interface

### A.1 Top-Level Module Ports

|Port Name|Direction|Width|Description|
|---|---|---|---|
|clk|input|1|System clock|
|nRST|input|1|Active-low reset|
|enable|input|1|Count enable|
|load|input|1|Load control|
|load_value|input|N|Value to load into counter|
|count_value|output|N|Current counter value|
|terminal_cnt|output|1|Terminal count indicator|

The interpretation of these signals must match the documented behavior.

---

## 12 Summary

This lab develops **precise sequential reasoning and control-priority discipline**, which are essential for all non-trivial hardware designs.

A correct counter implementation demonstrates:

- Strong SystemVerilog fundamentals
    
- Careful handling of edge cases
    
- Confidence with waveform-based debugging
    

You should be fully comfortable with this lab before moving on.