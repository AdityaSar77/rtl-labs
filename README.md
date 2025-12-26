# RTL Labs - SystemVerilog Learning Environment

This is a structured environment for learning RTL/ASIC design with SystemVerilog, using Verilator for simulation and GTKWave for waveform viewing.

## Directory Structure

```
rtl-labs/
├── Makefile              # Main makefile for all labs
├── lab1/
│   ├── src/              # RTL source files (.sv)
│   ├── tb/               # Testbench files (.sv)
│   └── sim/              # Simulation outputs (auto-generated)
├── lab2/
│   ├── src/
│   ├── tb/
│   └── sim/
└── ... (lab3-7)
```

## Prerequisites

The following tools are already installed in your WSL environment:
- Verilator (for simulation)
- GTKWave (for waveform viewing)

## Quick Start

### 1. Navigate to the project directory
```bash
cd /home/remysarkar/rtl-labs
```

### 2. Run a simulation
```bash
make lab1.sim
```

This will:
- Compile your RTL code and testbench
- Run the simulation
- Generate a VCD waveform file

### 3. View waveforms
```bash
make lab1.wav
```

This opens GTKWave with your simulation waveforms.

## Makefile Commands

### Per-Lab Commands
- `make labN.sim` - Compile and simulate labN (checks for errors/warnings)
- `make labN.wav` - Open GTKWave to view labN waveforms
- `make labN.grade` - Run autograder to test your design
- `make labN.clean` - Clean simulation files for labN

### Global Commands
- `make help` - Show available commands
- `make list` - List all labs and file counts
- `make clean` - Clean all simulation files

## Writing Your Labs

### RTL Source Files
Place your SystemVerilog design files in `labN/src/`:
```systemverilog
// labN/src/my_module.sv
module my_module (
    input  logic       clk,
    input  logic       rst_n,
    // your ports here
);
    // your RTL code here
endmodule
```

### Testbench Files
Place your testbench files in `labN/tb/`:
```systemverilog
// labN/tb/tb_my_module.sv
module tb_my_module;
    // Testbench signals
    logic clk;
    logic rst_n;

    // Instantiate DUT
    my_module dut (
        .clk(clk),
        .rst_n(rst_n)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test stimulus
    initial begin
        // IMPORTANT: Add these for waveform generation
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_my_module);

        // Your test code here
        rst_n = 0;
        #20 rst_n = 1;
        
        // Run your tests
        #1000;
        
        $finish;
    end
endmodule
```

**Important**: Your testbench module name must start with `tb_` for Verilator to find it correctly.

## Example: Lab1

Lab1 contains a working example:
- `lab1/src/counter.sv` - A simple 4-bit up counter
- `lab1/tb/tb_counter.sv` - Testbench with waveform generation

Try it out:
```bash
make lab1.sim    # Run simulation
make lab1.wav    # View waveforms
make lab1.grade  # Test with autograder
```

## Adding More Labs

To add lab8, lab9, etc.:
1. Edit the Makefile, line 14: `LABS = 1 2 3 4 5 6 7 8 9`
2. Create directories: `mkdir -p lab8/{src,tb,sim}`
3. Add your RTL and testbench files
4. Run `make lab8.sim`

## Tips

### Viewing Specific Signals in GTKWave
- Use `$dumpvars(0, tb_module_name)` to dump all signals
- Use `$dumpvars(1, tb_module_name)` to dump only top-level signals
- Use `$dumpvars(2, tb_module_name.submodule)` to dump specific modules

### Verilator Warnings
Verilator is strict and will warn about:
- Uninitialized variables
- Unused signals
- Synthesis issues

Pay attention to these warnings to write better RTL!

### Common Issues
1. **No VCD file generated**: Make sure your testbench includes `$dumpfile()` and `$dumpvars()`
2. **Simulation doesn't finish**: Make sure you call `$finish` in your testbench
3. **Can't find module**: Check that your testbench module name starts with `tb_`

## Autograder

The autograder automatically tests your designs against expected outputs:

```bash
make lab1.grade  # Run autograder for lab1
```

This will:
- Compile your design with a grading testbench
- Run comprehensive tests
- Compare output with expected results
- Show PASS/FAIL for each test

**See AUTOGRADER.md for complete documentation on:**
- Creating grading testbenches
- Setting up expected outputs
- Debugging failed tests
- Best practices

## Workflow Example

```bash
# 1. Write your RTL code
vim lab2/src/my_design.sv

# 2. Write your testbench
vim lab2/tb/tb_my_design.sv

# 3. Simulate
make lab2.sim

# 4. If there are errors, fix them and re-run
# If successful, view waveforms
make lab2.wav

# 5. When ready, test with autograder
make lab2.grade

# 6. Iterate on your design
# 7. Clean up when done
make lab2.clean
```

## Resources

- [SystemVerilog Tutorial](https://www.chipverify.com/systemverilog/systemverilog-tutorial)
- [Verilator Manual](https://verilator.org/guide/latest/)
- [GTKWave Documentation](http://gtkwave.sourceforge.net/gtkwave.pdf)

Happy RTL design! 🚀
