**Lab Manual**

---

## Table of Contents

- [[#1 Requirements and Deadlines]]
    
- [[#2 Assignment]]
    
- [[#3 Behavioral Overview]]
    
- [[#4 Register Semantics]]
    
- [[#5 Design Specification]]
    
- [[#6 Key Design Constraints]]
    
- [[#7 Task 1: Register Block Design]]
    
- [[#8 Task 2: Testbench Development]]
    
- [[#9 Task 3: Verification and Validation]]
    
- [[#10 Deliverables]]
    
- [[#11 Common Failure Modes (Read Carefully)]]
    
- [[#12 Appendix A: Module Interface]]
    
- [[#13 Appendix B: Register Map]]
    
- [[#14 Summary]]

---

## 1 Requirements and Deadlines

This lab introduces **memory-mapped registers**, a fundamental abstraction used to control and observe hardware.

You are expected to demonstrate:

- Correct address decoding
    
- Correct read/write semantics
    
- Deterministic register behavior
    
- Strong waveform-based debugging
    

This lab is a prerequisite for bus-based interfaces and control-plane design.

### 1.1 Checkoffs

You should be prepared to demonstrate:

1. Correct register read behavior
    
2. Correct register write behavior
    
3. Correct handling of read-only and writable fields
    
4. Correct reset initialization
    
5. A comprehensive testbench with waveform evidence
    

---

## 2 Assignment

The objective of this lab is to design and verify a **memory-mapped register block**.

Register blocks are used in:

- Peripheral control
    
- Configuration and status reporting
    
- Hardware/software interfaces
    
- Debug and observability
    

This lab emphasizes:

- Precise address decoding
    
- Register semantics discipline
    
- Separation of control and datapath state
    

---

## 3 Behavioral Overview

This section describes **what the register block must do**, independent of any bus protocol.

### 3.1 Addressed Access Model

- Registers are accessed via an address
    
- Each address corresponds to a distinct register
    
- Reads return the current register value
    
- Writes update registers on the clock edge
    

Only one access occurs per cycle.

---

### 3.2 Read and Write Behavior

- Read and write operations are synchronous
    
- Write data is captured on the rising edge of the clock
    
- Read data must reflect the register contents after the most recent completed write
    

Undefined addresses must return a known value.

---

### 3.3 Control vs Status Registers

The register block must contain:

- **Control registers**: writable by software
    
- **Status registers**: read-only, driven by hardware
    

Write attempts to read-only registers must be ignored.

---

## 4 Register Semantics

This section defines the required register behavior.

### 4.1 Writable Registers

- Updated only when a write is explicitly requested
    
- Hold their value otherwise
    
- Reset to a known value
    

---

### 4.2 Read-Only Registers

- Driven by internal hardware signals
    
- Not writable via the register interface
    
- Must always reflect the current hardware state
    

---

### 4.3 Partial Writes (Optional Extension)

If supported:

- Only selected bits may be writable
    
- Other bits must retain their previous values
    

If not supported, full-width writes must be enforced consistently.

---

## 5 Design Specification

Your design must adhere to the following specification.

### 5.1 Functional Requirements

- Parameterizable address width
    
- Parameterizable data width
    
- Support for read and write operations
    
- Distinct writable and read-only registers
    
- Deterministic reset behavior
    

### 5.2 Timing Requirements

- All register updates occur on the rising edge of the clock
    
- Read data must be stable for the full cycle
    
- No combinational feedback from read data to control logic
    

---

## 6 Key Design Constraints

1. Sequential logic must use `always_ff`
    
2. Combinational decoding must use `always_comb`
    
3. Address decoding must be explicit and complete
    
4. No inferred latches or unintended storage
    
5. Writes to read-only registers must have no effect
    

Violating these constraints leads to unpredictable software-visible behavior.

---

## 7 Task 1: Register Block Design

You are required to implement a memory-mapped register block that meets the specification above.

### 7.1 Design Expectations

- Clean separation between:
    
    - Address decode logic
        
    - Register storage
        
    - Read data muxing
        
- Explicit handling of invalid addresses
    
- Clear documentation of register semantics
    

You are encouraged to reason carefully about:

- Address alignment
    
- Default read values
    
- Reset initialization
    

---

## 8 Task 2: Testbench Development

A self-checking testbench must be developed to verify the register block.

### 8.1 Testbench Requirements

Your testbench must include:

- Clock and reset generation
    
- Directed read transactions
    
- Directed write transactions
    
- Automated checking of read data
    

### 8.2 Required Test Cases

At minimum, your testbench must verify:

- Reset values for all registers
    
- Writes to writable registers
    
- Reads from writable registers
    
- Reads from read-only registers
    
- Writes to read-only registers (must be ignored)
    
- Reads from invalid addresses
    

Waveforms must be used to confirm:

- Correct address decoding
    
- Correct update timing
    
- Stable read data
    

---

## 9 Task 3: Verification and Validation

Run simulations and validate correctness.

You should be able to:

- Predict register contents at any cycle
    
- Explain why a write did or did not take effect
    
- Identify address decoding errors via waveforms
    
- Confirm reset and default behavior
    

---

## 10 Deliverables

The following must be submitted:

- Register block RTL source file
    
- Testbench source file
    
- Waveform evidence demonstrating correct behavior
    
- Documented register map and test cases
    

---

## 11 Common Failure Modes (Read Carefully)

The following errors are frequently observed:

- Incorrect address decoding
    
- Writes affecting unintended registers
    
- Read-only registers accidentally writable
    
- Read data reflecting stale or undefined values
    
- Reset values not applied consistently
    

These failures indicate poor interface discipline.

---

## 12 Appendix A: Module Interface

### A.1 Register Block Ports

|Port Name|Direction|Width|Description|
|---|---|---|---|
|clk|input|1|System clock|
|nRST|input|1|Active-low reset|
|addr|input|A|Register address|
|wr_en|input|1|Write enable|
|rd_en|input|1|Read enable|
|wr_data|input|N|Write data|
|rd_data|output|N|Read data|

Where:

- `N` = data width
    
- `A` = address width
    

---

## 13 Appendix B: Register Map

An example register map is shown below.  
You may extend or modify this map as long as behavior is well-defined.

|Address|Name|Access|Description|
|---|---|---|---|
|0x0|CTRL|RW|Control register|
|0x4|CONFIG|RW|Configuration register|
|0x8|STATUS|RO|Status register|
|0xC|COUNT|RO|Counter value|

All unspecified addresses must return zero.

---

## 14 Summary

This lab develops **software-visible hardware discipline**, a critical skill for real systems.

A correct implementation demonstrates:

- Strong address decoding
    
- Clean register semantics
    
- Confidence debugging control-plane logic