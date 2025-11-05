# Quick Start Guide - Feature 1: Splash Screen & Onboarding

## 🚀 Running the App

### Step 1: Get Dependencies
```bash
flutter pub get
```

### Step 2: Run the App
```bash
flutter run
```

Or use your IDE's run button.

## 📱 What You'll See

### First Launch
1. **Splash Screen** (2 seconds)
   - Animated logo with fade and scale effects
   - Loading indicator
   - App name and tagline

2. **Onboarding Screens** (4 slides)
   - Welcome message
   - Feature highlights
   - UI showcase
   - Get started call-to-action
   - Can skip or swipe through

3. **Home Screen**
   - Welcome message
   - Feature cards
   - Ready for next features

### Subsequent Launches
1. **Splash Screen** (2 seconds)
2. **Home Screen** (directly, skipping onboarding)

## 🧪 Testing the Onboarding Again

If you want to see the onboarding screens again:

### Option 1: Clear App Data (Recommended)
- **Android**: Settings → Apps → Flutter Pro Test → Storage → Clear Data
- **iOS**: Delete and reinstall the app
- **Desktop/Web**: Delete app data or use incognito mode

### Option 2: Use Dev Utils (Code)
Add this temporarily in `main.dart` before `runApp()`:

```dart
import 'lib/core/utils/dev_utils.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();
  
  // Uncomment to reset onboarding
  // await DevUtils.clearAllData();
  
  runApp(const MyApp());
}
```

## 🎨 Customization Quick Tips

### Change App Name
Edit `lib/core/constants/app_constants.dart`:
```dart
static const String appName = 'Your App Name';
```

### Change Primary Color
Edit `lib/core/theme/app_colors.dart`:
```dart
static const Color primary = Color(0xFFYourColor);
```

### Change Splash Duration
Edit `lib/core/constants/app_constants.dart`:
```dart
static const Duration splashDuration = Duration(seconds: 3);
```

### Modify Onboarding Slides
Edit `lib/features/onboarding/onboarding_screen.dart` - look for the `pages` array.

## 📂 Project Structure

```
lib/
├── core/                    # Core utilities and configuration
│   ├── constants/          # App constants
│   ├── theme/              # Theme and colors
│   └── utils/              # Utility functions
├── features/               # Feature modules
│   ├── splash/            # Splash screen
│   ├── onboarding/        # Onboarding screens
│   └── home/              # Home screen
├── services/              # App services
│   └── storage_service.dart
└── main.dart              # App entry point
```

## 🔧 Troubleshooting

### Issue: Packages not found
**Solution**: Run `flutter pub get`

### Issue: Onboarding shows every time
**Solution**: Check that `StorageService.init()` is called in `main()`

### Issue: Animations not smooth
**Solution**: Run in release mode: `flutter run --release`

### Issue: Want to skip splash screen during development
**Solution**: Temporarily reduce splash duration to 0 seconds in constants

## ✅ Verification Checklist

- [ ] App launches without errors
- [ ] Splash screen shows with animations
- [ ] Onboarding appears on first launch
- [ ] Can skip onboarding
- [ ] Can swipe through onboarding slides
- [ ] Home screen appears after onboarding
- [ ] Onboarding doesn't show on second launch
- [ ] Theme switches work (light/dark)
- [ ] Transitions are smooth

## 📝 Next Steps

Once you've verified Feature 1 works correctly:

1. ✅ Test the splash screen
2. ✅ Test the onboarding flow
3. ✅ Verify state persistence
4. ✅ Confirm smooth animations
5. ✅ Check theme switching
6. ⏳ Ready for Feature 2: Authentication System

## 🎯 Feature 1 Complete!

You now have:
- ✅ Animated splash screen
- ✅ Professional onboarding
- ✅ Smooth transitions
- ✅ Theme support
- ✅ State management
- ✅ Modular architecture

Ready to build Feature 2 when you are! 🚀

