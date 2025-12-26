# Quick Reference Guide

## Directory Structure
```
lab1/
├── src/          # Your RTL design files (.sv)
├── tb/           # Your testbench files (.sv)
└── sim/          # Auto-generated simulation files
    ├── obj_dir/  # Verilator build artifacts
    └── *.vcd     # Waveform files
```

## Essential Commands

```bash
# Navigate to project
cd /home/remysarkar/rtl-labs

# Simulate lab
make lab1.sim

# View waveforms  
make lab1.wav

# Clean up
make lab1.clean

# Help
make help
```

## Writing Testbenches

### Minimum Requirements
1. **Module name must start with `tb_`**
   ```systemverilog
   module tb_my_design;  // ✓ Good
   module testbench;     // ✗ Bad - won't be found
   ```

2. **Include waveform generation**
   ```systemverilog
   initial begin
       $dumpfile("waveform.vcd");
       $dumpvars(0, tb_my_design);
       // ... your test code ...
       $finish;
   end
   ```

3. **Call $finish to end simulation**

### Clock Generation Template
```systemverilog
initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10ns period = 100MHz
end
```

### Reset Sequence Template
```systemverilog
initial begin
    rst_n = 0;
    #20 rst_n = 1;  // Hold reset for 20ns
    // Start tests after reset
end
```

## Common Verilator Warnings

### SYNCASYNCNET
**Problem**: Signal used in both sync and async blocks  
**Solution**: Use separate signals for async reset conditions, or add `/*verilator lint_off SYNCASYNCNET*/` if intentional

### UNUSED
**Problem**: Declared signal not used  
**Solution**: Remove unused signals or use them in your logic

### UNOPTFLAT
**Problem**: Circular logic detected  
**Solution**: Review your combinational logic for circular dependencies

## Workflow

1. **Write RTL** → `vim lab1/src/my_module.sv`
2. **Write testbench** → `vim lab1/tb/tb_my_module.sv`
3. **Simulate** → `make lab1.sim`
4. **Fix errors** → repeat step 3 until clean
5. **View waves** → `make lab1.wav`
6. **Debug & iterate**

## GTKWave Tips

- **Add signals**: Select signal → Right-click → Insert
- **Zoom**: Ctrl+Scroll or toolbar buttons
- **Measure time**: Click to place cursor, Shift+Click for second cursor
- **Save layout**: File → Write Save File
- **Load layout**: File → Read Save File

## Adding More Labs

```bash
# Create new lab directory
mkdir -p lab8/{src,tb,sim}

# Edit Makefile line 14
LABS = 1 2 3 4 5 6 7 8

# Add your files
vim lab8/src/design.sv
vim lab8/tb/tb_design.sv

# Run it
make lab8.sim
```

## Troubleshooting

**No VCD file?**
- Check for `$dumpfile()` and `$dumpvars()` in testbench
- Make sure simulation reaches `$finish`

**Module not found?**
- Testbench module name must start with `tb_`
- Check for typos in module declaration

**Simulation hangs?**
- Missing `$finish` statement
- Infinite loop in logic
- Forgot to toggle clock

## Example: Full Counter Testbench

See `lab1/src/counter.sv` and `lab1/tb/tb_counter.sv` for a complete working example.

```bash
make lab1.sim
make lab1.wav
```
