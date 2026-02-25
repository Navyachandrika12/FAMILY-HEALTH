@echo off
echo ========================================
echo UPLOAD HOSPITALS.JSON TO S3
echo ========================================
echo.
echo This will upload the updated hospitals.json file to S3
echo File: s3-data/hospitals.json
echo Destination: s3://familyhealth1/hospitals.json
echo.
echo MANUAL UPLOAD STEPS:
echo 1. Go to AWS S3 Console: https://s3.console.aws.amazon.com/s3/buckets/familyhealth1
echo 2. Click the "Upload" button
echo 3. Click "Add files"
echo 4. Select the file: s3-data\hospitals.json
echo 5. Click "Upload" at the bottom
echo 6. Wait for upload to complete
echo 7. Hard refresh your browser (Ctrl+Shift+R)
echo.
echo ========================================
echo WHAT'S NEW IN THIS UPDATE:
echo ========================================
echo - Anakapalli: Now has 5 hospitals (added 2 more)
echo - Visakhapatnam: Now has 5 hospitals (added 2 more)
echo - Vijayawada: Now has 5 hospitals (added 2 more)
echo.
echo NEW HOSPITALS ADDED:
echo.
echo Anakapalli:
echo   4. Apollo Clinic Anakapalli
echo   5. Sree Ramachandra Nursing Home
echo.
echo Visakhapatnam:
echo   4. Apollo Hospital Visakhapatnam
echo   5. Queen's NRI Hospital
echo.
echo Vijayawada:
echo   4. Apollo Hospital Vijayawada
echo   5. Vijaya Hospital ^& Diagnostics
echo.
echo ========================================
pause
