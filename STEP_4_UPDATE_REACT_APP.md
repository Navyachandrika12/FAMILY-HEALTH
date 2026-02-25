# STEP 4: Update Your React App

## ✅ Steps 1, 2 & 3 Complete
- DynamoDB table ready ✅
- Lambda function ready ✅
- API Gateway ready ✅

---

## 🚀 Now: Connect React App to DynamoDB (5 minutes)

---

### Part A: Update .env File

1. **Open your project in VS Code**

2. **Open the `.env` file** (in project root)

3. **Add your API URL:**

```env
VITE_S3_BASE_URL=https://familyhealth1.s3.us-east-1.amazonaws.com
VITE_API_BASE_URL=https://YOUR-API-ID.execute-api.us-east-1.amazonaws.com/prod
```

**Replace `YOUR-API-ID`** with your actual API Gateway Invoke URL from Step 3!

Example:
```env
VITE_S3_BASE_URL=https://familyhealth1.s3.us-east-1.amazonaws.com
VITE_API_BASE_URL=https://abc123xyz.execute-api.us-east-1.amazonaws.com/prod
```

4. **Save the file** (Ctrl+S)

---

### Part B: Restart Development Server

The .env file is only read when the server starts, so we need to restart:

1. **Stop the current server:**
   - Go to terminal where `npm run dev` is running
   - Press **Ctrl+C**

2. **Start it again:**
   ```bash
   npm run dev
   ```

3. **Wait for:** `Local: http://localhost:5173`

---

### Part C: Update Appointment Booking Page

Now let's update the appointment booking to save to DynamoDB!

1. **Open:** `src/pages/AppointmentBooking.tsx`

2. **Add import at the top** (after existing imports):

```typescript
import { appointmentService } from "@/services/appointmentService";
```

3. **Find the `handleSubmit` function** (around line 50-80)

4. **Replace the entire `handleSubmit` function** with this:

```typescript
const handleSubmit = async (e: React.FormEvent) => {
  e.preventDefault();
  setIsSubmitting(true);

  try {
    // Save to DynamoDB via API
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

    if (result.success && result.data) {
      // Show success popup with appointment details
      alert(
        `✅ Appointment Booked Successfully!\n\n` +
        `Appointment ID: ${result.data.appointmentId}\n` +
        `Name: ${formData.name}\n` +
        `Phone: ${formData.phone}\n` +
        `Hospital: ${formData.hospital}\n` +
        `Doctor: ${formData.doctor}\n` +
        `Date: ${formData.date}\n` +
        `Time: ${formData.time}\n\n` +
        `Your appointment has been saved to the database!`
      );

      // Show toast notification
      toast({
        title: "Appointment Booked!",
        description: `Your appointment with ${formData.doctor} has been confirmed.`,
      });

      // Show success banner
      setShowSuccess(true);

      // Reset form after 3 seconds
      setTimeout(() => {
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
        setShowSuccess(false);
      }, 3000);
    } else {
      // Show error message
      alert(`❌ Error: ${result.message || "Failed to book appointment"}`);
      toast({
        title: "Booking Failed",
        description: result.message || "Please try again",
        variant: "destructive",
      });
    }
  } catch (error) {
    console.error("Error booking appointment:", error);
    alert(`❌ Error: ${error instanceof Error ? error.message : "Failed to book appointment"}`);
    toast({
      title: "Booking Failed",
      description: "Please check your internet connection and try again",
      variant: "destructive",
    });
  } finally {
    setIsSubmitting(false);
  }
};
```

5. **Save the file** (Ctrl+S)

---

### Part D: Test the Integration

1. **Open your app:** http://localhost:5173

2. **Click "Book Appointment"** in the navbar

3. **Fill in the form:**
   - Name: Your name
   - Phone: Your phone
   - Email: Your email
   - City: Select any city
   - Hospital: Select a hospital
   - Doctor: Select a doctor
   - Date: Pick a date
   - Time: Pick a time
   - Reason: Type something

4. **Click "Book Appointment" button**

5. **You should see:**
   - ✅ Success popup with appointment ID
   - ✅ Toast notification
   - ✅ Green success banner
   - ✅ Form resets after 3 seconds

6. **Verify in DynamoDB:**
   - Go to DynamoDB console
   - Click your table: `FamilyHealthAppointments`
   - Click "Explore table items"
   - You should see your appointment!

---

## ✅ Step 4 Complete!

Your React app is now:
- ✅ Connected to DynamoDB
- ✅ Saving appointments to database
- ✅ Showing success messages
- ✅ Fully functional!

---

## 🎉 CONGRATULATIONS!

You've successfully integrated DynamoDB into your project!

### What You've Built:

```
User fills form
    ↓
React App (localhost:5173)
    ↓
API Gateway (https://xxx.execute-api.us-east-1.amazonaws.com/prod)
    ↓
Lambda Function (FamilyHealthAppointmentAPI)
    ↓
DynamoDB Table (FamilyHealthAppointments)
    ↓
Appointment Saved! ✅
```

### Your App Now Has:

**S3 (Static Data):**
- ✅ Hospitals (21 total)
- ✅ Blood Banks (15 total)
- ✅ Scan Centers (15 total)
- ✅ Pharmacies (16 total)

**DynamoDB (Dynamic Data):**
- ✅ Appointment Bookings
- ✅ Real-time storage
- ✅ Scalable database
- ✅ Professional architecture

---

## 🚀 Next Steps (Optional Enhancements)

### 1. View Appointments Page

Create a page to view all appointments:

```typescript
// src/pages/ViewAppointments.tsx
import { useQuery } from "@tanstack/react-query";
import { appointmentService } from "@/services/appointmentService";

export default function ViewAppointments() {
  const { data, isLoading } = useQuery({
    queryKey: ["appointments"],
    queryFn: async () => {
      const result = await appointmentService.getAllAppointments();
      return result.data || [];
    },
  });

  if (isLoading) return <div>Loading...</div>;

  return (
    <div className="container mx-auto p-6">
      <h1 className="text-3xl font-bold mb-6">All Appointments</h1>
      <div className="space-y-4">
        {data?.map((apt: any) => (
          <div key={apt.appointmentId} className="border p-4 rounded">
            <p><strong>ID:</strong> {apt.appointmentId}</p>
            <p><strong>Name:</strong> {apt.name}</p>
            <p><strong>Hospital:</strong> {apt.hospital}</p>
            <p><strong>Doctor:</strong> {apt.doctor}</p>
            <p><strong>Date:</strong> {apt.date} at {apt.time}</p>
            <p><strong>Status:</strong> {apt.status}</p>
          </div>
        ))}
      </div>
    </div>
  );
}
```

### 2. Add Email Notifications

Use AWS SES to send confirmation emails.

### 3. Add User Authentication

Use AWS Cognito for user login.

### 4. Add Appointment Cancellation

Allow users to cancel appointments.

---

## 🆘 Troubleshooting

### Issue: "Failed to fetch" error
**Solution:**
1. Check .env has correct API URL
2. Check API URL doesn't have trailing slash
3. Restart dev server: `npm run dev`

### Issue: Appointments not saving
**Solution:**
1. Open browser console (F12)
2. Check for error messages
3. Verify API URL in .env
4. Test API directly using browser console

### Issue: "CORS error"
**Solution:**
1. Go back to API Gateway
2. Enable CORS on /appointments resource
3. Redeploy API

### Issue: Success message but no data in DynamoDB
**Solution:**
1. Check Lambda CloudWatch logs
2. Verify Lambda has DynamoDB permissions
3. Check table name matches in Lambda code

---

## 📊 Cost Summary

Your complete setup costs:

- **S3:** $0.01/month (storage)
- **DynamoDB:** $0/month (free tier)
- **Lambda:** $0/month (free tier)
- **API Gateway:** $0/month (free tier)

**Total: ~$0.01/month** 🎉

---

## 📁 Files Created

Your project now has these new files:

1. `src/services/dynamoService.ts` - API communication
2. `src/services/appointmentService.ts` - Appointment management
3. `lambda/appointmentHandler.js` - Lambda function code
4. `.env` - Updated with API URL

---

## 🎯 What You've Learned

- ✅ Creating DynamoDB tables
- ✅ Writing Lambda functions
- ✅ Setting up API Gateway
- ✅ Connecting React to AWS services
- ✅ Building serverless applications
- ✅ Professional cloud architecture

---

## 🎉 You're Done!

Your Family Health Hub now has:
- Professional database (DynamoDB)
- Serverless backend (Lambda)
- RESTful API (API Gateway)
- Modern frontend (React)
- Cloud storage (S3)

This is a production-ready, scalable healthcare application!

**Great job!** 🏥🚀
