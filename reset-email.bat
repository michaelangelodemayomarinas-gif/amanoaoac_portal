@echo off
title Amanoaoac Portal - Turn off email
cd /d "%~dp0"
echo This switches email OFF. Forgot password will show the code on screen again.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$p='.env'; $t=Get-Content $p -Raw; $t=[regex]::Replace($t,'(?m)^MAIL_MAILER=.*$','MAIL_MAILER=log'); Set-Content -Path $p -Value $t -NoNewline"
"C:\xampp\php\php.exe" artisan config:clear >nul 2>&1
echo Done. Restart START-PORTAL.bat.
pause
