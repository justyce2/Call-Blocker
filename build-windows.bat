@echo off
echo ========================================
echo Call Blocker APK Builder for Windows
echo ========================================
echo.

REM Check if Java is installed
echo [1/6] Checking for Java...
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Java is not installed!
    echo Please install Java 17 from: https://adoptium.net/
    echo Download "JDK 17" for Windows
    pause
    exit /b 1
)
echo Java found!
echo.

REM Create directories
echo [2/6] Creating project structure...
if not exist "build-tools" mkdir build-tools
if not exist "app" mkdir app
if not exist "app\src\main\java\com\example\callblocker" mkdir app\src\main\java\com\example\callblocker
if not exist "app\src\main\res\layout" mkdir app\src\main\res\layout
if not exist "app\src\main\res\values" mkdir app\src\main\res\values
if not exist "output" mkdir output
echo Directories created!
echo.

echo [3/6] Checking for Android SDK...
if not exist "build-tools\android-sdk" (
    echo Android SDK not found.
    echo.
    echo IMPORTANT: You need to download Android Command Line Tools manually.
    echo.
    echo Instructions:
    echo 1. Go to: https://developer.android.com/studio#command-line-tools-only
    echo 2. Download "Command line tools only" for Windows
    echo 3. Extract the downloaded ZIP
    echo 4. Copy the "cmdline-tools" folder to: build-tools\android-sdk\
    echo 5. Run this script again
    echo.
    pause
    exit /b 1
)
echo SDK found!
echo.

echo [4/6] Setting up environment...
set ANDROID_HOME=%CD%\build-tools\android-sdk
set PATH=%ANDROID_HOME%\cmdline-tools\latest\bin;%PATH%
set PATH=%ANDROID_HOME%\platform-tools;%PATH%
set PATH=%ANDROID_HOME%\build-tools\34.0.0;%PATH%
echo Environment configured!
echo.

echo [5/6] Downloading Gradle wrapper (if needed)...
if not exist "gradle\wrapper\gradle-wrapper.jar" (
    echo Downloading gradle-wrapper.jar...
    powershell -Command "Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/gradle/gradle/master/gradle/wrapper/gradle-wrapper.jar' -OutFile 'gradle\wrapper\gradle-wrapper.jar'"
    if %errorlevel% neq 0 (
        echo ERROR: Failed to download gradle-wrapper.jar
        echo Please download it manually from: https://raw.githubusercontent.com/gradle/gradle/master/gradle/wrapper/gradle-wrapper.jar
        echo And save it to: gradle\wrapper\gradle-wrapper.jar
        pause
        exit /b 1
    )
)
echo.

echo [6/6] Building APK...
echo This may take several minutes on first run...
cd app
call ..\gradlew.bat assembleDebug
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Build failed!
    echo Check the error messages above.
    pause
    exit /b 1
)
cd ..
echo.

echo [7/6] Copying APK to output folder...
copy app\build\outputs\apk\debug\app-debug.apk output\CallBlocker.apk
echo.

echo ========================================
echo BUILD SUCCESSFUL!
echo ========================================
echo.
echo Your APK is ready: output\CallBlocker.apk
echo.
echo Install it on your Android phone:
echo 1. Copy CallBlocker.apk to your phone
echo 2. Open the file on your phone
echo 3. Allow "Install from unknown sources" if prompted
echo 4. Install the app
echo.
pause
