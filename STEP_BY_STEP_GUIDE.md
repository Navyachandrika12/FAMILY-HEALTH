# Step-by-Step Guide to Fix S3 Bucket Permissions

## What We're Doing and Why

Your healthcare app needs to read JSON files from your S3 bucket. Right now, the bucket is private (403 Forbidden error), so we need to make these specific files publicly readable.

---

## STEP 1: Open Your S3 Bucket

### 1.1 Go to AWS Console
- Open your web browser
- Go to: https://console.aws.amazon.com/s3/
- Log in with your AWS account credentials

### 1.2 Find Your Bucket
- You'll see a list of buckets
- Look for the bucket named: **familyhealth1**
- Click on the bucket name **familyhealth1** (click the name itself, not the checkbox)

**What you'll see:** The bucket details page will open

---

## STEP 2: Go to Permissions Tab

### 2.1 Click the Permissions Tab
- At the top of the page, you'll see several tabs: Objects, Properties, Permissions, Metrics, etc.
- Click on **Permissions**

**What you'll see:** The permissions settings page for your bucket

---

## STEP 3: Disable "Block Public Access"

### Why we need this:
By default, AWS blocks ALL public access to protect your data. We need to allow public READ access for your JSON files so your app can fetch them.

### 3.1 Find "Block public access" Section
- Scroll down a bit on the Permissions tab
- You'll see a section called **"Block public access (bucket settings)"**
- It will show: "Block all public access: On"

### 3.2 Click Edit Button
- On the right side of "Block public access", click the **Edit** button

### 3.3 Uncheck the Box
- You'll see a checkbox that says: ☑ **Block all public access**
- **UNCHECK** this box (click it so it becomes empty: ☐)
- This will automatically uncheck 4 sub-options below it

### 3.4 Save Changes
- Click the **Save changes** button at the bottom
- A confirmation dialog will appear
- Type the word: **confirm** (lowercase)
- Click **Confirm**

**What you'll see:** 
- A green success message
- "Block all public access: Off"

**⚠️ Warning Message:** AWS will show a warning that your bucket is now public. This is EXPECTED and OKAY for this use case since we're only serving public healthcare data.

---

## STEP 4: Add Bucket Policy

### Why we need this:
Disabling "Block public access" allows us to make things public, but we still need to explicitly say WHAT is public. The bucket policy does this.

### 4.1 Find "Bucket policy" Section
- Still on the Permissions tab
- Scroll down further
- You'll see a section called **"Bucket policy"**
- It will probably be empty or say "No bucket policy"

### 4.2 Click Edit Button
- Click the **Edit** button in the Bucket policy section

### 4.3 Copy the Policy
- You'll see a large text box (policy editor)
- **DELETE** any existing text in the box (if any)
- Copy this EXACT text:

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "PublicReadGetObject",
      "Effect": "Allow",
      "Principal": "*",
      "Action": "s3:GetObject",
      "Resource": "arn:aws:s3:::familyhealth1/*"
    }
  ]
}
```

### 4.4 Paste the Policy
- Click inside the text box
- Press Ctrl+A (select all)
- Press Ctrl+V (paste)
- Make sure the text looks exactly like above

### 4.5 Save Changes
- Click **Save changes** button at the bottom

**What you'll see:** 
- A green success message
- The policy will now appear in the Bucket policy section

### What This Policy Means:
```json
"Effect": "Allow"           → Allow access
"Principal": "*"            → To everyone (public)
"Action": "s3:GetObject"    → To read/download files
"Resource": "...familyhealth1/*"  → From your bucket
```

---

## STEP 5: Verify It Works

### 5.1 Test in Browser
Open these URLs in your web browser (Chrome, Edge, Firefox, etc.):

**Test URL 1:**
```
https://familyhealth1.s3.us-east-1.amazonaws.com/cities.json
```

**What you should see:**
```json
["Coimbatore", "Salem"]
```

**Test URL 2:**
```
https://familyhealth1.s3.us-east-1.amazonaws.com/hospitals.json
```

**What you should see:**
A long JSON file with hospital data starting with:
```json
{
  "Coimbatore": [
    {
      "id": "cbeh1",
      "name": "Kovai Medical Center",
      ...
```

### 5.2 If You See JSON Data
✅ **SUCCESS!** Your bucket is configured correctly!

### 5.3 If You See Errors

**Error: "Access Denied" or "403 Forbidden"**
- Go back to Step 3 and make sure Block Public Access is OFF
- Go back to Step 4 and verify the policy is saved correctly
- Wait 1-2 minutes (AWS takes time to apply changes)
- Try again

**Error: "NoSuchKey" or "404 Not Found"**
- Your files might be in a subfolder
- Go to your bucket → Objects tab
- Check if files are in root or in a "data" folder
- If in "data" folder, update your `.env` file:
  ```
  VITE_S3_BASE_URL=https://familyhealth1.s3.us-east-1.amazonaws.com/data
  ```

---

## STEP 6: Test Your App

### 6.1 Open Command Prompt
- Press Windows Key + R
- Type: `cmd`
- Press Enter

### 6.2 Navigate to Your Project
```cmd
cd C:\Users\91630\OneDrive\Desktop\project sample\family-health-hub
```

### 6.3 Install Dependencies (if not done)
```cmd
npm install
```

### 6.4 Start Development Server
```cmd
npm run dev
```

**What you'll see:**
```
VITE v5.x.x  ready in xxx ms

➜  Local:   http://localhost:5173/
➜  Network: use --host to expose
```

### 6.5 Open in Browser
- Open your browser
- Go to: http://localhost:5173
- Click on "Nearby Hospitals" or any other section

**What you should see:**
- Hospital data loads from S3
- No "Loading..." stuck forever
- No error messages

---

## Troubleshooting

### Problem: AWS Console looks different
AWS updates their interface regularly. Look for:
- A tab or section called "Permissions"
- Text that says "Block public access"
- Text that says "Bucket policy"

### Problem: Can't find the Edit button
- Make sure you clicked on the bucket NAME (not checkbox)
- Make sure you're on the Permissions tab
- Scroll down - the sections might be below the fold

### Problem: Policy won't save
- Check for typos in the JSON
- Make sure the bucket name is exactly: `familyhealth1`
- Make sure you disabled Block Public Access first (Step 3)

### Problem: App shows "Loading..." forever
- Check browser console (F12 → Console tab)
- Look for error messages
- Verify the URLs work in browser first (Step 5)
- Check your `.env` file has the correct URL

---

## Summary

What we did:
1. ✅ Opened AWS S3 Console
2. ✅ Found your bucket: familyhealth1
3. ✅ Went to Permissions tab
4. ✅ Disabled "Block public access"
5. ✅ Added a bucket policy to allow public read
6. ✅ Tested URLs in browser
7. ✅ Tested app locally

Your healthcare data is now publicly accessible (which is fine - it's public healthcare info), and your React app can fetch it from S3!

---

## Need More Help?

If you're stuck on any step:
1. Take a screenshot of what you see
2. Tell me which step number you're on
3. Tell me what error message you see (if any)

I'll help you through it! 🚀
