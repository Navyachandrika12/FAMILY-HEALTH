# Upload Updated Hospitals Guide

## What Changed?
We added 2 more hospitals to each city. Now each city has 5 hospitals instead of 3.

### New Hospitals Added:

**Anakapalli:**
- Apollo Clinic Anakapalli (Beach Road)
- Sree Ramachandra Nursing Home (Market Road)

**Visakhapatnam:**
- Apollo Hospital Visakhapatnam (Waltair Main Road)
- Queen's NRI Hospital (Visakha Valley)

**Vijayawada:**
- Apollo Hospital Vijayawada (MG Road, Labbipet)
- Vijaya Hospital & Diagnostics (Benz Circle)

---

## Step-by-Step Upload Instructions

### Step 1: Open AWS S3 Console
1. Go to: https://s3.console.aws.amazon.com/s3/buckets/familyhealth1
2. Login with your AWS credentials if needed

### Step 2: Upload the File
1. You should see your bucket contents (cities.json, hospitals.json, etc.)
2. Click the **"Upload"** button (orange button at the top)
3. Click **"Add files"** button
4. Navigate to your project folder: `C:\Users\91630\OneDrive\Desktop\project AWS\family-health-hub\s3-data`
5. Select **hospitals.json**
6. Click **"Open"**
7. You should see "hospitals.json" in the upload list
8. Scroll down and click **"Upload"** button at the bottom
9. Wait for "Upload succeeded" message
10. Click **"Close"** button

### Step 3: Verify Upload
1. Go back to bucket view
2. Find **hospitals.json** in the list
3. Check the "Last modified" date - it should be today's date
4. Click on **hospitals.json**
5. Click **"Open"** or copy the Object URL
6. The URL should be: `https://familyhealth1.s3.us-east-1.amazonaws.com/hospitals.json`

### Step 4: Test in Your App
1. Open your browser
2. Go to: http://localhost:8081
3. **Hard refresh** the page: Press `Ctrl + Shift + R` (this clears cache)
4. Click on **"Hospitals"** in the navbar
5. Select each city from dropdown:
   - Anakapalli - should show 5 hospitals
   - Visakhapatnam - should show 5 hospitals
   - Vijayawada - should show 5 hospitals

### Step 5: Test Appointment Booking
1. Go to **"Book Appointment"** page
2. Select a city
3. Check the hospital dropdown - should show 5 hospitals for each city
4. Try booking an appointment with one of the new hospitals

---

## Quick Verification Checklist

- [ ] hospitals.json uploaded to S3
- [ ] Last modified date is today
- [ ] Browser hard refreshed (Ctrl+Shift+R)
- [ ] Hospitals page shows 5 hospitals per city
- [ ] Appointment booking shows 5 hospitals in dropdown
- [ ] Doctor timings page shows doctors from all 5 hospitals

---

## Troubleshooting

### If hospitals don't show up:
1. Hard refresh browser: `Ctrl + Shift + R`
2. Clear browser cache completely
3. Check S3 file URL directly: https://familyhealth1.s3.us-east-1.amazonaws.com/hospitals.json
4. Verify the JSON file has 5 hospitals per city

### If you see old data (only 3 hospitals):
- Your browser is using cached data
- Close all browser tabs
- Reopen browser and go to http://localhost:8081
- Hard refresh: `Ctrl + Shift + R`

### If appointment booking doesn't show new hospitals:
- The dropdown gets data from the same hospitals.json file
- Follow the same troubleshooting steps above
- Make sure dev server is running: `npm run dev`

---

## What to Expect

### Hospitals Page:
Each city will now show 5 hospitals with:
- Hospital name
- Address
- Phone number (clickable)
- Emergency services badge (if available)
- List of doctors with specialties and timings

### Appointment Booking:
The hospital dropdown will show all 5 hospitals for the selected city.

### Doctor Timings:
Will show doctors from all 5 hospitals for the selected city.

---

## Need Help?

If you encounter any issues:
1. Check the browser console for errors (F12)
2. Verify S3 file URL is accessible
3. Make sure CORS is configured correctly
4. Ensure bucket policy allows public read access
