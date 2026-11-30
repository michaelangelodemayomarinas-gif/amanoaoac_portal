@echo off
setlocal
title Amanoaoac Portal
cd /d "%~dp0"

set PHP=C:\xampp\php\php.exe
set MYSQL=C:\xampp\mysql\bin\mysql.exe

if not exist "%PHP%" (
    echo [ERROR] PHP not found at %PHP%
    echo Install XAMPP in C:\xampp or edit this file to point at your php.exe
    pause & exit /b 1
)

for /f %%v in ('"%PHP%" -r "echo PHP_VERSION;"') do set PHPVER=%%v
echo Using PHP %PHPVER%
"%PHP%" -r "exit(version_compare(PHP_VERSION,'8.2.0','>=')?0:1);"
if errorlevel 1 (
    echo [ERROR] PHP 8.2 or newer is required. Your XAMPP has %PHPVER%.
    echo Please install the latest XAMPP ^(PHP 8.2+^).
    pause & exit /b 1
)

if not exist "%MYSQL%" (
    echo [WARN] MySQL client not found at %MYSQL% - skipping database creation.
) else (
    echo Checking MySQL...
    "%MYSQL%" -u root -e "SELECT 1;" >nul 2>&1
    if errorlevel 1 (
        echo MySQL is not running - starting XAMPP MySQL...
        start "XAMPP MySQL" /min "C:\xampp\mysql\bin\mysqld.exe" --defaults-file="C:\xampp\mysql\bin\my.ini" --standalone
        timeout /t 8 /nobreak >nul
        "%MYSQL%" -u root -e "SELECT 1;" >nul 2>&1
        if errorlevel 1 (
            echo [ERROR] Cannot reach MySQL. Start "MySQL" in the XAMPP Control Panel, then run this again.
            pause & exit /b 1
        )
    )
    "%MYSQL%" -u root -e "CREATE DATABASE IF NOT EXISTS amanoaoac_portal CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
)

if not exist .env (
    echo Creating settings file .env ...
    copy /y .env.example .env >nul
)
findstr /r /c:"^APP_KEY=base64" .env >nul
if errorlevel 1 (
    echo Generating a unique security key for this PC...
    "%PHP%" artisan key:generate --force
)

if not exist storage\framework\views mkdir storage\framework\views
if not exist storage\framework\cache\data mkdir storage\framework\cache\data
if not exist storage\framework\sessions mkdir storage\framework\sessions
if not exist storage\app\public\announcements mkdir storage\app\public\announcements
if not exist storage\app\private\feedback mkdir storage\app\private\feedback
if not exist public\storage "%PHP%" artisan storage:link

rem First run on this PC: build the tables. If the database already has accounts
rem (e.g. a copy of the portal ran here before), keep that data and only update it.
if not exist storage\installed.flag (
    "%PHP%" artisan portal:has-data >nul 2>&1
    if errorlevel 1 (
        echo First run: creating tables and starting accounts...
        "%PHP%" artisan migrate:fresh --seed --force || (pause & exit /b 1)
    ) else (
        echo Existing portal data found - keeping it.
        "%PHP%" artisan migrate --force || (pause & exit /b 1)
    )
    echo done > storage\installed.flag
) else (
    "%PHP%" artisan migrate --force
)
"%PHP%" artisan config:clear >nul 2>&1

echo.
echo  Amanoaoac Portal is starting at http://127.0.0.1:8000
echo  Citizens: create an account on the Sign-up screen, then log in with email
echo  Super Admin:  ramos / amanoaoac2026  (http://127.0.0.1:8000/admin/login)
echo  Close this window to stop the app.
echo.
start "" http://127.0.0.1:8000
"%PHP%" artisan serve --host=127.0.0.1 --port=8000
pause
