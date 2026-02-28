# Running College Portal App in Android Studio

## Prerequisites
✅ Your system is already fully configured:
- Flutter 3.41.2 installed
- Android SDK 36.1.0 installed  
- Android NDK installed
- Java 21 (OpenJDK) bundled with Android Studio
- Android emulator available
- All Android licenses accepted

## Method 1: Running via Android Studio (UI Method)

### Step 1: Open Project in Android Studio
1. Launch **Android Studio**
2. Click **File** → **Open**
3. Navigate to: `c:\Users\USER\Desktop\portal-2\college_portal_complete`
4. Click **Open** and wait for the project to load (2-3 minutes)

### Step 2: Set Up Emulator
1. Click the **Device Manager** icon (phone icon in toolbar)
2. If no emulator exists, click **Create Virtual Device**
3. Select a device (e.g., Pixel 6)
4. Select API Level 33 or higher
5. Click **Finish**
6. Click the **Play** button to start the emulator

### Step 3: Run the App
1. Click the green **Run** button (▶) in the toolbar
2. Select your emulator from the device list
3. Click **OK**
4. Wait for the app to build and install (2-5 minutes)

## Method 2: Running via Command Line (Faster)

### Option A: Using Emulator
```powershell
# Start emulator (first time only)
cd c:\Users\USER\Desktop\portal-2\college_portal_complete
flutter emulators --launch Pixel_6_API_33  # or your emulator name

# In new terminal, run the app
cd c:\Users\USER\Desktop\portal-2\college_portal_complete
flutter run

# Press 'r' to hot reload
# Press 'R' to hot restart
```

### Option B: Using Physical Android Device
1. Enable **Developer Mode** on your phone:
   - Open **Settings** → **About Phone**
   - Tap **Build Number** 7 times
   - Go to **Developer Options** → Enable **USB Debugging**

2. Connect phone via USB cable

3. Run in terminal:
```powershell
cd c:\Users\USER\Desktop\portal-2\college_portal_complete
flutter devices  # Verify your phone is listed
flutter run
```

## Method 3: Building APK for Distribution

### To create a release APK:
```powershell
cd c:\Users\USER\Desktop\portal-2\college_portal_complete
flutter build apk --release
```

The APK will be located at: `build\app\outputs\flutter-apk\app-release.apk`

#### To create a universal APK (for all devices):
```powershell
flutter build apk --release --split-per-abi
```

## Troubleshooting

### Issue: "adb not found"
```powershell
# Check Flutter setup
flutter doctor -v

# If needed, set Android SDK path
flutter config --android-sdk "C:\Users\USER\AppData\Local\Android\sdk"
```

### Issue: Gradle build fails
```powershell
# Clean and rebuild
cd c:\Users\USER\Desktop\portal-2\college_portal_complete
flutter clean
flutter pub get
flutter build apk
```

### Issue: Emulator won't start
1. Open Android Studio
2. **Device Manager** → Find your emulator → Click three dots → **Wipe Data**
3. Click **Play** to restart

### Issue: App crashes on startup
1. Check the debug console for error messages
2. Run: `flutter logs` to see detailed logs
3. Check if all required permissions are set in `android/app/src/AndroidManifest.xml`

## Project Structure Note
- **Main entry point**: `lib/main.dart`
- **Authentication**: `lib/services/auth_service.dart`
- **Database**: `lib/services/database_service.dart`
- **Screens**: All UI screens in `lib/screens/`
- **Widgets**: Reusable components in `lib/widgets/`

## Hot Reload During Development
After starting the app with `flutter run`, use:
- **r** - Hot reload (fast, keeps state)
- **R** - Hot restart (rebuilds with new state)
- **q** - Quit

## Performance Tips
- Use release build for testing performance: `flutter run --release`
- Use debug build for development: `flutter run` (default)
- Profile builds: `flutter run --profile`

## Next Steps
1. Start the emulator or connect a device
2. Run `flutter run` in the project directory
3. Test login with sample credentials
4. Check the debug console for any runtime errors

## Support
If you encounter issues:
1. Run `flutter doctor -v` to check your setup
2. Run `flutter clean && flutter pub get` to reset dependencies
3. Check `flutter logs` for detailed error messages
