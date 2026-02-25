# Upload Anakapalli Data - Step by Step Guide

Follow these exact steps to update your app with Anakapalli data.

---

## Step 1: Open AWS S3 Console

1. Open your web browser (Chrome, Edge, Firefox)
2. Go to: https://console.aws.amazon.com/s3/
3. Log in with your AWS account
4. You'll see a list of buckets
5. Click on **familyhealth1** (click the name, not the checkbox)

**What you'll see:** The bucket details page

---

## Step 2: Go to Objects Tab

1. At the top, you'll see tabs: Objects, Properties, Permissions, etc.
2. Make sure you're on the **Objects** tab (it should be selected by default)

**What you'll see:** A list of your current files (cities.json, hospitals.json, etc.)

---

## Step 3: Upload New Files

### 3.1 Click Upload Button
- Look for the orange **Upload** button
- Click it

**What you'll see:** Upload page opens

### 3.2 Add Files
- Click **Add files** button
- A file browser window will open
- Navigate to your project folder:
  ```
  C:\Users\91630\OneDrive\Desktop\project sample\family-health-hub\s3-data
  ```

### 3.3 Select All 4 Files
- Hold **Ctrl** key
- Click on these 4 files (one by one while holding Ctrl):
  1. ☑ cities.json
  2. ☑ hospitals.json
  3. ☑ bloodBanks.json
  4. ☑ scanCenters.json
- Click **Open**

**What you'll see:** 4 files listed in the upload area

### 3.4 Upload Files
- Scroll down
- Click the orange **Upload** button at the bottom
- Wait for upload to complete (should take 2-3 seconds)

**What you'll see:** 
- Green success message: "Upload succeeded"
- All 4 files uploaded

### 3.5 Close Upload Page
- Click **Close** button in the top right

**What you'll see:** Back to Objects tab with your updated files

---

## Step 4: Verify Files Are Updated

1. Click on **cities.json** in the list
2. Click **Open** or **Download** button
3. You should see: `["Anakapalli"]`

If you see this, the upload was successful! ✅

---

## Step 5: Test Your App

### 5.1 Open Your App
- Go to your browser
- Open: http://localhost:8081
- If the dev server is not running, open Command Prompt and run:
  ```cmd
  cd "C:\Users\91630\OneDrive\Desktop\project sample\family-health-hub"
  npm run dev
  ```

### 5.2 Refresh the Page
- Press **F5** or **Ctrl+R** to refresh
- Or click the refresh button in your browser

### 5.3 Check the Homepage
**What you should see:**
- Title: "Family Health Access"
- Subtitle: "Medical help in Anakapalli — found in seconds"
- 4 service cards: Hospitals, Blood Bank, Scan Centers, Doctor Timings

### 5.4 Test Each Section

**Test Hospitals:**
1. Click on "Nearby Hospitals" card
2. You should see 3 hospitals:
   - Anakapalli Government Hospital
   - Sri Sai Hospital
   - Vijaya Hospital
3. Each should show address, phone, and doctors

**Test Blood Bank:**
1. Go back to home (click "FamilyHealth" logo)
2. Click on "Blood Bank" card
3. You should see 3 blood banks with blood group availability

**Test Scan Centers:**
1. Go back to home
2. Click on "Scan Centers" card
3. You should see 3 scan centers with available scans

**Test Doctor Timings:**
1. Go back to home
2. Click on "Doctor Timings" card
3. You should see all doctors from all 3 hospitals with their timings

---

## Troubleshooting

### Problem: Still seeing old city names (Coimbatore/Salem)

**Solution:**
1. Hard refresh your browser: **Ctrl+Shift+R** (Windows) or **Cmd+Shift+R** (Mac)
2. Or clear browser cache:
   - Press **Ctrl+Shift+Delete**
   - Select "Cached images and files"
   - Click "Clear data"
3. Close and reopen the browser tab

### Problem: "Loading..." stuck forever

**Solution:**
1. Open browser console: Press **F12**
2. Click **Console** tab
3. Look for error messages
4. Common issues:
   - **CORS error**: Follow FIX_CORS.md to add CORS configuration
   - **403 Forbidden**: Follow STEP_BY_STEP_GUIDE.md to fix bucket permissions
   - **404 Not Found**: Files not uploaded correctly, try uploading again

### Problem: Can't find s3-data folder

**Solution:**
1. Open File Explorer
2. Navigate to: `C:\Users\91630\OneDrive\Desktop\project sample\family-health-hub`
3. Look for folder named `s3-data`
4. Inside you'll find the 4 JSON files

### Problem: Upload button is grayed out

**Solution:**
- Make sure you selected files (they should appear in the upload list)
- Scroll down to find the Upload button
- Check you have permission to upload (you should, since you created the bucket)

---

## Visual Checklist

Use this to track your progress:

```
☐ Step 1: Opened AWS S3 Console
☐ Step 2: Found familyhealth1 bucket
☐ Step 3: Clicked Upload button
☐ Step 4: Selected 4 JSON files from s3-data folder
☐ Step 5: Clicked Upload and saw success message
☐ Step 6: Verified cities.json shows "Anakapalli"
☐ Step 7: Refreshed app in browser
☐ Step 8: Saw "Anakapalli" on homepage
☐ Step 9: Tested Hospitals page - saw 3 hospitals
☐ Step 10: Tested Blood Bank page - saw 3 blood banks
☐ Step 11: Tested Scan Centers page - saw 3 centers
☐ Step 12: Tested Doctor Timings page - saw all doctors
```

---

## Success! 🎉

When everything works, you should see:
- ✅ Homepage shows "Anakapalli"
- ✅ 3 hospitals with Anakapalli addresses
- ✅ 3 blood banks with availability
- ✅ 3 scan centers with services
- ✅ All doctors with their timings
- ✅ No loading errors
- ✅ No CORS errors in console

---

## Need Help?

If you're stuck on any step:
1. Take a screenshot of what you see
2. Tell me which step number you're on
3. Tell me what error you see (if any)

I'll help you through it! 🚀
