# STEP 3: Create API Gateway

## ✅ Steps 1 & 2 Complete
- DynamoDB table ready ✅
- Lambda function ready ✅

---

## 🚀 Now: Create API Gateway (15 minutes)

This will create a public URL that your React app can use to save appointments.

---

### Part A: Create the API

1. **Go to API Gateway Console**
   - Open: https://console.aws.amazon.com/apigateway/
   - Make sure you're in us-east-1 region

2. **Click "Create API"** (orange button)

3. **Choose REST API**
   - Find the box that says **"REST API"** (NOT "REST API Private")
   - Click **"Build"** button under it

4. **Choose Protocol**
   - Select: **"REST"**
   - Select: **"New API"**

5. **Fill in Settings:**
   ```
   API name: FamilyHealthAPI
   Description: API for Family Health Hub appointments
   Endpoint Type: Regional
   ```

6. **Click "Create API"** (blue button)

---

### Part B: Create /appointments Resource

1. **You should see the API page with "/" (root)**

2. **Click "Actions" dropdown** → Select **"Create Resource"**

3. **Fill in Resource details:**
   ```
   Resource Name: appointments
   Resource Path: /appointments (auto-filled)
   ```

4. **Check the box:** ☑ **"Enable API Gateway CORS"**

5. **Click "Create Resource"**

6. **You should now see "/appointments" in the Resources tree**

---

### Part C: Add POST Method (Create Appointments)

1. **Make sure "/appointments" is selected** (highlighted)

2. **Click "Actions" dropdown** → Select **"Create Method"**

3. **A small dropdown appears under /appointments**
   - Click it and select **"POST"**
   - Click the **checkmark (✓)** next to it

4. **Setup POST method:**
   ```
   Integration type: Lambda Function
   Use Lambda Proxy integration: ☑ (checked)
   Lambda Region: us-east-1
   Lambda Function: FamilyHealthAppointmentAPI (start typing and it will autocomplete)
   ```

5. **Click "Save"**

6. **Permission popup appears:**
   - Message: "You are about to give API Gateway permission to invoke your Lambda function"
   - Click **"OK"**

---

### Part D: Add GET Method (Retrieve Appointments)

1. **Make sure "/appointments" is still selected**

2. **Click "Actions" dropdown** → Select **"Create Method"**

3. **Select "GET"** from dropdown → Click **checkmark (✓)**

4. **Setup GET method:**
   ```
   Integration type: Lambda Function
   Use Lambda Proxy integration: ☑ (checked)
   Lambda Region: us-east-1
   Lambda Function: FamilyHealthAppointmentAPI
   ```

5. **Click "Save"** → Click **"OK"** on permission popup

---

### Part E: Enable CORS (Important!)

1. **Select "/appointments" resource** (not the methods, the resource itself)

2. **Click "Actions" dropdown** → Select **"Enable CORS"**

3. **CORS Configuration page appears:**
   - Keep all default values
   - Make sure these are checked:
     - POST
     - GET
     - OPTIONS

4. **Click "Enable CORS and replace existing CORS headers"**

5. **Confirmation popup:**
   - Click **"Yes, replace existing values"**

6. **Wait for success message:** "CORS enabled for all methods"

---

### Part F: Deploy the API

1. **Click "Actions" dropdown** → Select **"Deploy API"**

2. **Deploy API popup:**
   ```
   Deployment stage: [New Stage]
   Stage name: prod
   Stage description: Production environment
   ```

3. **Click "Deploy"**

4. **You should see the "prod Stage Editor" page**

5. **IMPORTANT: Copy the Invoke URL**
   - At the top, you'll see: **"Invoke URL: https://xxxxxxxxxx.execute-api.us-east-1.amazonaws.com/prod"**
   - **COPY THIS URL** - you'll need it!
   - Example: `https://abc123xyz.execute-api.us-east-1.amazonaws.com/prod`

---

### Part G: Test the API

Let's test if your API works!

1. **Open a new browser tab**

2. **Open Browser Console** (Press F12)

3. **Paste this code** (replace YOUR-API-URL with your Invoke URL):

```javascript
// Test POST - Create appointment
fetch('YOUR-API-URL/appointments', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    name: 'John Doe',
    phone: '9876543210',
    email: 'john@example.com',
    city: 'Anakapalli',
    hospital: 'Anakapalli Government Hospital',
    doctor: 'Dr. Venkata Rao',
    date: '2024-03-25',
    time: '10:00 AM',
    reason: 'Regular checkup'
  })
})
.then(r => r.json())
.then(data => console.log('✅ Success:', data))
.catch(err => console.error('❌ Error:', err));
```

4. **Press Enter**

5. **You should see:**
   ```
   ✅ Success: {
     success: true,
     message: "Appointment created successfully",
     data: { appointmentId: "APT-...", ... }
   }
   ```

6. **Test GET - Retrieve appointments:**

```javascript
fetch('YOUR-API-URL/appointments')
  .then(r => r.json())
  .then(data => console.log('✅ Appointments:', data))
  .catch(err => console.error('❌ Error:', err));
```

7. **You should see your appointment in the response!**

---

## ✅ Step 3 Complete!

Your API Gateway is now:
- ✅ Created
- ✅ Connected to Lambda
- ✅ CORS enabled
- ✅ Deployed to production
- ✅ Tested and working

---

## 📋 What You Have Now

```
React App
    ↓ (HTTPS)
API Gateway (https://xxx.execute-api.us-east-1.amazonaws.com/prod)
    ↓
Lambda Function (FamilyHealthAppointmentAPI)
    ↓
DynamoDB Table (FamilyHealthAppointments)
```

---

## 🎯 Next Step: Update Your React App

Now we need to:
1. Add your API URL to .env file
2. Update appointment booking page to use DynamoDB

**Continue to:** STEP_4_UPDATE_REACT_APP.md

---

## 🆘 Troubleshooting

### Issue: "Missing Authentication Token"
**Solution:** 
- Check the URL - make sure it ends with `/appointments`
- Correct: `https://xxx.execute-api.us-east-1.amazonaws.com/prod/appointments`
- Wrong: `https://xxx.execute-api.us-east-1.amazonaws.com/prod`

### Issue: "CORS error" in browser
**Solution:**
1. Go back to Part E
2. Make sure CORS is enabled
3. Redeploy API (Part F)

### Issue: "Internal Server Error"
**Solution:**
1. Check Lambda function has DynamoDB permissions
2. Check Lambda function code is deployed
3. Check CloudWatch logs for errors

### Issue: Can't find Lambda function when creating method
**Solution:**
1. Make sure you're in the same region (us-east-1)
2. Type the function name slowly - it should autocomplete
3. If still not found, go back and verify Lambda function exists

---

## 📸 Visual Checklist

After completing this step, you should have:

- [ ] API Gateway created (FamilyHealthAPI)
- [ ] /appointments resource created
- [ ] POST method added and connected to Lambda
- [ ] GET method added and connected to Lambda
- [ ] CORS enabled
- [ ] API deployed to "prod" stage
- [ ] Invoke URL copied
- [ ] Test POST successful
- [ ] Test GET successful

---

## 🎉 Excellent Work!

You now have a fully functional API! 

Your API URL is: `https://xxxxxxxxxx.execute-api.us-east-1.amazonaws.com/prod`

**Save this URL** - you'll need it in the next step!

**Continue to:** STEP_4_UPDATE_REACT_APP.md
