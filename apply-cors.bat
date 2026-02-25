@echo off
echo === Apply CORS Configuration to S3 Bucket ===
echo.

set BUCKET_NAME=familyhealth1

echo Bucket: %BUCKET_NAME%
echo.

REM Check if cors-config.json exists
if not exist "s3-data\cors-config.json" (
    echo Creating CORS configuration file...
    echo [> s3-data\cors-config.json
    echo   {>> s3-data\cors-config.json
    echo     "AllowedHeaders": ["*"],>> s3-data\cors-config.json
    echo     "AllowedMethods": ["GET", "HEAD"],>> s3-data\cors-config.json
    echo     "AllowedOrigins": ["*"],>> s3-data\cors-config.json
    echo     "ExposeHeaders": ["ETag"],>> s3-data\cors-config.json
    echo     "MaxAgeSeconds": 3600>> s3-data\cors-config.json
    echo   }>> s3-data\cors-config.json
    echo ]>> s3-data\cors-config.json
)

echo Applying CORS configuration...
aws s3api put-bucket-cors --bucket %BUCKET_NAME% --cors-configuration file://s3-data/cors-config.json

if %errorlevel% equ 0 (
    echo.
    echo [OK] CORS configuration applied successfully!
    echo.
    echo Your app should now work without CORS errors.
    echo.
    echo Next steps:
    echo 1. Go to your browser: http://localhost:8081
    echo 2. Refresh the page (F5 or Ctrl+R)
    echo 3. Click on "Nearby Hospitals"
    echo 4. Data should load from S3!
    echo.
) else (
    echo.
    echo [ERROR] Failed to apply CORS configuration
    echo.
    echo AWS CLI might not be configured or accessible.
    echo Please follow the manual steps in FIX_CORS.md
    echo.
)

pause
