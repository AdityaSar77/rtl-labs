**Lab Manual**

---
## Table of Contents

- [[#1 Requirements and Deadlines]]
- [[#2 Assignment]]
- [[#3 Behavioral Overview]]
- [[#4 Design Specification]]
- [[#5 Key Design Constraints]]
- [[#6 Task 1: FSM Design]]
- [[#7 Task 2: Testbench Development]]
- [[#8 Task 3: Verification and Validation]]
- [[#9 Deliverables]]
- [[#10 Common Failure Modes (Read Carefully)]]
- [[#11 Summary]]

---

## 1 Requirements and Deadlines

This lab introduces **sequential logic design using finite state machines (FSMs)**.

You are expected to demonstrate:

- Correct cycle-by-cycle behavior
    
- Proper reset handling
    
- Deterministic output timing
    
- Strong waveform-based reasoning
    

This lab is a prerequisite for all future control-oriented designs.

### 1.1 Checkoffs

You should be prepared to demonstrate:

1. Correct detection of the target bit pattern
    
2. Correct handling of overlapping sequences
    
3. Correct reset behavior
    
4. Output assertion for exactly one cycle
    
5. A comprehensive testbench with waveform evidence
    

---

## 2 Assignment

The objective of this lab is to design and verify a **finite state machine** that detects the serial bit pattern:

`1011`

The input arrives **one bit per clock cycle**, and the output must assert when the full pattern has been observed.

This lab emphasizes:

- FSM modeling
    
- Sequential reasoning
    
- Output timing discipline
    
- Reset correctness

---

## 3 Behavioral Overview

This section describes **what the system must do**, independent of how you implement it.

### 3.1 Pattern Detection Behavior

- The input is a serial stream of bits
    
- One bit is sampled on each rising clock edge
    
- When the sequence `1011` is detected:
    
    - The output must assert for **exactly one clock cycle**
        
- Overlapping patterns **must** be detected
    

### Example

Input stream:

`1 0 1 1 0 1 1`

Expected output:

`0 0 0 1 0 0 1`

---

### 3.2 Overlapping Sequences (Critical Concept)

Overlapping means that bits from the end of one pattern may serve as the beginning of the next pattern.

For example:

`1011 011`

The last `1` of the first match is also the first `1` of the next potential match.

This behavior must be explicitly accounted for in the FSM.

---

### 3.3 Overlapping Detection Requirement (Behavioral)

The FSM must support overlapping detection of the target pattern.

This means that bits contributing to the end of one successful match may also contribute to the beginning of the next potential match.

Example input:
1 0 1 1 0 1 1

Expected output:
0 0 0 1 0 0 1

Designers should ensure that, after a successful match, the FSM transitions to a state that preserves any partial progress toward a subsequent match rather than unconditionally returning to the initial state.
 

---

## 4 Design Specification

Your design must adhere to the following specification.

### 4.1 Functional Requirements

- Input:
    
    - Serial 1-bit input
        
- Output:
    
    - Match signal asserted for exactly one cycle
        
- Pattern:
    
    - `1011`
        
- Overlapping detection:
    
    - Required
        

### 4.2 Timing Requirements

- Input is sampled on the rising edge of the clock
    
- Output must be synchronous to the clock
    
- Output must not persist beyond one cycle
    

### 4.3 Reset Requirements

- Asynchronous active-low reset
    
- Reset must immediately place the FSM into its initial state
    
- Output must be deasserted during reset
    

---

## 5 Key Design Constraints

1. FSM must be fully synchronous (except reset)
    
2. State transitions must be deterministic
    
3. Output must not glitch
    
4. State and next-state logic must be clearly separated
    
5. No inferred latches or unintended storage
    

Violating these constraints will cause failures in later control-driven labs.

---

## 6 Task 1: FSM Design

You are required to design an FSM that implements the behavior described above.

### 6.1 FSM Expectations

- Explicit state definitions
    
- Clear state transition logic
    
- Explicit output behavior
    
- Clean reset handling
    

You are strongly encouraged to:

- Draw your own state diagram
    
- Annotate transitions with input conditions
    
- Identify where overlap occurs
    

---

## 7 Task 2: Testbench Development

A self-checking testbench must be developed to verify the FSM.

### 7.1 Testbench Requirements

Your testbench must include:

- Clock generation
    
- Reset sequencing
    
- Serial input stimulus
    
- Automated output checking
    

### 7.2 Required Test Cases

At minimum, your testbench must verify:

- No false positives
    
- Single pattern detection
    
- Overlapping pattern detection
    
- Reset during pattern entry
    
- Reset during pattern completion
    

Waveforms must be used to confirm:

- State transitions
    
- Output timing
    
- Reset dominance
    

---

## 8 Task 3: Verification and Validation

Run simulations and validate correctness.

You should be able to:

- Explain why the FSM is in a given state
    
- Justify each transition
    
- Identify the exact cycle where the match is detected
    
- Explain behavior after reset
    

---

## 9 Deliverables

The following must be submitted:

- FSM RTL source file
    
- Testbench source file
    
- FSM state diagram
    
- Waveform evidence demonstrating correct behavior
    

---

## 10 Common Failure Modes (Read Carefully)

The following errors are frequently observed:

- Output asserted for multiple cycles
    
- Missing overlapping transitions
    
- Incorrect reset behavior
    
- Combinational loops in next-state logic
    
- State transitions based on incorrect inputs
    

These failures indicate misunderstanding of FSM fundamentals.

---

## 11 Summary

This lab establishes your ability to reason about **time, state, and control**.

A correctly implemented FSM demonstrates:

- Strong sequential reasoning
    
- Clean SystemVerilog discipline
    
- Confidence with waveform debugging
    

Do not proceed to later labs until this FSM is fully understood and verified.