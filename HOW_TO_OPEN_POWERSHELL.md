# How to Open PowerShell

## Method 1: From File Explorer (Easiest)

1. Open **File Explorer** (Windows key + E)
2. Navigate to: `C:\Users\rahul\OneDrive\Desktop\netflix project`
3. Click in the **address bar** at the top
4. Type: `powershell` and press **Enter**
   - OR right-click in the folder → **"Open in Terminal"** (Windows 11)
   - OR right-click → **"Open PowerShell window here"** (Windows 10)

## Method 2: From Start Menu

1. Press **Windows key**
2. Type: `powershell`
3. Click **"Windows PowerShell"** or **"PowerShell"**
4. Then type:
   ```powershell
   cd "c:\Users\rahul\OneDrive\Desktop\netflix project"
   ```

## Method 3: From Cursor/VS Code

1. Press **`Ctrl + ~`** (or go to **View → Terminal**)
2. Terminal opens at the bottom
3. If it shows "Command Prompt" or "Git Bash", click the **dropdown** next to the `+` button
4. Select **"PowerShell"**

## Method 4: Run Dialog

1. Press **Windows + R**
2. Type: `powershell`
3. Press **Enter**
4. Then type:
   ```powershell
   cd "c:\Users\rahul\OneDrive\Desktop\netflix project"
   ```

---

## Verify You're in the Right Folder

Once PowerShell is open, type:
```powershell
pwd
```

It should show: `C:\Users\rahul\OneDrive\Desktop\netflix project`

Then you can run the git commands!
