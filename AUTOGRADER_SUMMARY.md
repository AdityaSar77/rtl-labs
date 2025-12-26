# ✅ Autograder Setup Complete!

Your RTL labs now include a full autograding system for automatic testing and grading.

## 🎯 Quick Test

```bash
cd /home/remysarkar/rtl-labs
make lab1.grade
```

## 📁 What Was Added

### New Files
- ✅ `scripts/autograder.sh` - Autograder script
- ✅ `lab1/tb/tb_grade.sv` - Example grading testbench
- ✅ `lab1/expected_output.txt` - Expected test output
- ✅ `AUTOGRADER.md` - Complete documentation

### Updated Files
- ✅ `Makefile` - Added `make labN.grade` command
- ✅ `README.md` - Added autograder section
- ✅ `.gitignore` - Excludes grading artifacts

## 🚀 How to Use

### For Lab 1 (Example)
```bash
make lab1.grade
```

Output:
```
======================================
  Autograder for lab1
======================================

Step 1: Compiling...
✓ Compilation successful

Step 2: Running tests...
✓ Simulation completed

Step 3: Comparing output...
✓ Output matches expected!

======================================
  ✓ ALL TESTS PASSED!
======================================
```

### For Your Own Labs

**1. Develop your design:**
```bash
# Write RTL
vim lab2/src/adder.sv

# Write development testbench
vim lab2/tb/tb_adder.sv

# Test and debug
make lab2.sim
make lab2.wav
```

**2. Create grading testbench:**
```bash
# Copy your working testbench as starting point
cp lab2/tb/tb_adder.sv lab2/tb/tb_grade.sv

# Edit it to use $display() for test results
vim lab2/tb/tb_grade.sv
```

Example grading testbench structure:
```systemverilog
module tb_grade;
    // ... setup and DUT instantiation ...
    
    initial begin
        $display("=== Adder Tests ===");
        
        // Test 1
        $display("Test 1: Basic addition");
        a = 5; b = 3; #10;
        if (sum == 8)
            $display("PASS: 5 + 3 = 8");
        else
            $display("FAIL: Expected 8, got %d", sum);
        
        // More tests...
        
        $display("=== All Tests Complete ===");
        $finish;
    end
endmodule
```

**3. Generate expected output:**
```bash
# Run once to see output
make lab2.grade

# Copy the "Your output:" section to expected_output.txt
vim lab2/expected_output.txt
# Paste and clean up the output
```

**4. Grade your design:**
```bash
make lab2.grade
```

## 📊 Lab 1 Example

Lab1 demonstrates a complete autograding setup:

**Grading testbench** (`lab1/tb/tb_grade.sv`):
- Test 1: Reset behavior
- Test 2: Disabled counter
- Test 3: Counting up
- Test 4: Overflow behavior
- Test 5: Disable mid-count
- Test 6: Re-enable counter

**All tests pass:**
```bash
$ make lab1.grade
✓ ALL TESTS PASSED!
```

## 🛠️ Commands Summary

```bash
# Development cycle
make labN.sim    # Simulate with your testbench
make labN.wav    # View waveforms
make labN.grade  # Run autograder

# Makefile support
make help        # See all commands
make list        # List labs and files
make labN.clean  # Clean up
```

## 📖 Documentation

- **AUTOGRADER.md** - Complete guide with:
  - Detailed setup instructions
  - Best practices
  - Troubleshooting
  - Advanced features
  
- **README.md** - Updated with autograder section

- **QUICKSTART.md** - Quick reference (updated for grading)

## 💡 Key Features

✅ **Automatic compilation** - Compiles design + grading testbench  
✅ **Test execution** - Runs comprehensive tests  
✅ **Output comparison** - Compares with expected results  
✅ **Clear reporting** - Shows PASS/FAIL for each test  
✅ **Detailed diffs** - Shows exact differences if tests fail  
✅ **Separate build dir** - Doesn't interfere with regular simulation  

## 🎓 Use Cases

### 1. Self-Learning
- Set your own test cases
- Grade yourself before moving to next lab
- Track progress objectively

### 2. Course Preparation
- Practice for academic submissions
- Understand automated grading systems
- Build confidence with testing

### 3. Interview Prep
- Simulate real technical assessments
- Practice with time constraints
- Verify correctness before submission

## ⚡ Quick Example: Create Lab 2 with Autograding

```bash
# 1. Design (8-bit adder)
cat > lab2/src/adder.sv << 'EOF'
module adder (
    input  logic [7:0] a, b,
    output logic [8:0] sum
);
    assign sum = a + b;
endmodule
EOF

# 2. Grading testbench
cat > lab2/tb/tb_grade.sv << 'EOF'
module tb_grade;
    logic [7:0] a, b;
    logic [8:0] sum;
    
    adder dut (.a(a), .b(b), .sum(sum));
    
    initial begin
        $display("=== Adder Tests ===");
        
        a = 5; b = 3; #10;
        if (sum == 8)
            $display("PASS: 5+3=8");
        else
            $display("FAIL: Expected 8, got %d", sum);
        
        a = 255; b = 1; #10;
        if (sum == 256)
            $display("PASS: Overflow handled");
        else
            $display("FAIL: Expected 256, got %d", sum);
        
        $display("=== Tests Complete ===");
        $finish;
    end
endmodule
EOF

# 3. Expected output
cat > lab2/expected_output.txt << 'EOF'
=== Adder Tests ===
PASS: 5+3=8
PASS: Overflow handled
=== Tests Complete ===
EOF

# 4. Grade it!
make lab2.grade
```

## 🎉 You're Ready!

The autograder system is fully functional. Start with lab1 to see it in action, then create your own graded labs!

```bash
cd /home/remysarkar/rtl-labs
make lab1.grade
```

Happy coding and testing! 🚀
