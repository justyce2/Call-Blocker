# Multi-Prefix Call Blocker - Android App

An Android application that automatically blocks incoming calls that begin with **0700, 0201, 070806, 0209, or 0723**.

## Features

- 🚫 **Automatic Blocking**: Blocks calls starting with multiple prefixes
- 🌍 **International Format Support**: Also blocks international format numbers
- ✅ **Simple Setup**: Easy-to-use interface with guided setup
- 📱 **Modern Android Support**: Works on Android 5.0 (API 21) and above
- 🔔 **Notifications**: Shows toast notifications when calls are blocked

## Blocked Prefixes

The app blocks calls starting with:
- **0700** - All numbers
- **0201** - All numbers
- **070806** - Specific subset
- **0209** - All numbers  
- **0723** - All numbers

International formats (e.g., +234201, +234700, etc.) are also blocked.

## How It Works

The app uses two different methods to block calls depending on your Android version:

- **Android 10 and above (API 29+)**: Uses the `CallScreeningService` API for efficient call screening
- **Android 9 and below (API 28-)**: Uses `BroadcastReceiver` to detect and block calls

## File Structure

```
CallBlockerApp/
├── AndroidManifest.xml           # App manifest with permissions and components
├── MainActivity.java              # Main UI and permission handling
├── CallBlockerReceiver.java      # Call blocking for Android 9 and below
├── CallScreeningServiceImpl.java # Call blocking for Android 10+
├── activity_main.xml             # Main UI layout
├── build.gradle                  # Build configuration
└── README.md                     # This file
```

## Setup Instructions

### Prerequisites

- Android Studio (latest version recommended)
- Android SDK with API level 34
- A physical Android device or emulator (API 21+)

### Installation Steps

1. **Create a New Android Studio Project**
   - Open Android Studio
   - Select "New Project" → "Empty Activity"
   - Name: `CallBlockerApp`
   - Package name: `com.example.callblocker`
   - Language: Java
   - Minimum SDK: API 21 (Android 5.0)

2. **Replace Project Files**
   - Copy `AndroidManifest.xml` to `app/src/main/`
   - Copy `MainActivity.java`, `CallBlockerReceiver.java`, and `CallScreeningServiceImpl.java` to `app/src/main/java/com/example/callblocker/`
   - Copy `activity_main.xml` to `app/src/main/res/layout/`
   - Copy `build.gradle` to `app/`

3. **Sync Gradle**
   - Click "Sync Now" when prompted, or go to File → Sync Project with Gradle Files

4. **Build and Install**
   - Connect your Android device via USB (enable USB debugging)
   - Click the "Run" button (green triangle) in Android Studio
   - Select your device and wait for installation

### First-Time Setup on Device

1. **Open the App**
   - Tap "Call Blocker 0700" icon on your device

2. **Grant Permissions**
   - Tap "Enable Call Blocking" button
   - Allow all requested permissions:
     - Phone (to read phone state)
     - Call Log (to read call information)
     - Answer Phone Calls (to block calls)

3. **Set as Default App (Android 10+)**
   - On Android 10 and above, you'll be prompted to set this as your default "Caller ID & spam" app
   - Go to Settings → Apps → Default apps → Caller ID & spam
   - Select "Call Blocker 0700"

4. **Verify Status**
   - Return to the app
   - You should see: "✓ Call Blocker is ACTIVE"

## Required Permissions

- `READ_PHONE_STATE` - To detect incoming calls
- `READ_CALL_LOG` - To access call information
- `ANSWER_PHONE_CALLS` - To reject/block calls (Android 9+)
- `CALL_PHONE` - For call management
- `READ_PHONE_NUMBERS` - To read incoming phone numbers (Android 9+)

## Testing

To test the call blocking functionality:

1. Use another phone to call your device with a number starting with any blocked prefix (0700, 0201, 070806, 0209, or 0723)
2. The call should be automatically blocked
3. You'll see a toast notification: "Blocked call from: [number]"

**Note**: Some Android versions and devices may have additional security restrictions that prevent apps from blocking calls. This is particularly common on newer Android versions (11+) due to enhanced privacy features.

## Supported Android Versions

- ✅ Android 5.0 (API 21) - Android 8.1 (API 27): Uses BroadcastReceiver
- ✅ Android 9.0 (API 28): Uses both methods for compatibility
- ✅ Android 10+ (API 29+): Uses CallScreeningService

## Customization

To add or remove blocked number prefixes:

1. Open `CallBlockerReceiver.java` and `CallScreeningServiceImpl.java`
2. Find the `shouldBlockNumber()` method
3. Modify the `blockedPrefixes` array:

```java
// Current blocked prefixes
String[] blockedPrefixes = {
    "0700",
    "0201", 
    "070806",
    "0209",
    "0723"
};

// Example: Add more prefixes
String[] blockedPrefixes = {
    "0700",
    "0201", 
    "070806",
    "0209",
    "0723",
    "0800",  // Add this
    "0900"   // Add this
};

// Example: Remove a prefix (just delete the line)
String[] blockedPrefixes = {
    "0700",
    "0201", 
    // "070806",  // Removed
    "0209",
    "0723"
};
```

## Troubleshooting

### App doesn't block calls
- Verify all permissions are granted
- On Android 10+, ensure the app is set as default Caller ID & spam app
- Check if your device manufacturer has additional call blocking restrictions
- Try restarting your device after installation

### Permission denied errors
- Go to Settings → Apps → Call Blocker 0700 → Permissions
- Manually enable all required permissions

### App crashes
- Check Android Studio Logcat for error messages
- Ensure your device is running Android 5.0 or higher
- Verify all files are properly placed in the project structure

## Limitations

- Some devices (especially Samsung, Xiaomi, Huawei) may have aggressive battery optimization that prevents the app from running in the background. Add the app to battery optimization exceptions.
- Android 11+ has stricter background restrictions that may affect call blocking reliability
- The app requires being set as the default caller ID app on Android 10+

## Building APK for Distribution

To create an installable APK:

1. In Android Studio, go to Build → Build Bundle(s) / APK(s) → Build APK(s)
2. Wait for the build to complete
3. Click "locate" in the notification to find the APK
4. The APK will be in: `app/build/outputs/apk/debug/app-debug.apk`

For production release:
1. Go to Build → Generate Signed Bundle / APK
2. Follow the wizard to create a keystore and sign your app

## Privacy & Security

This app:
- Does NOT collect or store any phone numbers
- Does NOT send any data to external servers
- Only processes phone numbers locally on your device
- Only blocks calls matching the specified prefixes (0700, 0201, 070806, 0209, 0723)

## License

This is a custom-built application provided as-is. Feel free to modify and distribute according to your needs.

## Support

For issues or questions:
- Check the Android documentation: https://developer.android.com/
- Review Android call blocking best practices
- Check device-specific forums for manufacturer restrictions

## Version History

- **v1.1** (Current)
  - Added support for multiple prefixes: 0700, 0201, 070806, 0209, 0723
  - Improved international format handling
  - Enhanced logging for debugging
  
- **v1.0** (Initial Release)
  - Basic call blocking for 0700 numbers
  - Support for Android 5.0+
  - Dual implementation for maximum compatibility
