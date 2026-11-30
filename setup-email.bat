@echo off
title Amanoaoac Portal - Email setup (Gmail)
cd /d "%~dp0"
echo === Email setup for the 6-digit Forgot Password code ===
echo.
echo You need a Gmail account with 2-Step Verification ON and an "App password".
echo Create one at: https://myaccount.google.com/apppasswords  (16 letters)
echo.
set /p GMAIL=Gmail address of the barangay (e.g. amanoaoacportal@gmail.com): 
set /p APPPASS=16-letter App password (spaces are OK): 
if "%GMAIL%"=="" ( echo No email entered. & pause & exit /b 1 )
if "%APPPASS%"=="" ( echo No app password entered. & pause & exit /b 1 )
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0setup-email.ps1" -Gmail "%GMAIL%" -AppPass "%APPPASS%"
"C:\xampp\php\php.exe" artisan config:clear >nul 2>&1
echo.
echo Sending a test email to %GMAIL% ...
"C:\xampp\php\php.exe" artisan portal:test-email "%GMAIL%"
if errorlevel 1 (
    echo.
    echo The test email FAILED. Run this file again and re-type the Gmail address and App password.
    echo Until email works, Forgot password shows the code on screen instead.
    pause & exit /b 1
)
echo.
echo Done! Forgot password codes will now be sent by email.
echo Close the portal window, then run START-PORTAL.bat again.
pause
