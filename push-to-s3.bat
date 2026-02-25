@echo off
echo ========================================
echo   Push Anakapalli Files to S3
echo ========================================
echo.

set BUCKET=familyhealth1

echo Checking AWS CLI...
aws --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] AWS CLI not found!
    echo.
    echo Please use the AWS Console method instead:
    echo 1. Go to: https://console.aws.amazon.com/s3/buckets/familyhealth1
    echo 2. Click Upload
    echo 3. Select the 4 JSON files from s3-data folder
    echo.
    pause
    exit /b 1
)

echo AWS CLI found!
echo.
echo Uploading files to s3://%BUCKET%/
echo.

cd s3-data

echo [1/4] Uploading cities.json...
aws s3 cp cities.json s3://%BUCKET%/cities.json
if %errorlevel% equ 0 (
    echo     ✓ cities.json uploaded
) else (
    echo     ✗ Failed to upload cities.json
)

echo [2/4] Uploading hospitals.json...
aws s3 cp hospitals.json s3://%BUCKET%/hospitals.json
if %errorlevel% equ 0 (
    echo     ✓ hospitals.json uploaded
) else (
    echo     ✗ Failed to upload hospitals.json
)

echo [3/4] Uploading bloodBanks.json...
aws s3 cp bloodBanks.json s3://%BUCKET%/bloodBanks.json
if %errorlevel% equ 0 (
    echo     ✓ bloodBanks.json uploaded
) else (
    echo     ✗ Failed to upload bloodBanks.json
)

echo [4/4] Uploading scanCenters.json...
aws s3 cp scanCenters.json s3://%BUCKET%/scanCenters.json
if %errorlevel% equ 0 (
    echo     ✓ scanCenters.json uploaded
) else (
    echo     ✗ Failed to upload scanCenters.json
)

cd ..

echo.
echo ========================================
echo   Upload Complete!
echo ========================================
echo.
echo Your Anakapalli data is now in S3!
echo.
echo Next steps:
echo 1. Go to: http://localhost:8081
echo 2. Refresh the page (F5)
echo 3. You should see Anakapalli data!
echo.
pause
