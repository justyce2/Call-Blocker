@echo off
echo ========================================
echo ALTERNATIVE: Build with Gradle Directly
echo ========================================
echo.
echo This method uses Gradle installed on your system
echo instead of the Gradle wrapper.
echo.

REM Check if Gradle is installed
echo [1/3] Checking for Gradle...
gradle -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Gradle is not installed!
    echo.
    echo Option 1: Install Gradle
    echo   1. Go to: https://gradle.org/install/
    echo   2. Download Gradle
    echo   3. Extract and add to PATH
    echo   4. Run this script again
    echo.
    echo Option 2: Use Android Studio
    echo   - Install Android Studio (includes Gradle)
    echo   - Open this project in Android Studio
    echo   - Click Run button
    echo.
    pause
    exit /b 1
)
echo Gradle found!
echo.

echo [2/3] Building APK with Gradle...
cd app
gradle assembleDebug
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Build failed!
    pause
    exit /b 1
)
cd ..
echo.

echo [3/3] Copying APK to output folder...
if not exist "output" mkdir output
copy app\build\outputs\apk\debug\app-debug.apk output\CallBlocker.apk
echo.

echo ========================================
echo BUILD SUCCESSFUL!
echo ========================================
echo.
echo Your APK is ready: output\CallBlocker.apk
echo.
pause
