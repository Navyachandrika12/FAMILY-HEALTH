# Setup Project on Another PC - Complete Guide

## Overview
This guide will help you set up the Family Health Hub project on a new computer.

---

## 📋 Prerequisites

Before starting, make sure the new PC has:

1. **Node.js** (v18 or higher)
   - Download: https://nodejs.org/
   - Check version: `node --version`

2. **npm** (comes with Node.js)
   - Check version: `npm --version`

3. **Git** (optional, for cloning)
   - Download: https://git-scm.com/
   - Check version: `git --version`

4. **Code Editor** (VS Code recommended)
   - Download: https://code.visualstudio.com/

---

## 🚀 Method 1: Transfer Project Folder

### Step 1: Copy Project Folder
Copy the entire project folder from your current PC to the new PC using:
- USB drive
- External hard drive
- Cloud storage (OneDrive, Google Drive, Dropbox)
- Network share

**Current location:** `C:\Users\91630\OneDrive\Desktop\project AWS\family-health-hub`

**Copy to new PC:** Any location like `C:\Users\[YourName]\Desktop\family-health-hub`

### Step 2: Open Project
1. Open the project folder in VS Code or your preferred editor
2. Open terminal in the project folder

### Step 3: Install Dependencies
Run this command to install all required packages:
```bash
npm install
```

This will:
- Read `package.json`
- Download all dependencies
- Create `node_modules` folder
- Take 2-5 minutes depending on internet speed

### Step 4: Create .env File
Create a `.env` file in the project root with:
```
VITE_S3_BASE_URL=https://familyhealth1.s3.us-east-1.amazonaws.com
```

**Note:** The `.env` file is in `.gitignore`, so you need to create it manually.

### Step 5: Run the Project
Start the development server:
```bash
npm run dev
```

The app will open at: http://localhost:5173 (or the port shown in terminal)

---

## 🌐 Method 2: Clone from Git (If Using Git)

### Step 1: Push to Git Repository (On Current PC)

If you haven't already, initialize git and push to GitHub/GitLab:

```bash
# Initialize git (if not done)
git init

# Add all files
git add .

# Commit
git commit -m "Initial commit"

# Add remote repository (replace with your repo URL)
git remote add origin https://github.com/yourusername/family-health-hub.git

# Push to GitHub
git push -u origin main
```

### Step 2: Clone on New PC

```bash
# Clone the repository
git clone https://github.com/yourusername/family-health-hub.git

# Navigate to project folder
cd family-health-hub

# Install dependencies
npm install

# Create .env file
echo VITE_S3_BASE_URL=https://familyhealth1.s3.us-east-1.amazonaws.com > .env

# Run the project
npm run dev
```

---

## 📦 What Gets Transferred

### ✅ Files That Transfer:
- All source code (`src/` folder)
- Configuration files (`package.json`, `vite.config.ts`, etc.)
- Public assets (`public/` folder)
- S3 data files (`s3-data/` folder)
- Documentation files (`.md` files)

### ❌ Files That DON'T Transfer (Need to Recreate):
- `node_modules/` folder (recreated with `npm install`)
- `.env` file (create manually)
- `dist/` folder (build output, not needed)

---

## 🔧 Troubleshooting

### Issue 1: "npm is not recognized"
**Solution:** Install Node.js from https://nodejs.org/

### Issue 2: Port 5173 already in use
**Solution:** The app will automatically use another port (5174, 5175, etc.)

### Issue 3: Dependencies installation fails
**Solution:** 
```bash
# Clear npm cache
npm cache clean --force

# Try again
npm install
```

### Issue 4: .env file missing
**Solution:** Create `.env` file manually with:
```
VITE_S3_BASE_URL=https://familyhealth1.s3.us-east-1.amazonaws.com
```

### Issue 5: Data not loading from S3
**Solution:** 
- Check `.env` file exists
- Verify S3 URL is correct
- Check internet connection
- Verify S3 bucket is public

---

## 📝 Quick Setup Checklist

- [ ] Node.js installed (v18+)
- [ ] Project folder copied to new PC
- [ ] Terminal opened in project folder
- [ ] `npm install` completed successfully
- [ ] `.env` file created with S3 URL
- [ ] `npm run dev` running
- [ ] Browser opens at localhost
- [ ] Data loads from S3

---

## 🎯 Expected Result

After setup, you should see:
- Development server running
- App opens in browser
- All pages working
- Data loading from S3
- No errors in console

---

## 📂 Project Structure

```
family-health-hub/
├── src/                    # Source code
│   ├── components/         # React components
│   ├── pages/             # Page components
│   ├── services/          # API services
│   ├── data/              # Sample data
│   └── lib/               # Utilities
├── public/                # Static assets
├── s3-data/              # S3 JSON files
├── node_modules/         # Dependencies (auto-generated)
├── .env                  # Environment variables (create manually)
├── package.json          # Project dependencies
├── vite.config.ts        # Vite configuration
└── README.md             # Project documentation
```

---

## 🔐 Important Notes

1. **S3 Data:** The app fetches data from AWS S3, so internet connection is required
2. **Environment Variables:** Always create `.env` file on new PC
3. **Node Version:** Use Node.js v18 or higher
4. **Port:** Default is 5173, but may vary
5. **Dependencies:** Always run `npm install` first

---

## 🚀 Alternative: Run Without Installation

If you just want to view the built app:

### Step 1: Build on Current PC
```bash
npm run build
```

This creates a `dist/` folder with static files.

### Step 2: Transfer dist/ Folder
Copy the `dist/` folder to new PC.

### Step 3: Serve with Simple HTTP Server
```bash
# Install http-server globally (one time)
npm install -g http-server

# Navigate to dist folder
cd dist

# Run server
http-server
```

Open browser at the URL shown (usually http://localhost:8080)

**Note:** This method doesn't allow code editing, only viewing.

---

## 📞 Need Help?

If you encounter issues:
1. Check Node.js version: `node --version`
2. Check npm version: `npm --version`
3. Delete `node_modules` and run `npm install` again
4. Check browser console (F12) for errors
5. Verify `.env` file exists and has correct S3 URL

---

## 🎉 Success!

Once setup is complete, you can:
- View the app in browser
- Edit code and see live changes
- Test all features
- Deploy to production

Your Family Health Hub is now running on the new PC! 🏥
