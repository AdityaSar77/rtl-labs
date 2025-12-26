**Lab Manual**

---

## Table of Contents

- [[#1 Requirements and Deadlines]]
    
- [[#2 Assignment]]
    
- [[#3 Behavioral Overview]]
    
- [[#4 Bus Transaction Semantics]]
    
- [[#5 Design Specification]]
    
- [[#6 Key Design Constraints]]
    
- [[#7 Task 1: Bus Interface Design]]
    
- [[#8 Task 2: Integration with Register Block]]
    
- [[#9 Task 3: Testbench Development]]
    
- [[#10 Task 4: Verification and Validation]]
    
- [[#11 Deliverables]]
    
- [[#12 Common Failure Modes (Read Carefully)]]
    
- [[#13 Appendix A: Module Interface]]
    
- [[#14 Summary]]
    

---

## 1 Requirements and Deadlines

This lab introduces a **simple APB-like bus interface**, integrating your register block into a realistic control interface.

You are expected to demonstrate:

- Correct bus transaction sequencing
    
- Correct read/write timing
    
- Clean separation between bus logic and register logic
    
- Strong waveform-based debugging
    

This lab represents the culmination of all prior labs.

### 1.1 Checkoffs

You should be prepared to demonstrate:

1. Correct write transactions
    
2. Correct read transactions
    
3. Correct handling of wait cycles
    
4. Correct reset behavior
    
5. A comprehensive testbench with waveform evidence
    

---

## 2 Assignment

The objective of this lab is to design and verify an **APB-like peripheral interface**.

This interface will:

- Accept address, control, and data signals from a bus master
    
- Translate bus transactions into register reads and writes
    
- Return read data and ready responses
    

This lab emphasizes:

- Protocol timing discipline
    
- Control vs datapath separation
    
- Clean interface abstraction
    

---

## 3 Behavioral Overview

This section describes **what the bus interface must do**, independent of implementation.

### 3.1 Simplified APB Model

The interface follows a simplified two-phase model:

1. **Setup phase**
    
    - Address and control signals are asserted
        
2. **Access phase**
    
    - Transfer completes when ready is asserted
        

No burst transfers are supported.

---

### 3.2 Write Transaction Behavior

For a write:

- Address, write data, and write control are presented
    
- The write completes when `ready` is asserted
    
- The target register updates on the clock edge completing the transfer
    

---

### 3.3 Read Transaction Behavior

For a read:

- Address and read control are presented
    
- Read data must be returned with `ready`
    
- Read data must reflect the current register contents
    

---

## 4 Bus Transaction Semantics

This section formalizes the expected bus behavior.

### 4.1 Control Signals

- `sel` indicates an active transaction
    
- `enable` indicates the access phase
    
- `write` selects read vs write
    
- `ready` indicates transaction completion
    

---

### 4.2 Timing Rules

- Address and control must remain stable during a transaction
    
- `ready` may be asserted immediately or after wait cycles
    
- Only one transaction may be active at a time
    

---

## 5 Design Specification

Your design must adhere to the following specification.

### 5.1 Functional Requirements

- Support for read and write transactions
    
- Integration with the Lab 9 register block
    
- Parameterizable address and data widths
    
- Optional wait-state insertion
    

### 5.2 Timing Requirements

- All state updates occur on the rising edge of the clock
    
- No combinational paths from `ready` to bus control inputs
    
- Read data must be stable when `ready` is asserted
    

---

## 6 Key Design Constraints

1. Bus control must be FSM-driven
    
2. Register block must remain protocol-agnostic
    
3. Writes must occur exactly once per transaction
    
4. Reads must return deterministic data
    
5. Reset must return the interface to an idle state
    

Violating these constraints results in bus lockups or incorrect software behavior.

---

## 7 Task 1: Bus Interface Design

You are required to implement the APB-like interface logic.

### 7.1 Design Expectations

- Clear separation between:
    
    - Bus FSM
        
    - Register access logic
        
- Explicit setup and access phases
    
- Deterministic `ready` signaling
    

You are encouraged to reason carefully about:

- When writes should commit
    
- When read data should be captured
    
- How wait states affect timing
    

---

## 8 Task 2: Integration with Register Block

Integrate the bus interface with the memory-mapped register block from Lab 9.

### 8.1 Integration Requirements

- Bus writes map to register writes
    
- Bus reads map to register reads
    
- Invalid addresses handled gracefully
    

The register block must not be aware of the bus protocol.

---

## 9 Task 3: Testbench Development

A self-checking testbench must be developed to verify the bus interface.

### 9.1 Testbench Requirements

Your testbench must include:

- Clock and reset generation
    
- Read transaction stimulus
    
- Write transaction stimulus
    
- Optional wait-state injection
    
- Automated result checking
    

### 9.2 Required Test Cases

At minimum, your testbench must verify:

- Back-to-back writes
    
- Back-to-back reads
    
- Mixed read/write transactions
    
- Wait-state handling
    
- Reset during an active transaction
    

Waveforms must be used to confirm:

- Correct phase sequencing
    
- Correct ready timing
    
- Correct register updates
    

---

## 10 Task 4: Verification and Validation

Run simulations and validate correctness.

You should be able to:

- Identify setup vs access phases in waveforms
    
- Explain when a transaction completes
    
- Debug incorrect read/write behavior
    
- Justify wait-state behavior
    

---

## 11 Deliverables

The following must be submitted:

- APB-like interface RTL source file
    
- Integrated top-level RTL
    
- Testbench source file
    
- Waveform evidence demonstrating correct bus behavior
    

---

## 12 Common Failure Modes (Read Carefully)

The following errors are frequently observed:

- Writes occurring multiple times
    
- Read data changing before `ready`
    
- Address not latched correctly
    
- Register block coupled to bus logic
    
- Ready asserted incorrectly
    

These failures mirror real APB bugs.

---

## 13 Appendix A: Module Interface

### A.1 APB-Like Interface Ports

|Port Name|Direction|Width|Description|
|---|---|---|---|
|clk|input|1|System clock|
|nRST|input|1|Active-low reset|
|sel|input|1|Bus select|
|enable|input|1|Access phase|
|write|input|1|Write control|
|addr|input|A|Address|
|wdata|input|N|Write data|
|rdata|output|N|Read data|
|ready|output|1|Transfer complete|

---

## 14 Summary

This lab completes your transition from **isolated RTL blocks** to a **realistic, software-visible hardware interface**.

A correct implementation demonstrates:

- Protocol timing discipline
    
- Clean modular integration
    
- Confidence debugging complex waveforms