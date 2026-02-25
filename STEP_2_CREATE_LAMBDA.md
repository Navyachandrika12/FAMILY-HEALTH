# STEP 2: Create Lambda Function

## ✅ Step 1 Complete
Your DynamoDB table is ready!

---

## 🚀 Now: Create Lambda Function (10 minutes)

### Part A: Create the Function

1. **Go to AWS Lambda Console**
   - Open: https://console.aws.amazon.com/lambda/
   - Make sure you're in the same region as your DynamoDB table (us-east-1)

2. **Click "Create function"** (orange button on the right)

3. **Choose "Author from scratch"** (should be selected by default)

4. **Fill in Basic Information:**
   ```
   Function name: FamilyHealthAppointmentAPI
   Runtime: Node.js 18.x (or latest Node.js version)
   Architecture: x86_64
   ```

5. **Expand "Change default execution role"**
   - Select: "Create a new role with basic Lambda permissions"

6. **Click "Create function"** (orange button at bottom)

7. **Wait for success message**: "Successfully created the function FamilyHealthAppointmentAPI"

---

### Part B: Add the Code

1. **You should now see the Lambda function page**
   - Look for the "Code" tab (should be selected)
   - You'll see a code editor with default code

2. **Delete ALL the default code**
   - Select all (Ctrl+A)
   - Delete

3. **Copy the Lambda code**
   - Open the file: `lambda/appointmentHandler.js` in your project
   - Copy ALL the code (Ctrl+A, Ctrl+C)

4. **Paste into Lambda editor**
   - Click in the Lambda code editor
   - Paste (Ctrl+V)

5. **Click "Deploy"** (orange button above the code editor)
   - Wait for "Successfully updated the function" message

---

### Part C: Add DynamoDB Permissions

This is IMPORTANT - Lambda needs permission to access DynamoDB!

1. **Click "Configuration" tab** (next to Code tab)

2. **Click "Permissions"** in the left sidebar

3. **Under "Execution role", click the role name**
   - It will look like: `FamilyHealthAppointmentAPI-role-xxxxx`
   - This opens IAM in a new tab

4. **In the IAM page:**
   - You should see "Permissions policies" section
   - Click **"Add permissions"** button
   - Select **"Attach policies"**

5. **Search for DynamoDB policy:**
   - In the search box, type: `DynamoDB`
   - Find and check: **"AmazonDynamoDBFullAccess"**
   - Click **"Add permissions"** button at bottom

6. **Verify permissions added:**
   - You should now see 2 policies:
     - AWSLambdaBasicExecutionRole (was there already)
     - AmazonDynamoDBFullAccess (just added)

7. **Close the IAM tab** and go back to Lambda tab

---

### Part D: Test the Lambda Function (Optional but Recommended)

1. **Go back to Lambda function page**
   - Click "Test" tab

2. **Create test event:**
   - Click "Create new event"
   - **Event name:** `TestCreateAppointment`
   - Replace the JSON with:

```json
{
  "httpMethod": "POST",
  "path": "/appointments",
  "body": "{\"name\":\"Test User\",\"phone\":\"1234567890\",\"email\":\"test@example.com\",\"city\":\"Anakapalli\",\"hospital\":\"Test Hospital\",\"doctor\":\"Dr. Test\",\"date\":\"2024-03-20\",\"time\":\"10:00 AM\",\"reason\":\"Test appointment\"}"
}
```

3. **Click "Save"**

4. **Click "Test"** button

5. **Check the result:**
   - You should see: "Execution result: succeeded"
   - In the response, look for:
     ```json
     {
       "statusCode": 201,
       "body": "{\"success\":true,\"message\":\"Appointment created successfully\"...}"
     }
     ```

6. **Verify in DynamoDB:**
   - Go to DynamoDB console
   - Click on your table: `FamilyHealthAppointments`
   - Click "Explore table items"
   - You should see 1 item (your test appointment)!

---

## ✅ Step 2 Complete!

Your Lambda function is now:
- ✅ Created
- ✅ Code deployed
- ✅ Has DynamoDB permissions
- ✅ Tested and working

---

## 📋 What You Have Now

```
DynamoDB Table (FamilyHealthAppointments)
    ↑
Lambda Function (FamilyHealthAppointmentAPI)
    - Can create appointments
    - Can read appointments
    - Can update appointments
    - Can delete appointments
```

---

## 🎯 Next Step: Create API Gateway

Now we need to create an API Gateway so your React app can call this Lambda function.

**Ready?** Open: `STEP_3_CREATE_API_GATEWAY.md`

Or continue below...

---

## 🆘 Troubleshooting

### Issue: "Cannot find module '@aws-sdk/client-dynamodb'"
**Solution:** This is normal! Lambda includes AWS SDK by default. The code will work.

### Issue: Test fails with "Access Denied"
**Solution:** 
1. Go back to Part C
2. Make sure you added AmazonDynamoDBFullAccess policy
3. Wait 1 minute for permissions to propagate
4. Try test again

### Issue: "Table not found"
**Solution:**
1. Check table name in code is: `FamilyHealthAppointments`
2. Check Lambda and DynamoDB are in same region (us-east-1)

### Issue: Can't find the role name
**Solution:**
1. In Lambda, click Configuration tab
2. Click Permissions in sidebar
3. Look for "Execution role" section
4. The role name is a blue link

---

## 📸 Visual Checklist

After completing this step, you should have:

- [ ] Lambda function created
- [ ] Function name: FamilyHealthAppointmentAPI
- [ ] Runtime: Node.js 18.x
- [ ] Code from appointmentHandler.js pasted and deployed
- [ ] AmazonDynamoDBFullAccess policy attached
- [ ] Test passed successfully
- [ ] Test appointment visible in DynamoDB table

---

## 🎉 Great Job!

You're halfway done! The hard part is over.

Next step is easier - we just need to create an API Gateway to expose this Lambda function to your React app.

**Continue to:** STEP_3_CREATE_API_GATEWAY.md
