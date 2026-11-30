@echo off
setlocal
title Amanoaoac Portal (shared on Wi-Fi)
cd /d "%~dp0"
set PHP=C:\xampp\php\php.exe
echo Run run-portal.bat at least once before using this.
echo.
echo Other devices on the SAME Wi-Fi can open the portal using one of these addresses:
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do echo    http://%%a:8000
echo.
echo (Remove the space after http:// if there is one. Allow PHP in Windows Firewall if asked.)
echo Everyone then uses ONE database on this PC, so uploads and requests are seen by all.
echo.
"%PHP%" artisan serve --host=0.0.0.0 --port=8000
pause
