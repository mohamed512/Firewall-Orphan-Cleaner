# 🔐 Instructions for Pushing Firewall Orphan Cleaner v1.1.0 to GitHub

## 📋 Prerequisites

You need **Windows 10/11** with **PowerShell 5.1+** or **PowerShell 7+**

---

## 🚀 Method 1: Automatic Push (Recommended)

### Step 1: Install GitHub CLI

**Option A - Using the batch file (Easiest):**

1. Double-click `INSTALL_GITHUB_CLI.bat` in `X:\Firewall-Orphan-Cleaner`
2. Follow the installation wizard
3. Restart PowerShell when prompted

**Option B - Manual installation:**

1. Download GitHub CLI: https://github.com/cli/cli#installation
2. Run the installer and choose default settings
3. Add to PATH if not automatic

### Step 2: Authenticate with GitHub

Open a **NEW** PowerShell window and run:

```powershell
gh auth login
```

Choose one of these options:
- **Continue with browser** (Recommended for first-time)
- **Login with a token, key, or password** (If you have a PAT)

Follow the prompts to authenticate.

### Step 3: Push Changes

```powershell
cd "X:\Firewall-Orphan-Cleaner"
powershell -ExecutionPolicy Bypass -File ".\PushToGitHub.ps1"
```

The script will automatically:
- ✅ Install GitHub CLI if needed
- ✅ Authenticate with GitHub
- ✅ Add and commit changes
- ✅ Push to `main` branch
- ✅ Push the `v1.1.0` tag

---

## 🖱️ Method 2: Manual Upload via Browser (Easiest)

If you prefer not to use Git CLI, you can upload manually:

### Step 1: Open GitHub Releases Page

Open your browser and go to:
```
https://github.com/mohamed512/Firewall-Orphan-Cleaner/releases/new
```

### Step 2: Create New Release

Fill in the following:

**Tag version:**
```
v1.1.0
```

**Title:**
```
Firewall Orphan Cleaner v1.1.0 - High-DPI & RTL Support
```

**Description:**
Copy the content from `RELEASE-BRIEF.md` or `RELEASE-NOTES.md`

### Step 3: Upload Files

Click "Choose files" and upload:

- ✅ `FirewallOrphanCleaner.exe` (51.5 KB) - **Main executable**
- ✅ `FirewallOrphanCleaner-GUI.ps1` (18.7 KB) - Source code
- ✅ `CHANGELOG.md` (8.1 KB) - Detailed changelog
- ✅ `CHECKSUMS.md` (0.5 KB) - SHA256 verification
- ✅ `README.md` (8.8 KB) - Quick start guide
- ✅ `USER-GUIDE.md` (12.6 KB) - Comprehensive user manual
- ✅ `TROUBLESHOOTING.md` (12.3 KB) - Problem-solving guide
- ✅ `RELEASE-BRIEF.md` (1.9 KB) - Release summary

### Step 4: Publish

Click **"Publish release"** when done.

---

## 📝 Verification

After pushing, verify the release:

1. Visit: https://github.com/mohamed512/Firewall-Orphan-Cleaner/releases
2. You should see `v1.1.0` in the list
3. Download and test the executable

---

## 🔍 Troubleshooting

### Issue: "gh: command not found"
**Solution:** 
- Make sure GitHub CLI is installed
- Restart PowerShell after installation
- Check PATH: `echo $env:PATH`

### Issue: "Authentication failed"
**Solution:**
- Run `gh auth logout` first
- Then run `gh auth login` again
- Check your internet connection

### Issue: "Permission denied"
**Solution:**
- Make sure you're logged into GitHub Desktop or browser
- Verify you have push permissions to the repository

---

## 📞 Support

If you encounter any issues:
1. Check `TROUBLESHOOTING.md` for common problems
2. Visit the GitHub Issues page: https://github.com/mohamed512/Firewall-Orphan-Cleaner/issues

---

**Last Updated:** December 27, 2026  
**Version:** v1.1.0