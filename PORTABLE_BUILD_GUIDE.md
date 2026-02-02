# Portable APK Builder Setup Guide

This guide will help you build the Call Blocker APK **without installing Android Studio**. You only need basic command-line tools.

## 📋 What You Need

- **Computer**: Windows, Mac, or Linux
- **Disk Space**: ~1.5 GB free space
- **Internet**: For downloading tools (one-time)
- **Time**: ~30 minutes (first time setup)

---

## 🪟 For Windows Users

### Step 1: Install Java

1. Go to: https://adoptium.net/temurin/releases/
2. Download: **JDK 17** (Windows x64 installer)
3. Run installer, click "Next" through all steps
4. Verify: Open Command Prompt and type:
   ```cmd
   java -version
   ```
   You should see "openjdk version 17..."

### Step 2: Download Android Command Line Tools

1. Go to: https://developer.android.com/studio#command-line-tools-only
2. Scroll down to **"Command line tools only"**
3. Download: **Windows** version (commandlinetools-win-*.zip)
4. Extract the ZIP file
5. You'll see a folder called `cmdline-tools`

### Step 3: Setup Project Structure

1. Extract the CallBlockerApp.zip to a folder (e.g., `C:\CallBlocker`)
2. Inside CallBlocker folder, create: `build-tools\android-sdk\`
3. Copy the `cmdline-tools` folder into `build-tools\android-sdk\`
4. Rename it to `latest` so path becomes: `build-tools\android-sdk\cmdline-tools\latest\`

Your structure should look like:
```
CallBlocker\
├── build-windows.bat
├── app\
│   ├── build.gradle
│   └── src\
│       └── main\
│           ├── AndroidManifest.xml
│           ├── java\com\example\callblocker\
│           │   ├── MainActivity.java
│           │   ├── CallBlockerReceiver.java
│           │   └── CallScreeningServiceImpl.java
│           └── res\layout\
│               └── activity_main.xml
├── build.gradle.root (rename to build.gradle)
├── settings.gradle
├── gradle.properties
└── build-tools\
    └── android-sdk\
        └── cmdline-tools\
            └── latest\
                └── bin\
```

### Step 4: Install Android SDK Components

1. Open Command Prompt as Administrator
2. Navigate to your CallBlocker folder:
   ```cmd
   cd C:\CallBlocker
   ```
3. Run these commands:
   ```cmd
   set ANDROID_HOME=%CD%\build-tools\android-sdk
   %ANDROID_HOME%\cmdline-tools\latest\bin\sdkmanager.bat "platform-tools" "platforms;android-34" "build-tools;34.0.0"
   ```
4. Accept licenses when prompted (type 'y' and press Enter)

### Step 5: Build the APK

1. Double-click `build-windows.bat`
2. Wait for build to complete (5-10 minutes first time)
3. Find your APK in: `output\CallBlocker.apk`

---

## 🍎 For Mac Users

### Step 1: Install Java

Option A - Using Homebrew (recommended):
```bash
brew install openjdk@17
```

Option B - Manual download:
1. Go to: https://adoptium.net/temurin/releases/
2. Download: **JDK 17** (macOS installer)
3. Install and verify:
   ```bash
   java -version
   ```

### Step 2: Download Android Command Line Tools

1. Go to: https://developer.android.com/studio#command-line-tools-only
2. Download: **Mac** version (commandlinetools-mac-*.zip)
3. Extract the ZIP file
4. You'll see a folder called `cmdline-tools`

### Step 3: Setup Project Structure

1. Extract CallBlockerApp.zip to a folder (e.g., `~/CallBlocker`)
2. Open Terminal and run:
   ```bash
   cd ~/CallBlocker
   mkdir -p build-tools/android-sdk/cmdline-tools
   ```
3. Move the extracted `cmdline-tools` folder:
   ```bash
   mv ~/Downloads/cmdline-tools build-tools/android-sdk/cmdline-tools/latest
   ```

### Step 4: Install Android SDK Components

```bash
cd ~/CallBlocker
export ANDROID_HOME="$PWD/build-tools/android-sdk"
$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0"
```

Accept licenses when prompted.

### Step 5: Build the APK

```bash
chmod +x build-linux-mac.sh
./build-linux-mac.sh
```

Find your APK in: `output/CallBlocker.apk`

---

## 🐧 For Linux Users

### Step 1: Install Java

Ubuntu/Debian:
```bash
sudo apt update
sudo apt install openjdk-17-jdk
```

Fedora:
```bash
sudo dnf install java-17-openjdk-devel
```

Verify:
```bash
java -version
```

### Step 2: Download Android Command Line Tools

1. Go to: https://developer.android.com/studio#command-line-tools-only
2. Download: **Linux** version (commandlinetools-linux-*.zip)
3. Extract:
   ```bash
   unzip commandlinetools-linux-*.zip
   ```

### Step 3: Setup Project Structure

```bash
cd ~/CallBlocker
mkdir -p build-tools/android-sdk/cmdline-tools
mv ~/Downloads/cmdline-tools build-tools/android-sdk/cmdline-tools/latest
```

### Step 4: Install Android SDK Components

```bash
export ANDROID_HOME="$PWD/build-tools/android-sdk"
$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0"
```

### Step 5: Build the APK

```bash
chmod +x build-linux-mac.sh
./build-linux-mac.sh
```

Find your APK in: `output/CallBlocker.apk`

---

## 📱 Installing the APK on Your Phone

### Method 1: USB Transfer
1. Connect phone to computer via USB
2. Copy `CallBlocker.apk` to your phone's Downloads folder
3. On phone, open Files app → Downloads
4. Tap `CallBlocker.apk`
5. Allow "Install from unknown sources" if prompted
6. Tap "Install"

### Method 2: Cloud Transfer
1. Upload `CallBlocker.apk` to Google Drive, Dropbox, etc.
2. On phone, download the APK
3. Open the downloaded file
4. Allow "Install from unknown sources" if prompted
5. Tap "Install"

### Method 3: Email
1. Email `CallBlocker.apk` to yourself
2. Open email on phone
3. Download attachment
4. Open and install

---

## 🔧 Troubleshooting

### "java: command not found"
- Java is not installed or not in PATH
- Reinstall Java and restart terminal/command prompt

### "sdkmanager: command not found"
- Check that cmdline-tools is in the correct location
- Path should be: `build-tools/android-sdk/cmdline-tools/latest/bin/`

### "Build failed: Could not find or load main class"
- Make sure ANDROID_HOME is set correctly
- Try running the build script again

### "Gradle sync failed"
- Check internet connection
- Delete `.gradle` folder and try again
- Make sure all files are in correct locations

### "Permission denied" (Mac/Linux)
- Run: `chmod +x build-linux-mac.sh`
- Or run: `bash build-linux-mac.sh`

### APK won't install on phone
- Enable "Unknown sources" in Settings → Security
- Or Settings → Apps → Special app access → Install unknown apps
- Make sure APK is not corrupted (re-download if needed)

---

## 📦 File Checklist

Before building, make sure you have:
- ✅ `build-windows.bat` or `build-linux-mac.sh`
- ✅ `build.gradle` (in root and app folder)
- ✅ `settings.gradle`
- ✅ `gradle.properties`
- ✅ `app/src/main/AndroidManifest.xml`
- ✅ `app/src/main/java/com/example/callblocker/*.java` (3 files)
- ✅ `app/src/main/res/layout/activity_main.xml`
- ✅ `build-tools/android-sdk/cmdline-tools/latest/`

---

## ⚡ Quick Start Summary

**Windows:**
1. Install Java 17
2. Download Android command-line tools
3. Setup folder structure
4. Run `build-windows.bat`

**Mac/Linux:**
1. Install Java 17
2. Download Android command-line tools
3. Setup folder structure
4. Run `./build-linux-mac.sh`

---

## 💡 Tips

- First build takes 5-10 minutes (downloads dependencies)
- Subsequent builds take 1-2 minutes
- Keep the build-tools folder - you can reuse it for other Android projects
- If build fails, read error messages carefully - they usually tell you what's wrong

---

## 🆘 Still Having Issues?

If you're still stuck:
1. Check that Java version is 17 (not 8, 11, or 21)
2. Make sure folder structure exactly matches the guide
3. Verify internet connection (downloads ~500MB on first build)
4. Try deleting `.gradle` folder and rebuilding
5. Make sure you have ~2GB free disk space

---

## 🎉 Success!

Once you see "BUILD SUCCESSFUL", your APK is ready in the `output` folder. Transfer it to your phone and install!

Remember to:
- Grant all permissions when first opening the app
- Set as default "Caller ID & spam" app (Android 10+)
- Add to battery optimization exceptions

Happy call blocking! 🚫📞
