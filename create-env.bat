@echo off
echo === Create .env File ===
echo.
echo After running setup-s3.bat, you should have received a bucket URL.
echo.
set /p BUCKET_NAME="Enter your S3 bucket name: "
set /p AWS_REGION="Enter your AWS region (default: us-east-1): "

if "%AWS_REGION%"=="" set AWS_REGION=us-east-1

echo VITE_S3_BASE_URL=https://%BUCKET_NAME%.s3.%AWS_REGION%.amazonaws.com/data > .env

echo.
echo [OK] .env file created!
echo.
echo Content:
type .env
echo.
echo You can now test your app with: npm run dev
echo.
pause
