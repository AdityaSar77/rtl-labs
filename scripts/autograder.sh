#!/bin/bash
# Autograder for RTL Labs
# Compiles and runs grading testbench, then compares output

set -e

LAB=$1
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
LAB_DIR="$PROJECT_DIR/$LAB"

if [ -z "$LAB" ]; then
    echo "Usage: $0 <lab_name>"
    echo "Example: $0 lab1"
    exit 1
fi

if [ ! -d "$LAB_DIR" ]; then
    echo "Error: Lab directory '$LAB_DIR' not found"
    exit 1
fi

echo "======================================"
echo "  Autograder for $LAB"
echo "======================================"
echo

# Check if grading testbench exists
if [ ! -f "$LAB_DIR/tb/tb_grade.sv" ]; then
    echo "Error: No grading testbench found at $LAB_DIR/tb/tb_grade.sv"
    echo
    echo "To create a grading testbench, copy your working testbench:"
    echo "  cp $LAB_DIR/tb/tb_*.sv $LAB_DIR/tb/tb_grade.sv"
    echo
    echo "Then modify it to use \$display() for outputs that will be graded."
    exit 1
fi

# Check if expected output exists
if [ ! -f "$LAB_DIR/expected_output.txt" ]; then
    echo "Warning: No expected output file found at $LAB_DIR/expected_output.txt"
    echo "The grading testbench will run, but output won't be compared."
    echo
    COMPARE_OUTPUT=false
else
    COMPARE_OUTPUT=true
fi

echo "Step 1: Compiling design and grading testbench..."
echo "---"

# Clean previous build
rm -rf "$LAB_DIR/sim/grade_obj_dir" 2>/dev/null || true

# Find all source files
SRC_FILES=$(find "$LAB_DIR/src" -name "*.sv" 2>/dev/null)
if [ -z "$SRC_FILES" ]; then
    echo "Error: No source files found in $LAB_DIR/src"
    exit 1
fi

# Compile with Verilator
verilator --binary --timing -Wall -Wno-fatal \
    --top tb_grade \
    -Mdir "$LAB_DIR/sim/grade_obj_dir" \
    $SRC_FILES \
    "$LAB_DIR/tb/tb_grade.sv"

if [ $? -ne 0 ]; then
    echo
    echo "Compilation failed!"
    exit 1
fi

echo "✓ Compilation successful"
echo

echo "Step 2: Running grading testbench..."
echo "---"

# Run the simulation and capture output
cd "$LAB_DIR/sim"
./grade_obj_dir/Vtb_grade > actual_output.txt 2>&1

if [ $? -ne 0 ]; then
    echo
    echo "Simulation failed!"
    cat actual_output.txt
    exit 1
fi

echo "✓ Simulation completed"
echo

# Display the output
echo "Your output:"
echo "---"
cat actual_output.txt
echo "---"
echo

if [ "$COMPARE_OUTPUT" = true ]; then
    echo "Step 3: Comparing output with expected..."
    echo "---"
    
    # Filter out Verilator messages and timing info, keep only $display output
    grep -v "^%" actual_output.txt | grep -v "^-" > filtered_output.txt || true
    
    # Compare with expected output
    if diff -w -B "$LAB_DIR/expected_output.txt" filtered_output.txt > diff_output.txt 2>&1; then
        echo "✓ Output matches expected!"
        echo
        echo "======================================"
        echo "  ✓ ALL TESTS PASSED!"
        echo "======================================"
        rm -f diff_output.txt filtered_output.txt
        exit 0
    else
        echo "✗ Output does not match expected"
        echo
        echo "Expected output:"
        echo "---"
        cat "$LAB_DIR/expected_output.txt"
        echo "---"
        echo
        echo "Differences:"
        echo "---"
        cat diff_output.txt
        echo "---"
        echo
        echo "======================================"
        echo "  ✗ TESTS FAILED"
        echo "======================================"
        rm -f diff_output.txt filtered_output.txt
        exit 1
    fi
else
    echo "Step 3: Skipped (no expected output to compare)"
    echo
    echo "To enable autograding, create $LAB_DIR/expected_output.txt"
    echo "with the expected output from your testbench."
    echo
    echo "======================================"
    echo "  Grading testbench ran successfully"
    echo "======================================"
fi
