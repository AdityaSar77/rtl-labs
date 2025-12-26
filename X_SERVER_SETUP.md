# Setting Up X Server for GTKWave

GTKWave is a graphical application that needs an X server to display on Windows.

## Quick Setup (Recommended: VcXsrv)

### 1. Download and Install VcXsrv
- Download: https://sourceforge.net/projects/vcxsrv/
- Run the installer
- Use default settings

### 2. Start XLaunch
1. Search for "XLaunch" in Windows Start menu
2. Choose settings:
   - **Display settings**: Multiple windows
   - **Client startup**: Start no client
   - **Extra settings**: 
     - ✅ Check "Disable access control"
     - ✅ Check "Native opengl"
3. Click "Finish"

### 3. Configure WSL
Add to your `~/.bashrc`:
```bash
export DISPLAY=$(cat /etc/resolv.conf | grep nameserver | awk '{print $2}'):0
```

Apply it:
```bash
source ~/.bashrc
```

### 4. Test It!
```bash
cd /home/remysarkar/rtl-labs
make lab1.wav
```

GTKWave should now open!

## Alternative: X410 (Microsoft Store)

If you prefer a paid option:
1. Install X410 from Microsoft Store ($10)
2. Launch X410 (runs in system tray)
3. Add to `~/.bashrc`:
   ```bash
   export DISPLAY=$(cat /etc/resolv.conf | grep nameserver | awk '{print $2}'):0
   ```
4. Run: `source ~/.bashrc`
5. Test: `make lab1.wav`

## Alternative: WSLg (Windows 11 with WSL 2.0+)

If you're on Windows 11 with recent WSL:
- WSLg includes built-in graphics support
- GTKWave should work automatically
- No X server needed!

To check if you have WSLg:
```bash
echo $WAYLAND_DISPLAY
```
If it shows something, you have WSLg!

## Viewing VCD Without GTKWave

If you can't get GTKWave working, you can:

### Option 1: Install GTKWave on Windows
1. Download from: http://gtkwave.sourceforge.net/
2. Install on Windows
3. Open File Explorer: `\\wsl.localhost\Ubuntu\home\remysarkar\rtl-labs\lab1\sim\waveform.vcd`
4. Right-click → Open with GTKWave

### Option 2: Use VS Code Extension
1. Install "WaveTrace" extension in VS Code
2. Open VCD files directly in VS Code
3. Less features than GTKWave but works

### Option 3: Copy VCD to Windows
```bash
# From WSL
cp lab1/sim/waveform.vcd /mnt/c/Users/remys/Desktop/
```
Then open with any waveform viewer on Windows.

## Troubleshooting

### "Cannot open display" error
- Make sure X server is running (check system tray)
- Check `$DISPLAY` is set: `echo $DISPLAY`
- Try: `export DISPLAY=:0` then `make lab1.wav`

### GTKWave opens but is blank
- The VCD file is being read
- Use File → Reload Waveform
- Or: Select signals from the left panel and add them to the waveform view

### Firewall blocking
- Windows Firewall might block X server
- Allow VcXsrv/X410 through firewall when prompted

### Still not working?
Use the Windows GTKWave option (Option 1 above) - it's the most reliable!

## Quick Commands

```bash
# Test X server connection
xclock
# (Should open a clock window)

# Or test with xeyes
xeyes
# (Should open eyes that follow your mouse)

# Open GTKWave
cd /home/remysarkar/rtl-labs
make lab1.wav
```

## Permanent Setup (VcXsrv Auto-start)

1. Create shortcut to `C:\Program Files\VcXsrv\vcxsrv.exe`
2. Edit shortcut properties, add arguments:
   ```
   :0 -ac -terminate -lesspointer -multiwindow -clipboard -wgl
   ```
3. Move shortcut to: `%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup`
4. VcXsrv will now start automatically with Windows!

## My Recommendation

**Easiest path**: Install GTKWave on Windows (Option 1) and open VCD files directly from File Explorer. This avoids X server complexity entirely!

**Best integrated experience**: VcXsrv with auto-start (see above)

**Windows 11 users**: Check if WSLg is already working - it might just work!
