@echo off
echo ====================================
echo Updating .env Database Name
echo ====================================
echo.

if not exist .env (
    echo Error: .env file not found!
    echo Please run setup-env.bat first.
    pause
    exit /b 1
)

echo Updating DB_NAME to lowercase (lawfirmv2_db)...
echo.

powershell -Command "(Get-Content .env) -replace 'DB_NAME=lawfirmV2_db', 'DB_NAME=lawfirmv2_db' | Set-Content .env"

echo.
echo ✓ Updated DB_NAME in .env file
echo.
echo Current database configuration:
type .env | findstr DB_
echo.
pause
