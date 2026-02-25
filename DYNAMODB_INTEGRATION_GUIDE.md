# Add DynamoDB to Your Project - Complete Guide

## 🎯 Goal
Add DynamoDB as an additional data source alongside S3 (not replacing it).

---

## 📋 Overview

### What We'll Do:
1. Create DynamoDB tables in AWS
2. Add appointment booking storage (DynamoDB)
3. Keep existing data (hospitals, blood banks, etc.) in S3
4. Create API with AWS Lambda + API Gateway
5. Update frontend to use both S3 and DynamoDB

### Architecture:
```
Frontend (React)
    ├── S3 (Read-only data: hospitals, blood banks, etc.)
    └── DynamoDB via API Gateway (Read/Write: appointments, user data)
```

---

## 🚀 Step-by-Step Implementation

### PHASE 1: Setup DynamoDB Tables

#### Step 1: Create DynamoDB Table for Appointments

1. Go to AWS Console: https://console.aws.amazon.com/dynamodb/
2. Click "Create table"
3. Configure:
   - **Table name:** `FamilyHealthAppointments`
   - **Partition key:** `appointmentId` (String)
   - **Sort key:** `timestamp` (Number)
   - **Table settings:** Use default settings
4. Click "Create table"
5. Wait for table to be created (Status: Active)

#### Step 2: Create Additional Tables (Optional)

**For User Feedback:**
- **Table name:** `FamilyHealthFeedback`
- **Partition key:** `feedbackId` (String)
- **Sort key:** `timestamp` (Number)

**For User Profiles:**
- **Table name:** `FamilyHealthUsers`
- **Partition key:** `userId` (String)

---

### PHASE 2: Create Lambda Functions

#### Step 1: Create Lambda Function for Appointments

1. Go to AWS Lambda: https://console.aws.amazon.com/lambda/
2. Click "Create function"
3. Configure:
   - **Function name:** `FamilyHealthAppointmentAPI`
   - **Runtime:** Node.js 18.x
   - **Architecture:** x86_64
4. Click "Create function"

#### Step 2: Add Lambda Code

Replace the default code with this:

```javascript
const { DynamoDBClient } = require("@aws-sdk/client-dynamodb");
const { DynamoDBDocumentClient, PutCommand, GetCommand, ScanCommand, QueryCommand } = require("@aws-sdk/lib-dynamodb");

const client = new DynamoDBClient({ region: "us-east-1" });
const docClient = DynamoDBDocumentClient.from(client);

const TABLE_NAME = "FamilyHealthAppointments";

exports.handler = async (event) => {
    // Enable CORS
    const headers = {
        "Access-Control-Allow-Origin": "*",
        "Access-Control-Allow-Headers": "Content-Type",
        "Access-Control-Allow-Methods": "GET, POST, PUT, DELETE, OPTIONS"
    };

    // Handle preflight OPTIONS request
    if (event.httpMethod === "OPTIONS") {
        return {
            statusCode: 200,
            headers,
            body: ""
        };
    }

    try {
        const method = event.httpMethod;
        const path = event.path;

        // POST /appointments - Create new appointment
        if (method === "POST" && path === "/appointments") {
            const body = JSON.parse(event.body);
            const appointmentId = `APT-${Date.now()}-${Math.random().toString(36).substr(2, 9)}`;
            
            const item = {
                appointmentId,
                timestamp: Date.now(),
                ...body,
                status: "pending",
                createdAt: new Date().toISOString()
            };

            await docClient.send(new PutCommand({
                TableName: TABLE_NAME,
                Item: item
            }));

            return {
                statusCode: 201,
                headers,
                body: JSON.stringify({
                    success: true,
                    message: "Appointment created successfully",
                    data: item
                })
            };
        }

        // GET /appointments - Get all appointments
        if (method === "GET" && path === "/appointments") {
            const result = await docClient.send(new ScanCommand({
                TableName: TABLE_NAME
            }));

            return {
                statusCode: 200,
                headers,
                body: JSON.stringify({
                    success: true,
                    data: result.Items || []
                })
            };
        }

        // GET /appointments/{id} - Get specific appointment
        if (method === "GET" && path.startsWith("/appointments/")) {
            const appointmentId = path.split("/")[2];
            
            const result = await docClient.send(new GetCommand({
                TableName: TABLE_NAME,
                Key: { appointmentId }
            }));

            if (!result.Item) {
                return {
                    statusCode: 404,
                    headers,
                    body: JSON.stringify({
                        success: false,
                        message: "Appointment not found"
                    })
                };
            }

            return {
                statusCode: 200,
                headers,
                body: JSON.stringify({
                    success: true,
                    data: result.Item
                })
            };
        }

        // Method not allowed
        return {
            statusCode: 405,
            headers,
            body: JSON.stringify({
                success: false,
                message: "Method not allowed"
            })
        };

    } catch (error) {
        console.error("Error:", error);
        return {
            statusCode: 500,
            headers,
            body: JSON.stringify({
                success: false,
                message: "Internal server error",
                error: error.message
            })
        };
    }
};
```

#### Step 3: Add DynamoDB Permissions to Lambda

1. In Lambda function page, click "Configuration" tab
2. Click "Permissions" in left sidebar
3. Click on the role name (opens IAM)
4. Click "Add permissions" → "Attach policies"
5. Search for "AmazonDynamoDBFullAccess"
6. Select it and click "Add permissions"

---

### PHASE 3: Create API Gateway

#### Step 1: Create REST API

1. Go to API Gateway: https://console.aws.amazon.com/apigateway/
2. Click "Create API"
3. Choose "REST API" (not private)
4. Click "Build"
5. Configure:
   - **API name:** `FamilyHealthAPI`
   - **Description:** API for Family Health Hub
   - **Endpoint Type:** Regional
6. Click "Create API"

#### Step 2: Create Resources and Methods

**Create /appointments resource:**
1. Click "Actions" → "Create Resource"
2. **Resource Name:** appointments
3. **Resource Path:** /appointments
4. Enable CORS: Check "Enable API Gateway CORS"
5. Click "Create Resource"

**Add POST method:**
1. Select /appointments resource
2. Click "Actions" → "Create Method"
3. Select "POST" from dropdown
4. Click checkmark
5. Configure:
   - **Integration type:** Lambda Function
   - **Lambda Function:** FamilyHealthAppointmentAPI
6. Click "Save"
7. Click "OK" to give permission

**Add GET method:**
1. Select /appointments resource
2. Click "Actions" → "Create Method"
3. Select "GET"
4. Configure same as POST
5. Click "Save"

**Enable CORS:**
1. Select /appointments resource
2. Click "Actions" → "Enable CORS"
3. Click "Enable CORS and replace existing CORS headers"
4. Click "Yes, replace existing values"

#### Step 3: Deploy API

1. Click "Actions" → "Deploy API"
2. **Deployment stage:** [New Stage]
3. **Stage name:** prod
4. Click "Deploy"
5. Copy the "Invoke URL" (e.g., https://abc123.execute-api.us-east-1.amazonaws.com/prod)

---

### PHASE 4: Update Frontend

#### Step 1: Install AWS SDK (Optional - if you want direct access)

```bash
npm install @aws-sdk/client-dynamodb @aws-sdk/lib-dynamodb
```

#### Step 2: Update .env File

Add your API Gateway URL:

```env
VITE_S3_BASE_URL=https://familyhealth1.s3.us-east-1.amazonaws.com
VITE_API_BASE_URL=https://your-api-id.execute-api.us-east-1.amazonaws.com/prod
```

#### Step 3: Create DynamoDB Service

I'll create this file for you in the next step.

---

## 📁 Files I'll Create

1. `src/services/dynamoService.ts` - DynamoDB API service
2. `src/services/appointmentService.ts` - Appointment management
3. `lambda/appointmentHandler.js` - Lambda function code
4. `dynamodb-setup.md` - Detailed DynamoDB setup
5. `API_GATEWAY_SETUP.md` - API Gateway configuration

---

## 🎯 Use Cases

### S3 (Read-only data):
- Hospitals list
- Blood banks list
- Scan centers list
- Pharmacies list
- Cities list

### DynamoDB (Read/Write data):
- Appointment bookings
- User feedback
- User profiles
- Search history
- Favorites

---

## 💰 Cost Estimate

### DynamoDB:
- Free tier: 25 GB storage, 25 read/write units
- Your usage: ~$0-5/month (very low traffic)

### Lambda:
- Free tier: 1M requests/month
- Your usage: ~$0/month (within free tier)

### API Gateway:
- Free tier: 1M API calls/month
- Your usage: ~$0/month (within free tier)

**Total: ~$0-5/month** (mostly free tier)

---

## ✅ Benefits of This Approach

1. **Keep S3 for static data** - Fast, cheap, simple
2. **Use DynamoDB for dynamic data** - Real-time updates
3. **Best of both worlds** - Optimal performance and cost
4. **Scalable** - Can handle growth
5. **Professional** - Industry-standard architecture

---

## 🚀 Next Steps

1. Follow Phase 1 to create DynamoDB tables
2. Follow Phase 2 to create Lambda function
3. Follow Phase 3 to create API Gateway
4. I'll create the frontend code for you
5. Test the integration

Ready to proceed? I'll create the frontend service files next!
