# Transfer Project to New PC - Visual Guide

## 🎯 Goal
Move your Family Health Hub project from one PC to another and get it running.

---

## 📦 What You Need

### On Current PC:
- Project folder: `C:\Users\91630\OneDrive\Desktop\project AWS\family-health-hub`
- USB drive or cloud storage (OneDrive, Google Drive)

### On New PC:
- Node.js installed (https://nodejs.org/)
- Code editor (VS Code recommended)

---

## 🚀 Transfer Methods

### Method A: USB Drive (Fastest)
1. Copy entire project folder to USB drive
2. Plug USB into new PC
3. Copy folder from USB to new PC

### Method B: OneDrive (Easiest)
1. Your project is already in OneDrive!
2. On new PC, sign in to OneDrive
3. Wait for sync to complete
4. Project will be at same location

### Method C: Cloud Storage
1. Upload project folder to Google Drive/Dropbox
2. Download on new PC
3. Extract to desired location

### Method D: Git (For Developers)
1. Push to GitHub/GitLab
2. Clone on new PC
3. Most professional method

---

## 📝 Step-by-Step Setup on New PC

### Step 1: Install Node.js ⚡
```
1. Go to https://nodejs.org/
2. Download LTS version (recommended)
3. Run installer
4. Click "Next" through all steps
5. Restart computer if prompted
```

**Verify installation:**
- Open Command Prompt
- Type: `node --version`
- Should show: v18.x.x or higher

### Step 2: Copy Project Folder 📁
```
1. Copy project folder to new PC
2. Place it anywhere (Desktop, Documents, etc.)
3. Example: C:\Users\YourName\Desktop\family-health-hub
```

### Step 3: Open Terminal 💻
```
1. Open project folder in File Explorer
2. Click in address bar
3. Type "cmd" and press Enter
   OR
1. Right-click in folder
2. Select "Open in Terminal" or "Open Command Prompt here"
```

### Step 4: Install Dependencies 📦
```
Type this command and press Enter:
npm install

What happens:
- Downloads all required packages
- Creates node_modules folder
- Takes 2-5 minutes
- Shows progress bar
```

**Wait for completion message:**
```
added 1234 packages in 2m
```

### Step 5: Create .env File 🔐
```
Option A - Using Notepad:
1. Open Notepad
2. Type: VITE_S3_BASE_URL=https://familyhealth1.s3.us-east-1.amazonaws.com
3. Save as ".env" (with quotes) in project root
4. Change "Save as type" to "All Files"

Option B - Using Command:
Type in terminal:
echo VITE_S3_BASE_URL=https://familyhealth1.s3.us-east-1.amazonaws.com > .env
```

### Step 6: Run the Project 🚀
```
Type this command and press Enter:
npm run dev

What happens:
- Starts development server
- Shows: "Local: http://localhost:5173"
- Browser opens automatically
- App loads with all data
```

### Step 7: Verify It Works ✅
```
Check these pages:
1. Homepage - Should show service cards
2. Hospitals - Should show 7 hospitals per city
3. Blood Banks - Should show 5 blood banks per city
4. Scan Centers - Should show 5 scan centers per city
5. Pharmacies - Should show 5-6 pharmacies per city
6. Book Appointment - Form should work
```

---

## 🎬 Quick Start (Using Batch File)

### Easiest Method:
```
1. Copy project folder to new PC
2. Double-click "setup-new-pc.bat"
3. Follow on-screen instructions
4. Done!
```

The batch file will:
- Check if Node.js is installed
- Install all dependencies
- Create .env file
- Start the server

---

## 📊 What Gets Transferred

### ✅ These Transfer Automatically:
- All source code (src/ folder)
- All pages and components
- Configuration files
- S3 data files
- Documentation
- Images and assets

### ❌ These Need to Be Recreated:
- node_modules/ (run `npm install`)
- .env file (create manually)
- dist/ folder (not needed)

---

## 🔧 Common Issues & Solutions

### Issue 1: "node is not recognized"
```
Problem: Node.js not installed
Solution: Install from https://nodejs.org/
```

### Issue 2: "npm install" fails
```
Problem: Network or cache issue
Solution: 
1. Run: npm cache clean --force
2. Run: npm install again
```

### Issue 3: .env file not working
```
Problem: File name wrong or location wrong
Solution:
1. File must be named exactly ".env" (no .txt)
2. Must be in project root folder
3. Must contain: VITE_S3_BASE_URL=https://familyhealth1.s3.us-east-1.amazonaws.com
```

### Issue 4: Port already in use
```
Problem: Port 5173 is busy
Solution: App will automatically use 5174, 5175, etc.
Just use the URL shown in terminal
```

### Issue 5: Blank page or errors
```
Problem: Cache or build issue
Solution:
1. Hard refresh: Ctrl + Shift + R
2. Clear browser cache
3. Stop server (Ctrl+C)
4. Run: npm run dev again
```

### Issue 6: Data not loading
```
Problem: S3 connection issue
Solution:
1. Check .env file exists
2. Check internet connection
3. Verify S3 URL is correct
4. Check browser console (F12) for errors
```

---

## 📱 Using OneDrive (Recommended)

Since your project is already in OneDrive:

### On New PC:
```
1. Sign in to OneDrive
2. Wait for sync to complete
3. Navigate to: OneDrive\Desktop\project AWS\family-health-hub
4. Open terminal in that folder
5. Run: npm install
6. Create .env file
7. Run: npm run dev
```

**Advantage:** 
- No manual copying needed
- Always synced between PCs
- Automatic backup

---

## 🎯 Success Checklist

After setup, you should have:
- [ ] Node.js installed and working
- [ ] Project folder on new PC
- [ ] node_modules folder created
- [ ] .env file created
- [ ] Server running on localhost
- [ ] App opens in browser
- [ ] All pages load correctly
- [ ] Data loads from S3
- [ ] No errors in console

---

## 💡 Pro Tips

1. **Use OneDrive:** Keep project in OneDrive for easy sync
2. **Bookmark localhost:** Save http://localhost:5173 for quick access
3. **Keep terminal open:** Don't close terminal while developing
4. **Use VS Code:** Best editor for this project
5. **Check console:** Press F12 to see any errors

---

## 📞 Need More Help?

Read these files:
- `SETUP_ON_NEW_PC.md` - Detailed setup guide
- `NEW_PC_CHECKLIST.txt` - Quick checklist
- `README.md` - Project overview
- `AWS_DEPLOYMENT.md` - S3 setup info

---

## 🎉 You're Done!

Your project is now running on the new PC!

You can:
- Edit code and see live changes
- Test all features
- Deploy to production
- Continue development

Happy coding! 🚀
