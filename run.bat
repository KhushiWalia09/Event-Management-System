@echo off
cd /d "%~dp0"
echo Starting Event Management System...
call build.bat
java -jar EventManagementSystem.jar
if %errorlevel% neq 0 (
    echo.
    echo Error: Could not run the application.
    echo Please ensure Java is installed and added to your PATH.
    pause
)
