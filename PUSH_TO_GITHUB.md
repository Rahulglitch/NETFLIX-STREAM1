# Push this project to GitHub (NETFLIX-STREAM)

**Repo:** https://github.com/Rahulglitch/NETFLIX-STREAM.git

---

## Fix: "Author identity unknown" / commit failed

If you saw **"Please tell me who you are"** or **"fatal: unable to auto-detect email address"**, Git didn’t have your name and email for commits.

- **Quick fix:** In the project folder run `.\fix-git-identity.ps1` once, then run your git commands (or use Option A/B below; they set identity too).

---

## Option A: Run the script (easiest)

1. **Install Git** if needed: https://git-scm.com/download/win (restart terminal after install).
2. In PowerShell, run:
   ```powershell
   cd "c:\Users\rahul\OneDrive\Desktop\netflix project"
   .\push-to-github.ps1
   ```
3. If push asks for credentials, use your **GitHub username** and a **Personal Access Token** (not your password). Create one: https://github.com/settings/tokens

---

## Option B: Run commands manually

1. **Install Git**: https://git-scm.com/download/win (restart terminal after install).

2. Open PowerShell in the project folder (or Cursor terminal: **Ctrl + `**). Copy and paste this **entire block**:

```powershell
cd "c:\Users\rahul\OneDrive\Desktop\netflix project"
git config user.email "Rahulglitch@users.noreply.github.com"
git config user.name "Rahulglitch"
git add .
git commit -m "Initial commit: Netflix-style movie app with React, Vite, Tailwind, OMDb"
git branch -M main
git push -u origin main
```

If Git says "remote origin already exists", run first: `git remote set-url origin https://github.com/Rahulglitch/NETFLIX-STREAM.git`

**When push asks for credentials:** Username = `Rahulglitch`, Password = your [Personal Access Token](https://github.com/settings/tokens) (not your GitHub password).
