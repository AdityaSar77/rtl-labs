**Lab Manual**

---

## Table of Contents

- [[#1 Requirements and Deadlines]]
    
- [[#2 Assignment]]
    
- [[#3 Behavioral Overview]]
    
- [[#4 Design Specification]]
    
- [[#5 Key Design Constraints]]
    
- [[#6 Task 1: Datapath Design]]
    
- [[#7 Task 2: Testbench Development]]
    
- [[#8 Task 3: Verification and Validation]]
    
- [[#9 Deliverables]]
    
- [[#10 Common Failure Modes (Read Carefully)]]
    
- [[#11 Appendix A: Module Interface]]
    
- [[#12 Summary]]
    

---

## 1 Requirements and Deadlines

This lab introduces **datapath-oriented RTL design**, combining multiple registers, combinational logic, and controlled data movement.

You are expected to demonstrate:

- Clean separation of datapath and control
    
- Correct register read/write behavior
    
- Correct multi-cycle sequencing
    
- Strong waveform-based reasoning
    

This lab is a prerequisite for controller-driven and multi-module systems.

### 1.1 Checkoffs

You should be prepared to demonstrate:

1. Correct register read and write behavior
    
2. Correct operand selection
    
3. Correct arithmetic operation results
    
4. Correct handling of control signals
    
5. A comprehensive testbench with waveform evidence
    

---

## 2 Assignment

The objective of this lab is to design and verify a **multi-register datapath slice**.

This datapath represents a simplified execution unit similar to what appears inside:

- CPUs
    
- Accelerators
    
- DSP pipelines
    
- Control-driven hardware engines
    

This lab emphasizes:

- Register-based storage
    
- Operand selection
    
- Controlled computation
    
- Deterministic data movement
    

---

## 3 Behavioral Overview

This section describes **what the datapath must do**, independent of implementation.

### 3.1 Datapath Structure

The datapath consists of:

- A small bank of registers
    
- Two operand selection paths
    
- A simple arithmetic unit
    
- A write-back path
    

Registers store values across cycles, while combinational logic computes results within a cycle.

---

### 3.2 Register Behavior

- Registers update only on the rising edge of the clock
    
- Exactly one register may be written per cycle
    
- Registers hold their values when not written
    

The number of registers must be parameterizable.

---

### 3.3 Operand Selection and Computation

- Two operands are selected from the register bank
    
- A simple arithmetic operation is applied
    
- The result may be written back into a register
    

The set of supported operations must include at least:

- Addition
    
- Subtraction
    
- Pass-through (no modification)
    

---

## 4 Design Specification

Your design must adhere to the following specification.

### 4.1 Functional Requirements

- Parameterizable number of registers
    
- Parameterizable data width
    
- Two read ports
    
- One write port
    
- Operation select input
    

### 4.2 Timing Requirements

- Register writes occur on the rising edge of the clock
    
- Combinational logic must settle within the cycle
    
- Outputs must be stable between clock edges
    

---

## 5 Key Design Constraints

1. Sequential logic must use `always_ff`
    
2. Combinational logic must use `always_comb`
    
3. Datapath logic must not contain FSMs
    
4. Control signals must not be derived from datapath outputs
    
5. No inferred latches or combinational loops
    

Violating these constraints will result in designs that are difficult to control and debug.

---

## 6 Task 1: Datapath Design

You are required to implement a datapath slice that meets the specification above.

### 6.1 Design Expectations

- Clear distinction between storage (registers) and logic (ALU)
    
- Explicit operand selection
    
- Explicit write-back behavior
    
- Parameterized dimensions
    

You are encouraged to reason carefully about:

- Register indexing
    
- Read-after-write behavior
    
- Operand selection correctness
    

---

## 7 Task 2: Testbench Development

A self-checking testbench must be developed to verify the datapath.

### 7.1 Testbench Requirements

Your testbench must include:

- Clock and reset generation
    
- Directed stimulus for register writes
    
- Directed stimulus for arithmetic operations
    
- Automated checking of results
    

### 7.2 Required Test Cases

At minimum, your testbench must verify:

- Writing to each register
    
- Reading from each register
    
- Performing each supported operation
    
- Writing computation results back to registers
    
- Register stability when not written
    

Waveforms must be used to confirm:

- Correct operand selection
    
- Correct computation timing
    
- Correct write-back behavior
    

---

## 8 Task 3: Verification and Validation

Run simulations and validate correctness.

You should be able to:

- Explain where each operand originates
    
- Predict the value of each register at any cycle
    
- Identify incorrect write-back behavior
    
- Debug errors using waveforms
    

---

## 9 Deliverables

The following must be submitted:

- Datapath RTL source file
    
- Testbench source file
    
- Waveform evidence demonstrating correct operation
    
- Documented test cases within the testbench
    

---

## 10 Common Failure Modes (Read Carefully)

The following errors are frequently observed:

- Multiple registers written in one cycle
    
- Incorrect register indexing
    
- Operand mux selecting incorrect sources
    
- ALU result written to wrong register
    
- Combinational logic embedded in sequential blocks
    

These failures indicate poor datapath discipline and must be corrected.

---

## 11 Appendix A: Module Interface

### A.1 Top-Level Module Ports

|Port Name|Direction|Width|Description|
|---|---|---|---|
|clk|input|1|System clock|
|nRST|input|1|Active-low reset|
|rd_addr_a|input|M|Read address A|
|rd_addr_b|input|M|Read address B|
|wr_addr|input|M|Write address|
|wr_en|input|1|Write enable|
|wr_data_sel|input|K|Write-back data select|
|op_sel|input|O|Operation select|
|rd_data_a|output|N|Read data A|
|rd_data_b|output|N|Read data B|
|alu_result|output|N|ALU output|

Where:

- `N` = data width
    
- `M` = address width
    
- `O` = operation select width
    
- `K` = write-back select width
    

---

## 12 Summary

This lab develops **datapath discipline and structured RTL composition**.

A correct implementation demonstrates:

- Clean separation of control and datapath
    
- Strong register and ALU reasoning
    
- Confidence debugging multi-cycle data movement
    

You should not proceed to controller-based designs until this datapath is fully understood and verified.