#!/bin/bash

echo "========================================"
echo "Call Blocker APK Builder for Linux/Mac"
echo "========================================"
echo ""

# Check if Java is installed
echo "[1/6] Checking for Java..."
if ! command -v java &> /dev/null; then
    echo "ERROR: Java is not installed!"
    echo "Please install Java 17:"
    echo "  Ubuntu/Debian: sudo apt install openjdk-17-jdk"
    echo "  Mac: brew install openjdk@17"
    echo "  Or download from: https://adoptium.net/"
    exit 1
fi
echo "Java found!"
echo ""

# Create directories
echo "[2/6] Creating project structure..."
mkdir -p build-tools
mkdir -p app/src/main/java/com/example/callblocker
mkdir -p app/src/main/res/layout
mkdir -p app/src/main/res/values
mkdir -p output
echo "Directories created!"
echo ""

echo "[3/6] Checking for Android SDK..."
if [ ! -d "build-tools/android-sdk" ]; then
    echo "Android SDK not found."
    echo ""
    echo "IMPORTANT: You need to download Android Command Line Tools manually."
    echo ""
    echo "Instructions:"
    echo "1. Go to: https://developer.android.com/studio#command-line-tools-only"
    echo "2. Download 'Command line tools only' for Linux or Mac"
    echo "3. Extract the downloaded ZIP"
    echo "4. Copy the 'cmdline-tools' folder to: build-tools/android-sdk/"
    echo "5. Run this script again"
    echo ""
    exit 1
fi
echo "SDK found!"
echo ""

echo "[4/6] Setting up environment..."
export ANDROID_HOME="$PWD/build-tools/android-sdk"
export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$PATH"
export PATH="$ANDROID_HOME/platform-tools:$PATH"
export PATH="$ANDROID_HOME/build-tools/34.0.0:$PATH"
echo "Environment configured!"
echo ""

echo "[5/6] Downloading Gradle wrapper (if needed)..."
if [ ! -f "gradle/wrapper/gradle-wrapper.jar" ]; then
    echo "Downloading gradle-wrapper.jar..."
    curl -L -o gradle/wrapper/gradle-wrapper.jar https://raw.githubusercontent.com/gradle/gradle/master/gradle/wrapper/gradle-wrapper.jar
    if [ $? -ne 0 ]; then
        echo "ERROR: Failed to download gradle-wrapper.jar"
        echo "Please download it manually from: https://raw.githubusercontent.com/gradle/gradle/master/gradle/wrapper/gradle-wrapper.jar"
        echo "And save it to: gradle/wrapper/gradle-wrapper.jar"
        exit 1
    fi
fi
echo ""

echo "[6/6] Building APK..."
echo "This may take several minutes on first run..."
cd app
chmod +x ../gradlew
../gradlew assembleDebug
if [ $? -ne 0 ]; then
    echo ""
    echo "ERROR: Build failed!"
    echo "Check the error messages above."
    exit 1
fi
cd ..
echo ""

echo "[7/6] Copying APK to output folder..."
cp app/build/outputs/apk/debug/app-debug.apk output/CallBlocker.apk
echo ""

echo "========================================"
echo "BUILD SUCCESSFUL!"
echo "========================================"
echo ""
echo "Your APK is ready: output/CallBlocker.apk"
echo ""
echo "Install it on your Android phone:"
echo "1. Copy CallBlocker.apk to your phone"
echo "2. Open the file on your phone"
echo "3. Allow 'Install from unknown sources' if prompted"
echo "4. Install the app"
echo ""
