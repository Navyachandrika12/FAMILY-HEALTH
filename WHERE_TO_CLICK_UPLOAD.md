# Where to Click Upload - Visual Guide

## Step-by-Step with Screenshots Description

---

## STEP 1: Open Your S3 Bucket

1. Go to: https://console.aws.amazon.com/s3/
2. You'll see a page that looks like this:

```
┌─────────────────────────────────────────────────────────┐
│  Amazon S3                                    [Search]  │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  Buckets                                                │
│                                                         │
│  Name                    Region        Access          │
│  ─────────────────────────────────────────────────     │
│  familyhealth1          us-east-1     Objects can...   │  ← Click this name
│                                                         │
└─────────────────────────────────────────────────────────┘
```

**ACTION:** Click on the bucket name **"familyhealth1"** (the blue text)

---

## STEP 2: Find the Upload Button

After clicking the bucket name, you'll see this page:

```
┌─────────────────────────────────────────────────────────────────┐
│  S3 > Buckets > familyhealth1                                   │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  [Objects] [Properties] [Permissions] [Metrics] [Management]   │
│   ↑                                                             │
│   You should be on this tab                                     │
│                                                                 │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │  [Create folder]  [Upload]  [Actions ▼]                  │  │
│  │                      ↑                                    │  │
│  │                      Click this orange button!            │  │
│  └──────────────────────────────────────────────────────────┘  │
│                                                                 │
│  Objects (4)                                                    │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │  Name                    Type          Size               │  │
│  │  ─────────────────────────────────────────────────────    │  │
│  │  bloodBanks.json        .json         2 KB               │  │
│  │  cities.json            .json         1 KB               │  │
│  │  hospitals.json         .json         5 KB               │  │
│  │  scanCenters.json       .json         3 KB               │  │
│  └──────────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────────┘
```

**ACTION:** Click the orange **[Upload]** button

---

## STEP 3: Upload Page Opens

After clicking Upload, you'll see this page:

```
┌─────────────────────────────────────────────────────────────────┐
│  Upload                                              [Close] [X] │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  Files and folders                                              │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │                                                          │  │
│  │         Drag and drop files here                        │  │
│  │                                                          │  │
│  │         [Add files]  [Add folder]                       │  │
│  │            ↑                                             │  │
│  │            Click this button!                            │  │
│  └──────────────────────────────────────────────────────────┘  │
│                                                                 │
│  Destination                                                    │
│  s3://familyhealth1/                                           │
│                                                                 │
│  (More settings below...)                                       │
│                                                                 │
│  [Cancel]                                    [Upload]           │
│                                                 ↑               │
│                                    This button appears after    │
│                                    you add files (scroll down)  │
└─────────────────────────────────────────────────────────────────┘
```

**ACTION:** Click **[Add files]** button

---

## STEP 4: Select Files from Your Computer

A file browser window opens:

```
┌─────────────────────────────────────────────────────────────────┐
│  Select files to upload                              [X]        │
├─────────────────────────────────────────────────────────────────┤
│  Look in: s3-data                                    [▼]        │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │  Name                          Type          Size         │  │
│  │  ─────────────────────────────────────────────────────    │  │
│  │  bloodBanks.json              JSON File      2 KB   ✓     │  │ ← Select
│  │  bucket-policy.json           JSON File      1 KB         │  │ ← Skip
│  │  cities.json                  JSON File      1 KB   ✓     │  │ ← Select
│  │  cors-config.json             JSON File      1 KB         │  │ ← Skip
│  │  hospitals.json               JSON File      5 KB   ✓     │  │ ← Select
│  │  README.md                    MD File        3 KB         │  │ ← Skip
│  │  scanCenters.json             JSON File      3 KB   ✓     │  │ ← Select
│  │  SETUP_GUIDE.md               MD File        8 KB         │  │ ← Skip
│  │  setup-s3.bat                 BAT File       2 KB         │  │ ← Skip
│  │  setup-s3.sh                  SH File        2 KB         │  │ ← Skip
│  └──────────────────────────────────────────────────────────┘  │
│                                                                 │
│  File name: "bloodBanks.json" "cities.json" "hospitals.json"   │
│             "scanCenters.json"                                  │
│                                                                 │
│  [Cancel]                                          [Open]       │
│                                                       ↑          │
│                                              Click this!        │
└─────────────────────────────────────────────────────────────────┘
```

**ACTIONS:**
1. Hold **Ctrl** key
2. Click **bloodBanks.json**
3. Still holding Ctrl, click **cities.json**
4. Still holding Ctrl, click **hospitals.json**
5. Still holding Ctrl, click **scanCenters.json**
6. Release Ctrl
7. Click **[Open]** button

---

## STEP 5: Files Added - Now Upload

Back on the upload page, you'll see your files listed:

```
┌─────────────────────────────────────────────────────────────────┐
│  Upload                                              [Close] [X] │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  Files and folders                                              │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │  Files (4)                                               │  │
│  │  ✓ bloodBanks.json                              2 KB     │  │
│  │  ✓ cities.json                                  1 KB     │  │
│  │  ✓ hospitals.json                               5 KB     │  │
│  │  ✓ scanCenters.json                             3 KB     │  │
│  └──────────────────────────────────────────────────────────┘  │
│                                                                 │
│  Destination                                                    │
│  s3://familyhealth1/                                           │
│                                                                 │
│  Permissions (default)                                          │
│  Storage class (default)                                        │
│  Encryption (default)                                           │
│                                                                 │
│  ↓ Scroll down to find Upload button ↓                         │
│                                                                 │
│  [Cancel]                                    [Upload]           │
│                                                 ↑               │
│                                    Click this orange button!    │
└─────────────────────────────────────────────────────────────────┘
```

**ACTION:** 
1. Scroll down to the bottom of the page
2. Click the orange **[Upload]** button

---

## STEP 6: Wait for Upload to Complete

You'll see a progress indicator:

```
┌─────────────────────────────────────────────────────────────────┐
│  Upload: in progress                                            │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  Uploading 4 files...                                           │
│  ████████████████████████████████████ 100%                      │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

Then you'll see success:

```
┌─────────────────────────────────────────────────────────────────┐
│  Upload: succeeded                                   [Close]    │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  ✓ Upload succeeded                                             │
│                                                                 │
│  Successfully uploaded 4 files to s3://familyhealth1/           │
│                                                                 │
│  Uploaded files:                                                │
│  ✓ bloodBanks.json                                              │
│  ✓ cities.json                                                  │
│  ✓ hospitals.json                                               │
│  ✓ scanCenters.json                                             │
│                                                                 │
│                                                      [Close]     │
│                                                         ↑        │
│                                                Click this        │
└─────────────────────────────────────────────────────────────────┘
```

**ACTION:** Click **[Close]** button

---

## Summary - Where to Click

### Click #1: Bucket Name
**Location:** Main S3 page
**What to click:** "familyhealth1" (blue text)

### Click #2: Upload Button
**Location:** Top of bucket page, next to "Create folder"
**What to click:** Orange "Upload" button

### Click #3: Add Files Button
**Location:** Upload page, in the drag-and-drop area
**What to click:** "Add files" button

### Click #4: Select Files
**Location:** File browser window
**What to click:** 
- Hold Ctrl
- Click bloodBanks.json
- Click cities.json
- Click hospitals.json
- Click scanCenters.json
- Click "Open"

### Click #5: Upload Button (Final)
**Location:** Bottom of upload page (scroll down)
**What to click:** Orange "Upload" button

### Click #6: Close
**Location:** Success message
**What to click:** "Close" button

---

## Done! 🎉

Your Anakapalli data is now uploaded to S3!

Next: Refresh your app at http://localhost:8081 to see the changes!
