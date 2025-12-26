# ✅ Setup Complete!

Your RTL/ASIC design environment is ready to use!

## 📁 Project Location

**WSL Path**: `/home/remysarkar/rtl-labs`  
**Windows Path**: `\\wsl.localhost\Ubuntu\home\remysarkar\rtl-labs`

## 🎯 Quick Start

### Test the Setup
```bash
cd /home/remysarkar/rtl-labs
make lab1.sim    # Run example simulation
make lab1.wav    # Open waveforms in GTKWave
```

## 📚 What's Included

### Working Example (Lab 1)
- ✅ `lab1/src/counter.sv` - 4-bit up counter (RTL)
- ✅ `lab1/tb/tb_counter.sv` - Complete testbench with waveforms
- ✅ Ready to simulate and view!

### Empty Labs (Lab 2-7)
- 📁 Ready for your exercises
- Same structure: `src/`, `tb/`, `sim/`
- Easily expandable (see README.md)

### Build System
- ✅ **Makefile** - Automated build and simulation
- ✅ Simple commands: `make labN.sim`, `make labN.wav`
- ✅ Automatic testbench detection

### Documentation
- 📖 **README.md** - Complete guide
- 📖 **QUICKSTART.md** - Quick reference
- 📖 **WINDOWS_ACCESS.md** - Windows integration guide
- 📖 **This file** - Setup summary

### Development Tools
- ✅ Verilator (compilation & simulation)
- ✅ GTKWave (waveform viewer)
- ✅ VSCode settings configured
- ✅ .gitignore for clean repos

## 🚀 Your First Lab

### Option 1: Try the Example
```bash
cd /home/remysarkar/rtl-labs
make lab1.sim
make lab1.wav
```

### Option 2: Create Your Own (Lab 2)
```bash
cd /home/remysarkar/rtl-labs

# 1. Create your design
cat > lab2/src/adder.sv << 'EOF'
module adder (
    input  logic [7:0] a,
    input  logic [7:0] b,
    output logic [8:0] sum
);
    assign sum = a + b;
endmodule
EOF

# 2. Create testbench
cat > lab2/tb/tb_adder.sv << 'EOF'
module tb_adder;
    logic [7:0] a, b;
    logic [8:0] sum;
    
    adder dut (.a(a), .b(b), .sum(sum));
    
    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_adder);
        
        a = 8'd10; b = 8'd20; #10;
        $display("10 + 20 = %d", sum);
        
        a = 8'd100; b = 8'd156; #10;
        $display("100 + 156 = %d (overflow: %d)", sum[7:0], sum[8]);
        
        $finish;
    end
endmodule
EOF

# 3. Run it!
make lab2.sim
make lab2.wav
```

## 💡 Pro Tips

### Use VS Code
```bash
# Open in VS Code with WSL integration
code /home/remysarkar/rtl-labs
```

### Create a Shortcut
Add to your `~/.bashrc`:
```bash
alias rtl='cd /home/remysarkar/rtl-labs'
```
Then just type `rtl` to navigate!

### Quick Commands Reference
| Command | Description |
|---------|-------------|
| `make labN.sim` | Compile & simulate |
| `make labN.wav` | Open GTKWave |
| `make labN.clean` | Clean lab artifacts |
| `make clean` | Clean all labs |
| `make list` | List all labs & files |
| `make help` | Show help |

## 📖 Next Steps

1. **Read QUICKSTART.md** for templates and examples
2. **Try lab1** to see a working example
3. **Create your first design** in lab2
4. **Check WINDOWS_ACCESS.md** for Windows integration

## 🐛 Troubleshooting

### Verilator or GTKWave not found?
```bash
sudo apt update
sudo apt install verilator gtkwave
```

### GTKWave won't open?
You need an X server for Windows:
- Install VcXsrv (free): https://sourceforge.net/projects/vcxsrv/
- Or X410 from Microsoft Store

### Need help?
Check the documentation:
- README.md - Full guide
- QUICKSTART.md - Quick reference
- WINDOWS_ACCESS.md - Windows tips

## 🎓 Learning Resources

### SystemVerilog
- ChipVerify: https://www.chipverify.com/systemverilog/systemverilog-tutorial
- ASIC World: http://www.asic-world.com/systemverilog/

### Verilator
- Manual: https://verilator.org/guide/latest/
- Examples: https://verilator.org/guide/latest/examples.html

### Digital Design
- Nand2Tetris: https://www.nand2tetris.org/
- HDLBits: https://hdlbits.01xz.net/

## ✨ You're All Set!

Start with:
```bash
cd /home/remysarkar/rtl-labs
make lab1.sim
```

Happy coding! 🚀
