@echo off
echo ========================================
echo   Upload New Cities Data to S3
echo ========================================
echo.
echo Adding: Visakhapatnam and Vijayawada
echo.

set BUCKET=familyhealth1

cd s3-data

echo [1/4] Uploading cities.json...
aws s3 cp cities.json s3://%BUCKET%/cities.json
if %errorlevel% equ 0 (echo     ✓ Success) else (echo     ✗ Failed)

echo [2/4] Uploading hospitals.json...
aws s3 cp hospitals.json s3://%BUCKET%/hospitals.json
if %errorlevel% equ 0 (echo     ✓ Success) else (echo     ✗ Failed)

echo [3/4] Uploading bloodBanks.json...
aws s3 cp bloodBanks.json s3://%BUCKET%/bloodBanks.json
if %errorlevel% equ 0 (echo     ✓ Success) else (echo     ✗ Failed)

echo [4/4] Uploading scanCenters.json...
aws s3 cp scanCenters.json s3://%BUCKET%/scanCenters.json
if %errorlevel% equ 0 (echo     ✓ Success) else (echo     ✗ Failed)

cd ..

echo.
echo ========================================
echo   Upload Complete!
echo ========================================
echo.
echo Your app now has 3 cities:
echo   - Anakapalli
echo   - Visakhapatnam
echo   - Vijayawada
echo.
echo Next: Refresh your browser (Ctrl+Shift+R)
echo.
pause
