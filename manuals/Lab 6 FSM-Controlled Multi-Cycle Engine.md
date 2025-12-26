**Lab Manual**

---

## Table of Contents

- [[#1 Requirements and Deadlines]]
    
- [[#2 Assignment]]
    
- [[#3 Behavioral Overview]]
    
- [[#4 Design Specification]]
    
- [[#5 Key Design Constraints]]
    
- [[#6 Task 1: Controller Design]]
    
- [[#7 Task 2: Integration with Datapath]]
    
- [[#8 Task 3: Testbench Development]]
    
- [[#9 Task 4: Verification and Validation]]
    
- [[#10 Deliverables]]
    
- [[#11 Common Failure Modes (Read Carefully)]]
    
- [[#12 Appendix A: Module Interfaces]]
    
- [[#13 Summary]]
    

---

## 1 Requirements and Deadlines

This lab introduces **explicit control sequencing** using a finite state machine to drive a datapath across multiple cycles.

You are expected to demonstrate:

- Clean separation of control and datapath
    
- Correct multi-cycle sequencing
    
- Correct handling of busy/done conditions
    
- Strong waveform-based debugging
    

This lab is a prerequisite for protocol-driven and multi-module systems.

### 1.1 Checkoffs

You should be prepared to demonstrate:

1. Correct sequencing of datapath operations
    
2. Correct control signal assertion per cycle
    
3. Correct busy and done signaling
    
4. Correct reset behavior mid-operation
    
5. A comprehensive testbench with waveform evidence
    

---

## 2 Assignment

The objective of this lab is to design and verify an **FSM-controlled multi-cycle engine**.

The engine must:

- Accept a start request
    
- Perform a sequence of datapath operations across multiple cycles
    
- Signal completion when finished
    

This lab emphasizes:

- FSM design discipline
    
- Temporal reasoning
    
- Control/datapath decoupling
    
- Debugging using waveforms
    

---

## 3 Behavioral Overview

This section describes **what the system must do**, not how it is implemented.

### 3.1 High-Level Operation

At a minimum, the engine must support the following sequence:

1. **Idle**
    
    - Wait for a start signal
        
2. **Operand Load**
    
    - Prepare datapath inputs
        
3. **Execute**
    
    - Perform one or more datapath operations
        
4. **Write-Back**
    
    - Store the result
        
5. **Done**
    
    - Assert completion
        
    - Return to idle
        

Each phase must occur in a **distinct clock cycle or set of cycles**.

---

### 3.2 Control Signaling Expectations

- Control signals must be asserted only in the states where they are valid
    
- Control outputs must be stable for the full cycle
    
- The datapath must not infer control behavior internally
    

The controller alone dictates _when_ things happen.

---

### 3.3 Busy and Completion Semantics

- A `busy` signal must indicate that the engine is active
    
- A `done` signal must assert when the operation completes
    
- `done` must not remain asserted indefinitely
    

The exact timing of these signals must be clearly defined and consistent.

---

## 4 Design Specification

Your design must adhere to the following specification.

### 4.1 Functional Requirements

- FSM-based controller
    
- Multi-cycle operation
    
- Explicit start input
    
- Busy and done outputs
    
- Integration with the Lab 6 datapath
    

### 4.2 Timing Requirements

- FSM transitions occur on the rising edge of the clock
    
- Control outputs are synchronous
    
- No combinational paths from datapath outputs to FSM state logic
    

---

## 5 Key Design Constraints

1. Controller logic must use `always_ff` for state
    
2. Output control signals must be driven by state
    
3. Datapath must remain combinationally unaware of control sequencing
    
4. No state transition may depend on datapath combinational outputs
    
5. Reset must return the system to a safe idle state
    

Violating these constraints leads to non-deterministic behavior.

---

## 6 Task 1: Controller Design

You are required to design an FSM that implements the required sequencing.

### 6.1 Controller Expectations

- Explicit state definitions
    
- Clear state-to-state transitions
    
- One-hot or binary encoding (designer’s choice)
    
- Outputs derived from state
    

You are encouraged to:

- Write the FSM on paper before coding
    
- Annotate which control signals assert in each state
    
- Reason about how reset affects in-flight operations
    

---

## 7 Task 2: Integration with Datapath

Integrate your controller with the datapath designed in Lab 6.

### 7.1 Integration Requirements

- Controller drives datapath control inputs
    
- Datapath provides status outputs only if required
    
- No datapath logic may infer sequencing
    

The datapath should behave as a passive executor.

---

## 8 Task 3: Testbench Development

A self-checking testbench must be developed to verify the multi-cycle engine.

### 8.1 Testbench Requirements

Your testbench must include:

- Clock and reset generation
    
- Start signal sequencing
    
- Monitoring of busy and done
    
- Automated checking of datapath results
    

### 8.2 Required Test Cases

At minimum, your testbench must verify:

- Single operation execution
    
- Back-to-back operations
    
- Start asserted while busy
    
- Reset asserted mid-operation
    
- Correct done pulse timing
    

Waveforms must be used to confirm:

- Correct state progression
    
- Correct control signal assertion
    
- Correct datapath updates
    

---

## 9 Task 4: Verification and Validation

Run simulations and validate correctness.

You should be able to:

- Explain each FSM state’s purpose
    
- Identify which cycle performs which action
    
- Diagnose incorrect sequencing using waveforms
    
- Explain behavior after reset or aborted operations
    

---

## 10 Deliverables

The following must be submitted:

- FSM controller RTL source file
    
- Integrated top-level RTL
    
- Testbench source file
    
- Waveform evidence demonstrating correct multi-cycle behavior
    

---

## 11 Common Failure Modes (Read Carefully)

The following errors are frequently observed:

- Control signals asserted in multiple states
    
- Done signal asserted for multiple cycles
    
- FSM transitions depending on datapath outputs
    
- Datapath performing unintended operations
    
- Reset leaving FSM in an unsafe state
    

These errors indicate weak control discipline.

---

## 12 Appendix A: Module Interfaces

### A.1 Controller Module Ports

|Port Name|Direction|Width|Description|
|---|---|---|---|
|clk|input|1|System clock|
|nRST|input|1|Active-low reset|
|start|input|1|Begin operation|
|busy|output|1|Engine active|
|done|output|1|Operation complete|

---

### A.2 Top-Level Engine Ports

|Port Name|Direction|Width|Description|
|---|---|---|---|
|clk|input|1|System clock|
|nRST|input|1|Active-low reset|
|start|input|1|Begin operation|
|result|output|N|Computation result|
|busy|output|1|Engine active|
|done|output|1|Operation complete|

---

## 13 Summary

This lab is the bridge between **isolated RTL blocks** and **coordinated hardware systems**.

A correct implementation demonstrates:

- Strong FSM discipline
    
- Clean control/datapath separation
    
- Confidence debugging multi-cycle behavior
    

Once this lab is solid, you are ready for **multi-module interaction**.