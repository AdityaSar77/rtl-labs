# Accessing Your RTL Labs from Windows

## File Explorer Access

You can browse and edit your files directly from Windows:

**Path**: `\\wsl.localhost\Ubuntu\home\remysarkar\rtl-labs`

Simply paste this into the File Explorer address bar, or:
1. Open File Explorer
2. Type `\\wsl.localhost` in the address bar
3. Navigate to: `Ubuntu → home → remysarkar → rtl-labs`

You can:
- Edit `.sv` files with your favorite Windows editor (VSCode, Notepad++, etc.)
- Drag and drop files
- Create new labs

## Running Commands from Windows

### Option 1: WSL Terminal (Recommended)
```powershell
# Open WSL terminal directly in the project
wsl -d Ubuntu -- bash -c "cd /home/remysarkar/rtl-labs && bash"
```

Then use normal commands:
```bash
make lab1.sim
make lab1.wav
```

### Option 2: One-Shot Commands from PowerShell
```powershell
# Simulate lab1
wsl -d Ubuntu -- bash -c "cd /home/remysarkar/rtl-labs && make lab1.sim"

# View waveforms
wsl -d Ubuntu -- bash -c "cd /home/remysarkar/rtl-labs && make lab1.wav"
```

### Option 3: Create PowerShell Aliases (Optional)
Add to your PowerShell profile:
```powershell
function rtl-sim { wsl -d Ubuntu -- bash -c "cd /home/remysarkar/rtl-labs && make $args.sim" }
function rtl-wav { wsl -d Ubuntu -- bash -c "cd /home/remysarkar/rtl-labs && make $args.wav" }
```

Then use:
```powershell
rtl-sim lab1
rtl-wav lab1
```

## Recommended Editors

### VSCode (Highly Recommended)
1. Install "Remote - WSL" extension
2. Open VSCode
3. Press F1 → "WSL: Open Folder in WSL"
4. Navigate to `/home/remysarkar/rtl-labs`

**Recommended Extensions for SystemVerilog:**
- SystemVerilog - Language Support
- Verilog-HDL/SystemVerilog
- Verilator Linting

### Other Options
- **Notepad++**: Edit via `\\wsl.localhost\...` path
- **Sublime Text**: Can open WSL paths directly
- **Vim/Emacs**: In WSL terminal

## GTKWave Display

GTKWave will open in an X11 window. Make sure you have an X server installed:

**Recommended X Servers for Windows:**
- **VcXsrv** (free)
- **X410** (paid, Microsoft Store)
- **Xming** (free)

After installing, GTKWave should open automatically when you run `make labN.wav`.

## Quick Workflow

1. **Edit files** in Windows (VSCode, File Explorer, etc.)
2. **Run commands** in WSL terminal:
   ```bash
   cd /home/remysarkar/rtl-labs
   make lab1.sim
   make lab1.wav
   ```
3. **View results** in GTKWave (X11 window)

## Tips

- Keep a WSL terminal open while working
- Use VSCode's integrated terminal for seamless workflow
- Waveform files (`.vcd`) can be opened directly from Windows if you have GTKWave installed on Windows side
