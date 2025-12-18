@echo off
cd /d "%~dp0"
echo Building Event Management System...

if not exist build\classes mkdir build\classes

echo Compiling source files...
dir /s /B src\*.java > sources.txt
"c:\Program Files\Java\jdk-25\bin\javac.exe" -d build\classes @sources.txt
if %errorlevel% neq 0 (
    echo Compilation failed!
    pause
    exit /b %errorlevel%
)

echo Creating JAR file...
echo Main-Class: ui.LoginFrame> build\manifest.mf
"c:\Program Files\Java\jdk-25\bin\jar.exe" cfm EventManagementSystem.jar build\manifest.mf -C build\classes .

del sources.txt
echo Build successful!
