# Fix S3 Bucket Permissions - Manual Guide

Your bucket `familyhealth1` is returning 403 Forbidden errors. Follow these steps to fix it:

## Step 1: Disable Block Public Access

1. Go to: https://s3.console.aws.amazon.com/s3/buckets/familyhealth1
2. Click the **Permissions** tab
3. Scroll to **Block public access (bucket settings)**
4. Click **Edit**
5. **UNCHECK** all 4 boxes:
   - ☐ Block all public access
   - ☐ Block public access to buckets and objects granted through new access control lists (ACLs)
   - ☐ Block public access to buckets and objects granted through any access control lists (ACLs)
   - ☐ Block public access to buckets and objects granted through new public bucket or access point policies
   - ☐ Block public and cross-account access to buckets and objects through any public bucket or access point policies
6. Click **Save changes**
7. Type `confirm` and click **Confirm**

## Step 2: Add Bucket Policy

1. Still on the **Permissions** tab
2. Scroll down to **Bucket policy**
3. Click **Edit**
4. Copy and paste this EXACT policy:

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

5. Click **Save changes**

## Step 3: Verify Files Are Accessible

Open these URLs in your browser - you should see JSON data:

- https://familyhealth1.s3.us-east-1.amazonaws.com/cities.json
- https://familyhealth1.s3.us-east-1.amazonaws.com/hospitals.json
- https://familyhealth1.s3.us-east-1.amazonaws.com/bloodBanks.json
- https://familyhealth1.s3.us-east-1.amazonaws.com/scanCenters.json

## Step 4: Test Your App

Once the URLs work in your browser:

```cmd
npm run dev
```

Open http://localhost:5173 and check if data loads!

## Troubleshooting

### Still getting 403 errors?

1. Make sure you're logged into the correct AWS account
2. Check that the bucket name is exactly `familyhealth1`
3. Verify the files exist in the bucket (Objects tab)
4. Wait 1-2 minutes after applying the policy (AWS can take time to propagate)

### Files not found (404)?

Check the **Objects** tab in your bucket. Files should be:
- cities.json (in root, not in a folder)
- hospitals.json (in root)
- bloodBanks.json (in root)
- scanCenters.json (in root)

If they're in a `data/` folder, either:
- Move them to root, OR
- Update `.env` to: `VITE_S3_BASE_URL=https://familyhealth1.s3.us-east-1.amazonaws.com/data`

## Need Help?

If you're still stuck, let me know:
1. What error you see in the browser when opening the JSON URLs
2. Screenshot of your bucket's Permissions tab
3. Screenshot of your bucket's Objects tab
