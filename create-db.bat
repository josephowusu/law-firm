@echo off
echo ====================================
echo Creating Database: lawfirmV2_db
echo ====================================
echo.

echo Please choose a method:
echo.
echo 1. Open phpMyAdmin in browser
echo 2. Show SQL command to run manually
echo.

choice /C 12 /M "Select option"

if errorlevel 2 goto SHOW_SQL
if errorlevel 1 goto OPEN_PHPMYADMIN

:OPEN_PHPMYADMIN
echo.
echo Opening phpMyAdmin...
start http://localhost/phpmyadmin
echo.
echo In phpMyAdmin:
echo 1. Click "New" in the left sidebar
echo 2. Database name: lawfirmV2_db
echo 3. Collation: utf8mb4_unicode_ci
echo 4. Click "Create"
echo.
echo Then come back here and press any key to continue...
pause
goto END

:SHOW_SQL
echo.
echo Copy this SQL command and run it in phpMyAdmin SQL tab:
echo.
echo -------------------------------------------------------
echo CREATE DATABASE IF NOT EXISTS lawfirmV2_db 
echo CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
echo -------------------------------------------------------
echo.
pause
goto END

:END
echo.
echo Database should now be created!
echo Next step: npm run migrate
pause
