# QUICK FIX for "gradlew.bat not recognized" Error

## The Error You're Getting:
```
'..\build-tools\gradlew.bat' is not recognized as an internal or external command
```

## The Problem:
The Gradle wrapper file is missing from the download.

---

## ⚡ FASTEST FIX (3 Options)

### Option 1: Run the Fix Script (30 seconds)
1. Open the `CallBlockerApp` folder
2. Double-click `fix-gradle-wrapper.bat`
3. Wait for download to complete
4. Run `build-windows.bat` again
5. ✅ Done!

---

### Option 2: Manual Download (2 minutes)
1. Go to this URL: https://raw.githubusercontent.com/gradle/gradle/master/gradle/wrapper/gradle-wrapper.jar
2. Right-click anywhere on the page
3. Select "Save as..." or "Save page as..."
4. Navigate to: `CallBlockerApp\gradle\wrapper\`
5. Save as: `gradle-wrapper.jar`
6. Run `build-windows.bat` again
7. ✅ Done!

---

### Option 3: Use Android Studio Instead (Recommended - 30 minutes)
**Why this is the best option:**
- ✅ No missing files issues
- ✅ Handles everything automatically
- ✅ Works 99% of the time
- ✅ Easier to use

**Steps:**
1. Download Android Studio: https://developer.android.com/studio
2. Install it (takes ~10 minutes)
3. Open Android Studio
4. Click "Open" and select the `CallBlockerApp` folder
5. Wait for Gradle sync (5-10 minutes, happens automatically)
6. Click the green ▶️ "Run" button
7. ✅ Done! APK is built and ready

---

## Why Option 3 (Android Studio) is Best

The command-line build is **lightweight but fragile**:
- ❌ Missing files can break it
- ❌ Network issues can stop downloads
- ❌ Hard to troubleshoot
- ❌ Manual fixes needed

Android Studio is **heavier but reliable**:
- ✅ Includes everything needed
- ✅ Auto-downloads missing files
- ✅ Clear error messages
- ✅ Visual interface
- ✅ Just works™

---

## Still Want to Use Command Line?

That's fine! Here's what to do:

1. **Run** `fix-gradle-wrapper.bat`
2. **If that fails**, manually download the .jar file (see Option 2 above)
3. **If still fails**, check `TROUBLESHOOTING.md` for more solutions
4. **If nothing works**, just use Android Studio 😊

---

## The Bottom Line

**Got 30 minutes?** → Use Android Studio (easiest, most reliable)

**Got 2 minutes?** → Fix the gradle wrapper manually (Option 2)

**Want quick attempt?** → Run fix-gradle-wrapper.bat (Option 1)

---

## Need More Help?

See `TROUBLESHOOTING.md` for detailed solutions to all build errors.
