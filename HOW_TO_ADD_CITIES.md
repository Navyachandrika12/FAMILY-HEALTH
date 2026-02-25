# How to Add/Change Cities

This guide shows you how to add new cities or modify existing ones in your healthcare app.

---

## Quick Overview

To add a new city, you need to:
1. Update the TypeScript type definition
2. Add data for the new city in JSON files
3. Upload updated files to S3
4. Update the Navbar dropdown

---

## Step-by-Step Guide

### Step 1: Update City Type Definition

**File:** `src/data/sampleData.ts`

Change this line:
```typescript
export type City = "Coimbatore" | "Salem";
```

To include your new city:
```typescript
export type City = "Coimbatore" | "Salem" | "Chennai" | "Madurai";
```

**Example:** Adding Chennai and Madurai

---

### Step 2: Update cities.json

**File:** `s3-data/cities.json`

Change from:
```json
["Coimbatore", "Salem"]
```

To:
```json
["Coimbatore", "Salem", "Chennai", "Madurai"]
```

---

### Step 3: Add Data for New Cities

You need to add data in 3 JSON files:

#### A. Update hospitals.json

**File:** `s3-data/hospitals.json`

Add your new city data:
```json
{
  "Coimbatore": [ /* existing data */ ],
  "Salem": [ /* existing data */ ],
  "Chennai": [
    {
      "id": "chn1",
      "name": "Apollo Hospital Chennai",
      "address": "21, Greams Lane, Off Greams Road, Chennai – 600 006",
      "phone": "044-28296000",
      "emergency": true,
      "doctors": [
        {
          "name": "Dr. Rajesh Kumar",
          "specialty": "Cardiologist",
          "timings": "9:00 AM – 1:00 PM",
          "days": "Mon, Wed, Fri"
        }
      ]
    }
  ],
  "Madurai": [
    {
      "id": "mdu1",
      "name": "Meenakshi Mission Hospital",
      "address": "Lake Area, Melur Road, Madurai – 625 107",
      "phone": "0452-2580580",
      "emergency": true,
      "doctors": [
        {
          "name": "Dr. Lakshmi Priya",
          "specialty": "Pediatrician",
          "timings": "8:00 AM – 12:00 PM",
          "days": "Mon–Sat"
        }
      ]
    }
  ]
}
```

#### B. Update bloodBanks.json

**File:** `s3-data/bloodBanks.json`

```json
{
  "Coimbatore": [ /* existing data */ ],
  "Salem": [ /* existing data */ ],
  "Chennai": [
    {
      "id": "chn-bb1",
      "name": "Chennai Blood Bank",
      "address": "T Nagar, Chennai",
      "phone": "044-24331234",
      "availability": {
        "A+": true,
        "A-": false,
        "B+": true,
        "B-": true,
        "O+": true,
        "O-": false,
        "AB+": true,
        "AB-": false
      }
    }
  ],
  "Madurai": [
    {
      "id": "mdu-bb1",
      "name": "Madurai Blood Centre",
      "address": "Anna Nagar, Madurai",
      "phone": "0452-2345678",
      "availability": {
        "A+": true,
        "A-": true,
        "B+": false,
        "B-": false,
        "O+": true,
        "O-": true,
        "AB+": false,
        "AB-": false
      }
    }
  ]
}
```

#### C. Update scanCenters.json

**File:** `s3-data/scanCenters.json`

```json
{
  "Coimbatore": [ /* existing data */ ],
  "Salem": [ /* existing data */ ],
  "Chennai": [
    {
      "id": "chn-sc1",
      "name": "Chennai Imaging Centre",
      "address": "Adyar, Chennai – 600 020",
      "phone": "044-24567890",
      "scans": ["X-Ray", "CT Scan", "MRI", "Ultrasound"],
      "timings": "7:00 AM – 9:00 PM"
    }
  ],
  "Madurai": [
    {
      "id": "mdu-sc1",
      "name": "Madurai Diagnostic Hub",
      "address": "KK Nagar, Madurai – 625 020",
      "phone": "0452-3456789",
      "scans": ["X-Ray", "CT Scan", "Ultrasound", "ECG"],
      "timings": "8:00 AM – 8:00 PM"
    }
  ]
}
```

---

### Step 4: Update Navbar Component

**File:** `src/components/Navbar.tsx`

Find the city selector section and add your new cities:

**Desktop version (around line 30):**
```tsx
<select
  value={city}
  onChange={(e) => onCityChange(e.target.value as City)}
  className="hidden md:block bg-primary-glow text-primary-foreground text-sm font-semibold rounded-xl px-3 py-1.5 border border-primary-foreground/20 cursor-pointer focus:outline-none"
>
  <option value="Coimbatore">Coimbatore</option>
  <option value="Salem">Salem</option>
  <option value="Chennai">Chennai</option>
  <option value="Madurai">Madurai</option>
</select>
```

**Mobile version (around line 60):**
```tsx
<select
  value={city}
  onChange={(e) => { onCityChange(e.target.value as City); setOpen(false); }}
  className="bg-primary-glow text-primary-foreground text-sm font-semibold rounded-xl px-3 py-2 border border-primary-foreground/20 mt-3 mb-2 cursor-pointer focus:outline-none"
>
  <option value="Coimbatore">📍 Coimbatore</option>
  <option value="Salem">📍 Salem</option>
  <option value="Chennai">📍 Chennai</option>
  <option value="Madurai">📍 Madurai</option>
</select>
```

---

### Step 5: Upload Updated Files to S3

After making all changes, upload the updated JSON files:

**Using AWS Console:**
1. Go to: https://s3.console.aws.amazon.com/s3/buckets/familyhealth1
2. Click **Upload**
3. Select the updated files:
   - cities.json
   - hospitals.json
   - bloodBanks.json
   - scanCenters.json
4. Click **Upload**
5. Confirm to overwrite existing files

**Using AWS CLI (if configured):**
```cmd
cd s3-data
aws s3 cp cities.json s3://familyhealth1/cities.json
aws s3 cp hospitals.json s3://familyhealth1/hospitals.json
aws s3 cp bloodBanks.json s3://familyhealth1/bloodBanks.json
aws s3 cp scanCenters.json s3://familyhealth1/scanCenters.json
```

---

### Step 6: Test Your Changes

1. Refresh your app: http://localhost:8081
2. Check the city dropdown in the navbar
3. Select the new city
4. Verify data loads for:
   - Hospitals
   - Blood Banks
   - Scan Centers
   - Doctor Timings

---

## Quick Example: Adding "Chennai"

### 1. Update Type
```typescript
// src/data/sampleData.ts
export type City = "Coimbatore" | "Salem" | "Chennai";
```

### 2. Update cities.json
```json
["Coimbatore", "Salem", "Chennai"]
```

### 3. Add Chennai data to hospitals.json
```json
{
  "Coimbatore": [...],
  "Salem": [...],
  "Chennai": [
    {
      "id": "chn1",
      "name": "Apollo Hospital",
      "address": "Chennai",
      "phone": "044-12345678",
      "emergency": true,
      "doctors": [...]
    }
  ]
}
```

### 4. Repeat for bloodBanks.json and scanCenters.json

### 5. Update Navbar
```tsx
<option value="Chennai">Chennai</option>
```

### 6. Upload to S3 and test!

---

## Tips

### Use Consistent IDs
- Coimbatore: `cbe-`, `cbeh-`, `cbb-`, `csc-`
- Salem: `slm-`, `slmh-`, `sbb-`, `ssc-`
- Chennai: `chn-`, `chnh-`, `chnb-`, `chnsc-`
- Madurai: `mdu-`, `mduh-`, `mdub-`, `mdusc-`

### Copy Existing Structure
When adding data, copy an existing entry and modify it to maintain consistency.

### Test Locally First
Before uploading to S3, you can temporarily add data to the local JSON files and test.

### Validate JSON
Use a JSON validator (https://jsonlint.com/) to check for syntax errors before uploading.

---

## Removing a City

To remove a city:

1. Remove from type definition in `sampleData.ts`
2. Remove from `cities.json`
3. Remove data from all 3 JSON files
4. Remove from Navbar dropdowns
5. Upload updated files to S3

---

## Need Help?

If you get TypeScript errors after adding cities:
- Make sure the city name matches exactly in all files
- Check for typos in the type definition
- Restart your dev server: Stop (Ctrl+C) and run `npm run dev` again
