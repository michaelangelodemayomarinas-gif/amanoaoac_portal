@echo off
setlocal
title Amanoaoac Portal - RESET ALL DATA
cd /d "%~dp0"
set PHP=C:\xampp\php\php.exe
echo ============================================================
echo  WARNING: This DELETES ALL portal data and cannot be undone:
echo   - every citizen account, request, booking and feedback
echo   - announcements, uploaded photos, notifications, activity log
echo   - admin accounts you created (only ramos and rdizon remain)
echo  Services, hotlines and evacuation centers go back to default.
echo ============================================================
set /p ok=Type DELETE ALL to continue: 
if /i not "%ok%"=="DELETE ALL" ( echo Cancelled. Nothing was changed. & pause & exit /b 0 )
"%PHP%" artisan migrate:fresh --seed --force
if exist "storage\app\public\announcements" rmdir /s /q "storage\app\public\announcements"
if exist "storage\app\private\feedback" rmdir /s /q "storage\app\private\feedback"
"%PHP%" artisan cache:clear >nul 2>&1
echo Done. The portal is now empty.
pause
