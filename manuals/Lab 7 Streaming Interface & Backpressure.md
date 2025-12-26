**Lab Manual**

---

## Table of Contents

- [[#1 Requirements and Deadlines]]
    
- [[#2 Assignment]]
    
- [[#3 Behavioral Overview]]
    
- [[#4 Streaming Interface Semantics]]
    
- [[#5 Design Specification]]
    
- [[#6 Key Design Constraints]]
    
- [[#7 Task 1: Streaming Module Design]]
    
- [[#8 Task 2: Testbench Development]]
    
- [[#9 Task 3: Verification and Validation]]
    
- [[#10 Deliverables]]
    
- [[#11 Common Failure Modes (Read Carefully)]]
    
- [[#12 Appendix A: Module Interface]]
    
- [[#13 Summary]]
    

---

## 1 Requirements and Deadlines

This lab introduces **streaming data interfaces with backpressure**, a fundamental concept used in nearly all real hardware systems.

You are expected to demonstrate:

- Correct handling of concurrent producer and consumer behavior
    
- Correct implementation of backpressure
    
- Data integrity under stalls
    
- Strong waveform-based debugging
    

This lab is a prerequisite for memory-mapped interfaces, buses, and protocol-driven designs.

### 1.1 Checkoffs

You should be prepared to demonstrate:

1. Correct data transfer under normal operation
    
2. Correct behavior when the consumer stalls
    
3. Correct behavior when backpressure is released
    
4. No data loss or duplication
    
5. A comprehensive testbench with waveform evidence
    

---

## 2 Assignment

The objective of this lab is to design and verify a **streaming data interface** that supports **backpressure**.

Streaming interfaces are used in:

- FIFOs
    
- DMA engines
    
- Accelerators
    
- Interconnect fabrics
    
- Network and I/O pipelines
    

This lab emphasizes:

- Temporal reasoning
    
- Signal ownership
    
- Data stability guarantees
    
- Correct concurrent behavior
    

---

## 3 Behavioral Overview

This section describes **what the streaming system must do**, independent of implementation.

### 3.1 Producer–Consumer Model

The system consists of:

- A **producer** that generates data
    
- A **consumer** that accepts data
    
- A streaming interface between them
    

Data moves forward only when **both sides agree**.

---

### 3.2 Basic Transfer Rule

A data transfer occurs **only when**:

`valid == 1 AND ready == 1`

- `valid` is asserted by the producer
    
- `ready` is asserted by the consumer
    

If either signal is deasserted, **no transfer occurs**.

---

### 3.3 Backpressure Behavior (Critical Concept)

When the consumer cannot accept data:

- It deasserts `ready`
    
- The producer must:
    
    - Hold `valid` asserted
        
    - Hold the current data value stable
        

Example timing:

`Cycle:     1   2   3   4 valid:     1   1   1   1 ready:     1   0   0   1 data:     D0  D0  D0  D0 transfer:  ✔   ✘   ✘   ✔`

Data **must not change** while `valid` is high and `ready` is low.

---

## 4 Streaming Interface Semantics

This section formalizes the required behavior.

### 4.1 Producer Responsibilities

- Assert `valid` when data is available
    
- Keep data stable while `valid` is asserted
    
- Advance to next data only after a successful transfer
    

---

### 4.2 Consumer Responsibilities

- Assert `ready` only when it can accept data
    
- Sample data only when `valid && ready` is true
    
- May deassert `ready` at any time
    

---

### 4.3 Data Integrity Guarantee

The interface must guarantee:

- No data loss
    
- No data duplication
    
- In-order delivery
    

---

## 5 Design Specification

Your design must adhere to the following specification.

### 5.1 Functional Requirements

- Streaming data interface with:
    
    - `valid`
        
    - `ready`
        
    - `data`
        
- Parameterizable data width
    
- Support for arbitrary stall durations
    

### 5.2 Timing Requirements

- All state updates occur on the rising edge of the clock
    
- No combinational paths from `ready` to `valid`
    
- Data must remain stable during backpressure
    

---

## 6 Key Design Constraints

1. Sequential logic must use `always_ff`
    
2. Combinational logic must use `always_comb`
    
3. Data must not change while `valid == 1` and `ready == 0`
    
4. No combinational loops between producer and consumer
    
5. Reset must return the interface to an idle state
    

Violating these constraints will cause subtle and catastrophic bugs.

---

## 7 Task 1: Streaming Module Design

You are required to implement a streaming module that adheres to the semantics above.

### 7.1 Design Expectations

- Clear separation of producer logic and interface logic
    
- Explicit handling of backpressure
    
- Deterministic data progression
    

You are encouraged to reason carefully about:

- When data is allowed to change
    
- When `valid` may be deasserted
    
- How stalls propagate through the system
    

---

## 8 Task 2: Testbench Development

A self-checking testbench must be developed to verify the streaming interface.

### 8.1 Testbench Requirements

Your testbench must include:

- Clock and reset generation
    
- Producer stimulus generation
    
- Consumer stall injection
    
- Automated checking of received data
    

### 8.2 Required Test Cases

At minimum, your testbench must verify:

- Continuous transfers with no stalls
    
- Single-cycle stalls
    
- Multi-cycle stalls
    
- Random stall patterns
    
- Reset asserted during stall
    

Waveforms must be used to confirm:

- Data stability during backpressure
    
- Correct transfer timing
    
- No skipped or duplicated data
    

---

## 9 Task 3: Verification and Validation

Run simulations and validate correctness.

You should be able to:

- Identify exactly when transfers occur
    
- Explain why data is held or advanced
    
- Detect backpressure bugs using waveforms
    
- Prove data integrity across stalls
    

---

## 10 Deliverables

The following must be submitted:

- Streaming interface RTL source file
    
- Testbench source file
    
- Waveform evidence demonstrating correct backpressure behavior
    
- Documented test cases within the testbench
    

---

## 11 Common Failure Modes (Read Carefully)

The following errors are frequently observed:

- Data changing while stalled
    
- Valid deasserted prematurely
    
- Ready incorrectly ignored
    
- Data duplicated or skipped
    
- Combinational loops between ready and valid
    

These failures indicate misunderstanding of streaming semantics.

---

## 12 Appendix A: Module Interface

### A.1 Streaming Module Ports

|Port Name|Direction|Width|Description|
|---|---|---|---|
|clk|input|1|System clock|
|nRST|input|1|Active-low reset|
|valid|output|1|Data valid indicator|
|ready|input|1|Consumer ready|
|data|output|N|Streaming data|

---

## 13 Summary

This lab develops **concurrency discipline and flow-control reasoning**, which are essential for all modern hardware systems.

A correct implementation demonstrates:

- Mastery of valid/ready semantics
    
- Confidence handling stalls and concurrency
    
- Strong waveform-based debugging skills