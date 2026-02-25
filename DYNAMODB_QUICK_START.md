# DynamoDB Quick Start Guide

## 🎯 What You'll Build
Add appointment booking with DynamoDB while keeping S3 for hospital data.

---

## 📋 3 Simple Steps

### STEP 1: Create DynamoDB Table (5 minutes)

1. Go to: https://console.aws.amazon.com/dynamodb/
2. Click **"Create table"**
3. Fill in:
   - **Table name:** `FamilyHealthAppointments`
   - **Partition key:** `appointmentId` (String)
   - **Sort key:** `timestamp` (Number)
4. Click **"Create table"**
5. Wait until Status shows **"Active"**

✅ Done! Your database is ready.

---

### STEP 2: Create Lambda Function (10 minutes)

#### 2.1 Create Function
1. Go to: https://console.aws.amazon.com/lambda/
2. Click **"Create function"**
3. Fill in:
   - **Function name:** `FamilyHealthAppointmentAPI`
   - **Runtime:** Node.js 18.x
4. Click **"Create function"**

#### 2.2 Add Code
1. Delete the default code
2. Copy code from `lambda/appointmentHandler.js`
3. Paste into Lambda editor
4. Click **"Deploy"**

#### 2.3 Add Permissions
1. Click **"Configuration"** tab
2. Click **"Permissions"** in sidebar
3. Click the role name (opens IAM)
4. Click **"Add permissions"** → **"Attach policies"**
5. Search: `AmazonDynamoDBFullAccess`
6. Select it and click **"Add permissions"**

✅ Done! Your API function is ready.

---

### STEP 3: Create API Gateway (10 minutes)

#### 3.1 Create API
1. Go to: https://console.aws.amazon.com/apigateway/
2. Click **"Create API"**
3. Choose **"REST API"** → Click **"Build"**
4. Fill in:
   - **API name:** `FamilyHealthAPI`
   - **Endpoint Type:** Regional
5. Click **"Create API"**

#### 3.2 Create Resource
1. Click **"Actions"** → **"Create Resource"**
2. Fill in:
   - **Resource Name:** `appointments`
   - **Resource Path:** `/appointments`
   - Check **"Enable API Gateway CORS"**
3. Click **"Create Resource"**

#### 3.3 Add POST Method
1. Select `/appointments` resource
2. Click **"Actions"** → **"Create Method"**
3. Select **"POST"** from dropdown → Click ✓
4. Fill in:
   - **Integration type:** Lambda Function
   - **Lambda Function:** `FamilyHealthAppointmentAPI`
5. Click **"Save"** → Click **"OK"**

#### 3.4 Add GET Method
1. Select `/appointments` resource
2. Click **"Actions"** → **"Create Method"**
3. Select **"GET"** → Click ✓
4. Same settings as POST
5. Click **"Save"** → Click **"OK"**

#### 3.5 Enable CORS
1. Select `/appointments` resource
2. Click **"Actions"** → **"Enable CORS"**
3. Click **"Enable CORS and replace existing CORS headers"**
4. Click **"Yes, replace existing values"**

#### 3.6 Deploy API
1. Click **"Actions"** → **"Deploy API"**
2. **Deployment stage:** [New Stage]
3. **Stage name:** `prod`
4. Click **"Deploy"**
5. **COPY THE INVOKE URL** (looks like: https://abc123.execute-api.us-east-1.amazonaws.com/prod)

✅ Done! Your API is live.

---

## 🔧 Update Your Project

### Update .env File
Add your API URL to `.env`:

```env
VITE_S3_BASE_URL=https://familyhealth1.s3.us-east-1.amazonaws.com
VITE_API_BASE_URL=https://YOUR-API-ID.execute-api.us-east-1.amazonaws.com/prod
```

Replace `YOUR-API-ID` with your actual API Gateway URL.

---

## 🧪 Test It

### Test 1: Create Appointment (Using Browser Console)

1. Open your app: http://localhost:5173
2. Press F12 to open console
3. Paste this code:

```javascript
fetch('https://YOUR-API-ID.execute-api.us-east-1.amazonaws.com/prod/appointments', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    name: 'Test User',
    phone: '1234567890',
    email: 'test@example.com',
    city: 'Anakapalli',
    hospital: 'Test Hospital',
    doctor: 'Dr. Test',
    date: '2024-03-20',
    time: '10:00 AM',
    reason: 'Test appointment'
  })
})
.then(r => r.json())
.then(data => console.log('Success:', data))
.catch(err => console.error('Error:', err));
```

4. Press Enter
5. You should see: `Success: { success: true, message: "Appointment created successfully", data: {...} }`

### Test 2: Get All Appointments

```javascript
fetch('https://YOUR-API-ID.execute-api.us-east-1.amazonaws.com/prod/appointments')
  .then(r => r.json())
  .then(data => console.log('Appointments:', data))
  .catch(err => console.error('Error:', err));
```

You should see your test appointment!

---

## 🎨 Update Appointment Booking Page

Now update your appointment booking to use DynamoDB:

### Option A: Update Existing Page

Open `src/pages/AppointmentBooking.tsx` and add this import:

```typescript
import { appointmentService } from "@/services/appointmentService";
```

Replace the form submit handler with:

```typescript
const handleSubmit = async (e: React.FormEvent) => {
  e.preventDefault();
  
  // Save to DynamoDB
  const result = await appointmentService.createAppointment({
    name: formData.name,
    phone: formData.phone,
    email: formData.email,
    city: selectedCity,
    hospital: formData.hospital,
    doctor: formData.doctor,
    date: formData.date,
    time: formData.time,
    reason: formData.reason,
  });

  if (result.success) {
    // Show success message
    alert(`Appointment Booked Successfully!\n\nAppointment ID: ${result.data?.appointmentId}\nName: ${formData.name}\nHospital: ${formData.hospital}\nDoctor: ${formData.doctor}\nDate: ${formData.date}\nTime: ${formData.time}`);
    
    // Reset form
    setFormData({
      name: "",
      phone: "",
      email: "",
      hospital: "",
      doctor: "",
      date: "",
      time: "",
      reason: "",
    });
  } else {
    alert(`Error: ${result.message}`);
  }
};
```

---

## ✅ What You've Achieved

Now your app has:

### S3 (Static Data):
- ✅ Hospitals list
- ✅ Blood banks list
- ✅ Scan centers list
- ✅ Pharmacies list

### DynamoDB (Dynamic Data):
- ✅ Appointment bookings
- ✅ Real-time storage
- ✅ Scalable database
- ✅ Professional architecture

---

## 📊 Architecture

```
User Browser
    ↓
React App (localhost:5173)
    ↓
    ├── S3 (Read hospitals, blood banks, etc.)
    └── API Gateway → Lambda → DynamoDB (Save appointments)
```

---

## 💰 Cost

- **DynamoDB:** Free tier (25GB, 25 units) - $0/month
- **Lambda:** Free tier (1M requests) - $0/month
- **API Gateway:** Free tier (1M calls) - $0/month

**Total: $0/month** (within free tier)

---

## 🚀 Next Steps

1. ✅ Test appointment creation
2. ✅ View appointments in DynamoDB console
3. ✅ Add appointment history page
4. ✅ Add appointment cancellation
5. ✅ Add email notifications (optional)

---

## 🆘 Troubleshooting

### Error: "Failed to fetch"
- Check API URL in .env
- Check CORS is enabled
- Check Lambda has DynamoDB permissions

### Error: "Internal server error"
- Check Lambda logs in CloudWatch
- Check DynamoDB table name matches
- Check Lambda has correct permissions

### Appointments not saving
- Check .env has correct API URL
- Check browser console for errors
- Test API directly using browser console

---

## 📞 Need Help?

Check these files:
- `DYNAMODB_INTEGRATION_GUIDE.md` - Detailed guide
- `lambda/appointmentHandler.js` - Lambda code
- `src/services/appointmentService.ts` - Frontend service

---

## 🎉 Success!

You now have a professional healthcare app with:
- Static data from S3
- Dynamic appointments in DynamoDB
- Scalable architecture
- Production-ready setup

Great job! 🏥
