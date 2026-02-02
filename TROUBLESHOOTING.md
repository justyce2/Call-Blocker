# Build Error Troubleshooting Guide

## Error: "gradlew.bat is not recognized"

### Problem
The Gradle wrapper file is missing or not downloaded properly.

### Solution 1: Run the Fix Script
1. Run `fix-gradle-wrapper.bat`
2. This will download the missing file
3. Then run `build-windows.bat` again

### Solution 2: Manual Download
1. Go to: https://raw.githubusercontent.com/gradle/gradle/master/gradle/wrapper/gradle-wrapper.jar
2. Right-click → "Save link as..." or "Save target as..."
3. Save to: `gradle\wrapper\gradle-wrapper.jar` in your project folder
4. Run `build-windows.bat` again

### Solution 3: Use System Gradle
1. Install Gradle from https://gradle.org/install/
2. Run `build-with-gradle.bat` instead

### Solution 4: Use Android Studio (Easiest!)
1. Download Android Studio from https://developer.android.com/studio
2. Open Android Studio
3. File → Open → Select the CallBlockerApp folder
4. Wait for Gradle sync
5. Click the green ▶️ Run button

---

## Error: "Java is not found"

### Problem
Java is not installed or not in your system PATH.

### Solution
1. Go to: https://adoptium.net/temurin/releases/
2. Download Java 17 (JDK 17)
3. Install it
4. Restart Command Prompt
5. Verify with: `java -version`
6. Run the build script again

---

## Error: "SDK not found"

### Problem
Android SDK is not installed or not in the correct location.

### Solution (Portable Build)
This error shouldn't appear with the portable build if you skip the SDK check.

### Solution (Android Studio)
1. Use Android Studio instead - it includes everything
2. Open the project in Android Studio
3. Let it download required SDKs automatically

---

## Error: "Build failed" or "Gradle sync failed"

### Common Causes & Solutions

**1. Internet Connection**
- Make sure you have a stable internet connection
- Gradle downloads dependencies (~500MB first time)

**2. Firewall/Antivirus**
- Temporarily disable antivirus
- Allow Gradle through firewall

**3. Disk Space**
- Need at least 2GB free space
- Check available space

**4. Corrupted Gradle Cache**
- Delete `.gradle` folder in your project
- Delete `C:\Users\YourName\.gradle` folder
- Run build again

**5. Wrong Java Version**
- Need Java 17 (not 8, 11, or 21)
- Check with: `java -version`
- Install Java 17 from https://adoptium.net/

---

## Error: "Permission denied" (Mac/Linux)

### Solution
```bash
chmod +x gradlew
chmod +x build-linux-mac.sh
./build-linux-mac.sh
```

---

## EASIEST SOLUTION: Use Android Studio

If you keep having build errors, the **easiest solution** is to use Android Studio:

### Why Android Studio is Easier
- ✅ Includes everything (Java, Gradle, Android SDK)
- ✅ Handles dependencies automatically
- ✅ Visual interface - no command line
- ✅ Better error messages
- ✅ One-click build and run

### How to Use Android Studio
1. **Download**: https://developer.android.com/studio (3GB)
2. **Install**: Run installer, follow prompts
3. **Open Project**: File → Open → Select `CallBlockerApp` folder
4. **Wait**: Gradle sync happens automatically (5-10 mins)
5. **Build**: Click green ▶️ Run button
6. **Done**: APK is built and installed

---

## Alternative: Pre-built APK Request

If you absolutely cannot build the app yourself:

**Option 1**: Ask a friend with Android Studio to build it for you

**Option 2**: Use an online service (not recommended for security):
- Some websites offer APK building services
- Upload your source code
- Download built APK
- ⚠️ Security risk: they can modify your code

**Option 3**: Learn Android Studio (Recommended):
- One-time 30-minute setup
- Use for future Android projects
- Much more reliable than command-line builds

---

## Still Stuck?

### Check These Common Issues

1. **Are all files in the right place?**
   - Check project structure matches the guide
   - All .java files in `app/src/main/java/com/example/callblocker/`
   - AndroidManifest.xml in `app/src/main/`

2. **Is your Windows updated?**
   - Some build tools need Windows 10/11
   - Update Windows if on older version

3. **Any spaces in folder path?**
   - Path like `C:\My Projects\CallBlocker` can cause issues
   - Try moving to `C:\CallBlocker`

4. **Running as Administrator?**
   - Right-click build script
   - "Run as Administrator"

---

## Quick Decision Tree

```
Can't build? →
├─ Have time & 3GB space? → Use Android Studio ✅ BEST
├─ Missing gradlew? → Run fix-gradle-wrapper.bat
├─ Have Gradle installed? → Run build-with-gradle.bat
├─ Want simple solution? → Use Android Studio ✅ BEST
└─ Keep getting errors? → Use Android Studio ✅ BEST
```

---

## Summary of Build Options

| Method | Size | Difficulty | Success Rate |
|--------|------|------------|--------------|
| **Android Studio** | 3GB | Easy | ✅ 99% |
| Portable Build | 500MB | Medium | ⚠️ 70% |
| System Gradle | 200MB | Hard | ⚠️ 60% |

**Recommendation**: If you're having ANY issues, just use Android Studio. It's designed to handle all these problems automatically.
