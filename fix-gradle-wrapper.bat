@echo off
echo ========================================
echo Gradle Wrapper Fix for Windows
echo ========================================
echo.
echo This will download the missing Gradle wrapper file.
echo.

if not exist "gradle\wrapper" mkdir gradle\wrapper

echo Downloading gradle-wrapper.jar...
powershell -Command "try { Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/gradle/gradle/master/gradle/wrapper/gradle-wrapper.jar' -OutFile 'gradle\wrapper\gradle-wrapper.jar' } catch { exit 1 }"

if %errorlevel% neq 0 (
    echo.
    echo ERROR: Failed to download automatically.
    echo.
    echo Please download manually:
    echo 1. Go to: https://raw.githubusercontent.com/gradle/gradle/master/gradle/wrapper/gradle-wrapper.jar
    echo 2. Right-click and "Save link as..."
    echo 3. Save to: gradle\wrapper\gradle-wrapper.jar
    echo 4. Run build-windows.bat again
    echo.
    pause
    exit /b 1
)

echo.
echo SUCCESS! Gradle wrapper downloaded.
echo.
echo Now run build-windows.bat to build your APK.
echo.
pause
