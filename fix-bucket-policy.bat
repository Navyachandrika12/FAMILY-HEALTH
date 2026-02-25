@echo off
echo === Fixing S3 Bucket Policy ===
echo.

set BUCKET_NAME=familyhealth1
set AWS_REGION=us-east-1

echo Bucket: %BUCKET_NAME%
echo Region: %AWS_REGION%
echo.

REM Create temporary policy file with correct bucket name
echo {> bucket-policy-fixed.json
echo   "Version": "2012-10-17",>> bucket-policy-fixed.json
echo   "Statement": [>> bucket-policy-fixed.json
echo     {>> bucket-policy-fixed.json
echo       "Sid": "PublicReadGetObject",>> bucket-policy-fixed.json
echo       "Effect": "Allow",>> bucket-policy-fixed.json
echo       "Principal": "*",>> bucket-policy-fixed.json
echo       "Action": "s3:GetObject",>> bucket-policy-fixed.json
echo       "Resource": "arn:aws:s3:::%BUCKET_NAME%/*">> bucket-policy-fixed.json
echo     }>> bucket-policy-fixed.json
echo   ]>> bucket-policy-fixed.json
echo }>> bucket-policy-fixed.json

echo Step 1: Disabling Block Public Access...
aws s3api put-public-access-block --bucket %BUCKET_NAME% --public-access-block-configuration "BlockPublicAcls=false,IgnorePublicAcls=false,BlockPublicPolicy=false,RestrictPublicBuckets=false"

if %errorlevel% equ 0 (
    echo [OK] Public access settings updated
) else (
    echo [ERROR] Failed to update public access settings
    pause
    exit /b 1
)
echo.

echo Step 2: Applying bucket policy...
aws s3api put-bucket-policy --bucket %BUCKET_NAME% --policy file://bucket-policy-fixed.json

if %errorlevel% equ 0 (
    echo [OK] Bucket policy applied successfully
    del bucket-policy-fixed.json
) else (
    echo [ERROR] Failed to apply bucket policy
    echo.
    echo The policy file is saved as bucket-policy-fixed.json
    echo You can apply it manually in AWS Console:
    echo 1. Go to https://s3.console.aws.amazon.com/s3/buckets/%BUCKET_NAME%
    echo 2. Click Permissions tab
    echo 3. Scroll to Bucket Policy
    echo 4. Copy the content from bucket-policy-fixed.json
    pause
    exit /b 1
)
echo.

echo Step 3: Testing access...
curl https://%BUCKET_NAME%.s3.%AWS_REGION%.amazonaws.com/cities.json

echo.
echo === Done! ===
echo.
echo Your files should now be accessible at:
echo https://%BUCKET_NAME%.s3.%AWS_REGION%.amazonaws.com/cities.json
echo https://%BUCKET_NAME%.s3.%AWS_REGION%.amazonaws.com/hospitals.json
echo https://%BUCKET_NAME%.s3.%AWS_REGION%.amazonaws.com/bloodBanks.json
echo https://%BUCKET_NAME%.s3.%AWS_REGION%.amazonaws.com/scanCenters.json
echo.
pause
