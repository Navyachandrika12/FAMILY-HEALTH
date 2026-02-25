# AWS Deployment Guide

Complete guide to deploy your healthcare app on AWS.

## Architecture

```
User → CloudFront → S3 (React App)
       ↓
User → S3 (Data Files - JSON)
```

## Prerequisites

- AWS Account
- AWS CLI installed and configured
- Node.js installed locally

## Step 1: Build the React App

```bash
npm install
npm run build
```

This creates a `dist` folder with your production build.

## Step 2: Create S3 Bucket for App

```bash
# Create bucket for the app
aws s3 mb s3://your-healthcare-app

# Enable static website hosting
aws s3 website s3://your-healthcare-app \
  --index-document index.html \
  --error-document index.html
```

## Step 3: Create S3 Bucket for Data

```bash
# Create bucket for data files
aws s3 mb s3://your-healthcare-app-data

# Upload data files
cd s3-data
aws s3 cp . s3://your-healthcare-app-data/data/ --recursive
```

## Step 4: Configure Data Bucket

Create `data-bucket-policy.json`:

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "PublicReadGetObject",
      "Effect": "Allow",
      "Principal": "*",
      "Action": "s3:GetObject",
      "Resource": "arn:aws:s3:::your-healthcare-app-data/data/*"
    }
  ]
}
```

Apply policy:

```bash
aws s3api put-bucket-policy \
  --bucket your-healthcare-app-data \
  --policy file://data-bucket-policy.json
```

Add CORS configuration (`data-cors.json`):

```json
{
  "CORSRules": [
    {
      "AllowedHeaders": ["*"],
      "AllowedMethods": ["GET"],
      "AllowedOrigins": ["*"],
      "ExposeHeaders": []
    }
  ]
}
```

Apply CORS:

```bash
aws s3api put-bucket-cors \
  --bucket your-healthcare-app-data \
  --cors-configuration file://data-cors.json
```

## Step 5: Upload React App

```bash
aws s3 sync dist/ s3://your-healthcare-app/ --delete
```

## Step 6: Create CloudFront Distribution

Create `cloudfront-config.json`:

```json
{
  "CallerReference": "healthcare-app-2024",
  "Comment": "Healthcare App Distribution",
  "DefaultRootObject": "index.html",
  "Origins": {
    "Quantity": 1,
    "Items": [
      {
        "Id": "S3-your-healthcare-app",
        "DomainName": "your-healthcare-app.s3.amazonaws.com",
        "S3OriginConfig": {
          "OriginAccessIdentity": ""
        }
      }
    ]
  },
  "DefaultCacheBehavior": {
    "TargetOriginId": "S3-your-healthcare-app",
    "ViewerProtocolPolicy": "redirect-to-https",
    "AllowedMethods": {
      "Quantity": 2,
      "Items": ["GET", "HEAD"]
    },
    "ForwardedValues": {
      "QueryString": false,
      "Cookies": {
        "Forward": "none"
      }
    },
    "MinTTL": 0
  },
  "CustomErrorResponses": {
    "Quantity": 1,
    "Items": [
      {
        "ErrorCode": 404,
        "ResponsePagePath": "/index.html",
        "ResponseCode": "200",
        "ErrorCachingMinTTL": 300
      }
    ]
  },
  "Enabled": true
}
```

Or use AWS Console:
1. Go to CloudFront
2. Create Distribution
3. Origin: your-healthcare-app.s3.amazonaws.com
4. Viewer Protocol Policy: Redirect HTTP to HTTPS
5. Custom Error Response: 404 → /index.html (200)

## Step 7: Update Environment Variables

After CloudFront is created, update your `.env`:

```
VITE_S3_BASE_URL=https://your-healthcare-app-data.s3.amazonaws.com/data
```

Rebuild and redeploy:

```bash
npm run build
aws s3 sync dist/ s3://your-healthcare-app/ --delete
```

## Step 8: Invalidate CloudFront Cache

```bash
aws cloudfront create-invalidation \
  --distribution-id YOUR_DISTRIBUTION_ID \
  --paths "/*"
```

## Cost Estimate

- S3 Storage: ~$0.023/GB/month
- S3 Requests: ~$0.0004/1000 GET requests
- CloudFront: ~$0.085/GB data transfer
- Total for MVP: $1-10/month (depending on traffic)

## Updating Data

To update healthcare data:

```bash
cd s3-data
# Edit JSON files
aws s3 cp hospitals.json s3://your-healthcare-app-data/data/hospitals.json
aws s3 cp bloodBanks.json s3://your-healthcare-app-data/data/bloodBanks.json
aws s3 cp scanCenters.json s3://your-healthcare-app-data/data/scanCenters.json
```

## Updating App

```bash
npm run build
aws s3 sync dist/ s3://your-healthcare-app/ --delete
aws cloudfront create-invalidation --distribution-id YOUR_DISTRIBUTION_ID --paths "/*"
```

## Custom Domain (Optional)

1. Register domain in Route 53
2. Request SSL certificate in ACM (us-east-1 region)
3. Add alternate domain name to CloudFront
4. Create Route 53 A record pointing to CloudFront

## Monitoring

Enable CloudWatch metrics:
- S3 request metrics
- CloudFront access logs
- Set up billing alerts

## Security Best Practices

1. Enable S3 bucket versioning
2. Enable CloudFront access logs
3. Use CloudFront signed URLs for sensitive data (future)
4. Enable AWS WAF for DDoS protection (optional)
5. Regular security audits with AWS Trusted Advisor
