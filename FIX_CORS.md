# Fix CORS Configuration - Step by Step

## What is CORS?
CORS (Cross-Origin Resource Sharing) allows your app running on `localhost:8081` to fetch data from `familyhealth1.s3.amazonaws.com`. Without it, browsers block the request for security.

---

## Steps to Fix CORS

### Step 1: Go to Your S3 Bucket
1. Open: https://s3.console.aws.amazon.com/s3/buckets/familyhealth1
2. Click on the bucket name **familyhealth1**

### Step 2: Go to Permissions Tab
1. Click the **Permissions** tab at the top

### Step 3: Find CORS Section
1. Scroll down to **Cross-origin resource sharing (CORS)**
2. Click the **Edit** button

### Step 4: Add CORS Configuration
1. You'll see a text editor
2. **DELETE** any existing text
3. **COPY** this exact configuration:

```json
[
  {
    "AllowedHeaders": [
      "*"
    ],
    "AllowedMethods": [
      "GET",
      "HEAD"
    ],
    "AllowedOrigins": [
      "*"
    ],
    "ExposeHeaders": [
      "ETag"
    ],
    "MaxAgeSeconds": 3600
  }
]
```

4. **PASTE** it into the text editor
5. Click **Save changes**

### Step 5: Test Your App
1. Go back to your browser with the app: http://localhost:8081
2. Refresh the page (F5 or Ctrl+R)
3. Click on "Nearby Hospitals"

**You should now see hospital data loading!** ✅

---

## What This CORS Config Means

```json
"AllowedOrigins": ["*"]     → Allow requests from any website
"AllowedMethods": ["GET"]   → Allow reading data
"AllowedHeaders": ["*"]     → Allow any request headers
```

The `"*"` means "allow from anywhere" which is fine for public data.

---

## Visual Guide

**What you'll see in AWS Console:**

```
Permissions Tab
├── Block public access ✅ (Already done)
├── Bucket policy ✅ (Already done)
└── Cross-origin resource sharing (CORS) ← You are here
    └── [Edit] ← Click this
```

**In the editor:**
```
┌─────────────────────────────────────────┐
│ [                                    ]  │ ← Paste CORS config here
│ [  {                                 ]  │
│ [    "AllowedHeaders": ["*"],        ]  │
│ [    "AllowedMethods": ["GET"],      ]  │
│ [    ...                             ]  │
│ [                                    ]  │
└─────────────────────────────────────────┘
         [Cancel]  [Save changes] ← Click Save
```

---

## Troubleshooting

### Can't find CORS section?
- Make sure you're on the **Permissions** tab
- Scroll down - it's below "Bucket policy"
- Look for text: "Cross-origin resource sharing (CORS)"

### CORS won't save?
- Check the JSON format is correct (copy exactly as shown)
- Make sure it's wrapped in `[ ]` square brackets
- No extra commas or missing quotes

### Still getting CORS error after saving?
- Wait 30 seconds for AWS to apply changes
- Hard refresh your browser: Ctrl+Shift+R
- Clear browser cache
- Close and reopen the browser tab

---

## After CORS is Fixed

Your app will:
✅ Load hospital data from S3
✅ Load blood bank data from S3
✅ Load scan center data from S3
✅ Load doctor timings from S3

No more CORS errors! 🎉
