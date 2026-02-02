# Blocked Number Prefixes Reference

This document lists all number prefixes that are blocked by this app.

## Currently Blocked Prefixes

| Prefix | Description | Examples |
|--------|-------------|----------|
| **0700** | All 0700 numbers | 0700123456, 0700999999 |
| **0201** | All 0201 numbers | 0201234567, 0201888888 |
| **070806** | Specific 070806 subset | 0708061234, 0708069999 |
| **0209** | All 0209 numbers | 0209123456, 0209777777 |
| **0723** | All 0723 numbers | 0723456789, 0723111111 |

## International Format Support

The app also blocks international format numbers with Nigeria country code (+234):

| Local Format | International Format |
|--------------|---------------------|
| 0700XXXXXX | +234700XXXXXX |
| 0201XXXXXX | +234201XXXXXX |
| 070806XXXX | +23470806XXXX |
| 0209XXXXXX | +234209XXXXXX |
| 0723XXXXXX | +234723XXXXXX |

## How It Works

The app checks each incoming call number against these prefixes:

1. **Cleans the number**: Removes spaces, dashes, and other formatting
2. **Checks local format**: Compares against prefixes like "0700"
3. **Checks international format**: Converts +234 numbers to local format and checks
4. **Blocks if matched**: Automatically rejects calls that match any prefix

## Adding More Prefixes

To add more blocked prefixes, edit these files:
- `CallBlockerReceiver.java` - For Android 9 and below
- `CallScreeningServiceImpl.java` - For Android 10 and above

Find the `blockedPrefixes` array and add your prefix:

```java
String[] blockedPrefixes = {
    "0700",
    "0201", 
    "070806",
    "0209",
    "0723",
    "0800"  // Add your new prefix here
};
```

## Notes

- Prefixes are matched from the start of the number only
- Longer prefixes (like 070806) are more specific than shorter ones (like 0708)
- The app blocks immediately when a prefix matches - no partial matching
- All blocked calls are logged to Android's system log for debugging

## Why These Prefixes?

These specific prefixes are commonly associated with:
- Spam calls
- Marketing calls
- Robocalls
- Scam attempts
- Unwanted solicitations

You can customize the list based on your needs and the types of calls you want to block.
