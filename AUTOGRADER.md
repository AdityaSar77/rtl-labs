# Autograder Guide

The autograder automatically tests your RTL designs against expected outputs, simulating a real course submission system.

## Quick Start

```bash
cd /home/remysarkar/rtl-labs
make lab1.grade
```

## How It Works

1. **Compiles** your design with a grading testbench
2. **Runs** the testbench and captures output
3. **Compares** output with expected results
4. **Reports** PASS/FAIL for each test case

## Setting Up Autograding for a Lab

### Step 1: Create Grading Testbench

Create `labN/tb/tb_grade.sv` - a testbench that outputs test results using `$display()`:

```systemverilog
module tb_grade;
    // Your signals and DUT instantiation
    
    initial begin
        $display("=== Test Suite Name ===");
        $display("");
        
        // Test Case 1
        $display("Test 1: Description");
        // ... test logic ...
        if (condition)
            $display("PASS: Test 1 passed");
        else
            $display("FAIL: Expected X, got Y");
        
        // More tests...
        
        $display("");
        $display("=== All Tests Complete ===");
        $finish;
    end
endmodule
```

**Important**: Module must be named `tb_grade`

### Step 2: Generate Expected Output

Run the testbench once to generate the expected output:

```bash
# Method 1: Run the grader once
make lab1.grade

# Copy the output shown
# Save it to lab1/expected_output.txt

# Method 2: Manual generation
cd /home/remysarkar/rtl-labs
bash scripts/autograder.sh lab1 > lab1/expected_output.txt 2>&1
# Edit lab1/expected_output.txt to keep only the test output lines
```

### Step 3: Save Expected Output

Create `labN/expected_output.txt` with the correct output:

```
=== Test Suite Name ===

Test 1: Description
PASS: Test 1 passed

Test 2: Another test
PASS: Test 2 passed

=== All Tests Complete ===
```

### Step 4: Run Autograder

```bash
make labN.grade
```

## Example: Lab1 Counter

Lab1 already has a complete autograding setup:

**Files:**
- `lab1/tb/tb_grade.sv` - Grading testbench
- `lab1/expected_output.txt` - Expected output

**Tests:**
1. Reset behavior
2. Disabled counter
3. Counting up
4. Overflow behavior
5. Disable mid-count
6. Re-enable counter

**Run it:**
```bash
make lab1.grade
```

## Output Format

### Passing Grade
```
======================================
  Autograder for lab1
======================================

Step 1: Compiling design and grading testbench...
✓ Compilation successful

Step 2: Running grading testbench...
✓ Simulation completed

Your output:
---
=== Counter Grading Tests ===
Test 1: Reset
PASS: Counter is 0 after reset
...
---

Step 3: Comparing output with expected...
✓ Output matches expected!

======================================
  ✓ ALL TESTS PASSED!
======================================
```

### Failing Grade
```
Step 3: Comparing output with expected...
✗ Output does not match expected

Expected output:
---
PASS: Test 1
---

Differences:
---
< PASS: Test 1
> FAIL: Test 1
---

======================================
  ✗ TESTS FAILED
======================================
```

## Best Practices

### 1. Use Clear Test Messages
```systemverilog
// Good
$display("PASS: Counter incremented from 0 to 1");

// Bad
$display("ok");
```

### 2. Test Edge Cases
- Reset behavior
- Boundary conditions
- Overflow/underflow
- Enable/disable logic

### 3. Use Consistent Format
```systemverilog
if (correct)
    $display("PASS: <description>");
else
    $display("FAIL: Expected %d, got %d", expected, actual);
```

### 4. Group Related Tests
```systemverilog
$display("=== Reset Tests ===");
// Multiple reset-related tests
$display("");

$display("=== Functional Tests ===");
// Multiple functional tests
```

## Debugging Failed Tests

### Check Your Output
```bash
# Run grader and save output
make lab1.grade 2>&1 | tee grade_output.txt

# View actual output
cat lab1/sim/actual_output.txt
```

### Compare Line by Line
```bash
# See differences
diff lab1/expected_output.txt lab1/sim/filtered_output.txt
```

### Check for Timing Issues
- Use `@(posedge clk)` to wait for clock edges
- Use `#delay` appropriately
- Ensure proper reset sequences

### Verify Logic
- Run `make lab1.sim` first
- Check waveforms with `make lab1.wav`
- Fix design issues before grading

## Creating Expected Output from Scratch

If you don't have expected output yet:

```bash
# 1. Write your grading testbench
vim lab2/tb/tb_grade.sv

# 2. Run it once (will fail without expected output)
make lab2.grade

# 3. If output looks correct, save it
# Copy the "Your output:" section to lab2/expected_output.txt

# 4. Clean it up
vim lab2/expected_output.txt
# Remove any Verilator warnings/messages
# Keep only $display() output

# 5. Test again
make lab2.grade
```

## Advanced: Custom Test Cases

You can create multiple expected output files:

```bash
# Create test variants
lab2/expected_output_basic.txt
lab2/expected_output_advanced.txt

# Modify autograder call to use specific file
bash scripts/autograder.sh lab2 lab2/expected_output_advanced.txt
```

## Workflow

```
┌─────────────────────────────────────┐
│ 1. Write RTL Design                 │
│    lab2/src/design.sv               │
└─────────────┬───────────────────────┘
              │
┌─────────────▼───────────────────────┐
│ 2. Write Regular Testbench          │
│    lab2/tb/tb_design.sv             │
│    make lab2.sim && make lab2.wav   │
└─────────────┬───────────────────────┘
              │
┌─────────────▼───────────────────────┐
│ 3. Debug Until Working              │
│    Fix issues, verify waveforms     │
└─────────────┬───────────────────────┘
              │
┌─────────────▼───────────────────────┐
│ 4. Create Grading Testbench         │
│    lab2/tb/tb_grade.sv              │
│    Add comprehensive test cases     │
└─────────────┬───────────────────────┘
              │
┌─────────────▼───────────────────────┐
│ 5. Generate Expected Output         │
│    make lab2.grade                  │
│    Save output to expected_output.txt│
└─────────────┬───────────────────────┘
              │
┌─────────────▼───────────────────────┐
│ 6. Submit/Grade                     │
│    make lab2.grade                  │
│    ✓ ALL TESTS PASSED!              │
└─────────────────────────────────────┘
```

## Tips

- **Start simple**: Begin with basic tests, add complexity gradually
- **Test incrementally**: Don't wait until the end to test
- **Use assertions**: SystemVerilog assertions can complement $display tests
- **Document tests**: Comment what each test verifies
- **Version control**: Track expected outputs in git

## Makefile Commands Summary

```bash
make labN.sim    # Regular simulation (development)
make labN.wav    # View waveforms (debugging)
make labN.grade  # Run autograder (submission)
make labN.clean  # Clean up
```

## Troubleshooting

### "No grading testbench found"
Create `labN/tb/tb_grade.sv`

### "No expected output file found"
Create `labN/expected_output.txt`

### "Output does not match"
Compare actual vs expected, check timing and logic

### "Compilation failed"
Fix syntax errors in design or grading testbench

### "Simulation failed"
Check for runtime errors, infinite loops, missing $finish

## Real-World Analogy

This autograder simulates what happens in actual courses/interviews:

1. You submit your code
2. It's tested against hidden test cases
3. You get PASS/FAIL feedback
4. Points are awarded based on tests passed

Use this to practice for academic submissions and technical interviews!
