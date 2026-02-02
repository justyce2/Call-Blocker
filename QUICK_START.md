# Quick Start Guide - Multi-Prefix Call Blocker

## What You Have

A complete Android app that automatically blocks incoming calls starting with **0700, 0201, 070806, 0209, or 0723**.

## Quick Setup (5 minutes)

### Step 1: Open Android Studio
1. Launch Android Studio
2. Click "Open" and select the `CallBlockerApp` folder

### Step 2: Project Structure
Place files in these locations:
```
app/
├── src/main/
│   ├── AndroidManifest.xml
│   ├── java/com/example/callblocker/
│   │   ├── MainActivity.java
│   │   ├── CallBlockerReceiver.java
│   │   └── CallScreeningServiceImpl.java
│   └── res/layout/
│       └── activity_main.xml
└── build.gradle
```

### Step 3: Build & Install
1. Connect your Android phone (USB debugging ON)
2. Click the green ▶️ "Run" button
3. Select your device
4. Wait for installation (~1 minute)

### Step 4: Setup on Phone
1. Open "Call Blocker" app
2. Tap "Enable Call Blocking"
3. Allow all permissions (phone, call log, etc.)
4. **Android 10+ only**: Set as default "Caller ID & spam" app
5. Done! Status should show "✓ Call Blocker is ACTIVE"

## Test It
Call your phone from a number starting with 0700, 0201, 070806, 0209, or 0723 - it should be blocked automatically!

## Important Notes

- **Battery Optimization**: Add the app to battery exception list (Settings → Apps → Call Blocker → Battery)
- **Android 10+**: Must be set as default caller ID app
- **Manufacturer Restrictions**: Some brands (Samsung, Xiaomi) may require additional permissions

## Files Included

- `AndroidManifest.xml` - App configuration
- `MainActivity.java` - User interface
- `CallBlockerReceiver.java` - Call blocking (Android 9-)
- `CallScreeningServiceImpl.java` - Call blocking (Android 10+)
- `activity_main.xml` - UI layout
- `build.gradle` - Build settings
- `README.md` - Full documentation

## Need Help?

Read the full README.md for:
- Detailed setup instructions
- Troubleshooting tips
- Customization options (add/remove blocked prefixes)
- Building APK for distribution

---

**Ready to block those spam calls! 🚫📞**

**Blocked prefixes:** 0700, 0201, 070806, 0209, 0723
