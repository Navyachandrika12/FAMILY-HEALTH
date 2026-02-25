@echo off
echo ========================================
echo UPLOAD ALL UPDATED DATA FILES TO S3
echo ========================================
echo.
echo This will guide you to upload ALL updated JSON files to S3
echo.
echo FILES TO UPLOAD:
echo 1. hospitals.json (7 hospitals per city - 21 total)
echo 2. bloodBanks.json (5 blood banks per city - 15 total)
echo 3. scanCenters.json (5 scan centers per city - 15 total)
echo 4. pharmacies.json (5-6 pharmacies per city - 16 total)
echo.
echo ========================================
echo MANUAL UPLOAD STEPS:
echo ========================================
echo.
echo 1. Go to AWS S3 Console:
echo    https://s3.console.aws.amazon.com/s3/buckets/familyhealth1
echo.
echo 2. Click the "Upload" button
echo.
echo 3. Click "Add files"
echo.
echo 4. Select ALL 4 files from s3-data folder:
echo    - hospitals.json
echo    - bloodBanks.json
echo    - scanCenters.json
echo    - pharmacies.json
echo.
echo 5. Click "Upload" at the bottom
echo.
echo 6. Wait for "Upload succeeded" message
echo.
echo 7. Hard refresh your browser: Ctrl+Shift+R
echo.
echo ========================================
echo WHAT'S NEW:
echo ========================================
echo.
echo HOSPITALS (21 total - was 15):
echo   Anakapalli: 7 hospitals (+2)
echo   Visakhapatnam: 7 hospitals (+2)
echo   Vijayawada: 7 hospitals (+2)
echo.
echo BLOOD BANKS (15 total - was 9):
echo   Anakapalli: 5 blood banks (+2)
echo   Visakhapatnam: 5 blood banks (+2)
echo   Vijayawada: 5 blood banks (+2)
echo.
echo SCAN CENTERS (15 total - was 9):
echo   Anakapalli: 5 scan centers (+2)
echo   Visakhapatnam: 5 scan centers (+2)
echo   Vijayawada: 5 scan centers (+2)
echo.
echo PHARMACIES (16 total - was 11):
echo   Anakapalli: 5 pharmacies (+2)
echo   Visakhapatnam: 6 pharmacies (+2)
echo   Vijayawada: 6 pharmacies (+2)
echo.
echo ========================================
pause
