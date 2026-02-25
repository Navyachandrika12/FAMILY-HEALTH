@echo off
echo === Uploading Anakapalli Data to S3 ===
echo.

set BUCKET_NAME=familyhealth1

echo Uploading updated JSON files to S3...
echo.

cd s3-data

echo [1/4] Uploading cities.json...
aws s3 cp cities.json s3://%BUCKET_NAME%/cities.json --content-type "application/json"

echo [2/4] Uploading hospitals.json...
aws s3 cp hospitals.json s3://%BUCKET_NAME%/hospitals.json --content-type "application/json"

echo [3/4] Uploading bloodBanks.json...
aws s3 cp bloodBanks.json s3://%BUCKET_NAME%/bloodBanks.json --content-type "application/json"

echo [4/4] Uploading scanCenters.json...
aws s3 cp scanCenters.json s3://%BUCKET_NAME%/scanCenters.json --content-type "application/json"

cd ..

echo.
echo === Upload Complete! ===
echo.
echo Your app now shows Anakapalli data.
echo.
echo Next steps:
echo 1. Refresh your browser: http://localhost:8081
echo 2. You should see Anakapalli hospitals, blood banks, and scan centers
echo.
pause
