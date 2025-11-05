# AI Assistant Instructions for flutter_pro_test

## Project Overview
This is a Flutter application targeting multiple platforms (iOS, Android, web, desktop). The project follows standard Flutter architecture patterns and conventions.

## Key Files and Directories
- `lib/main.dart`: Entry point and root widget tree
- `test/widget_test.dart`: Widget testing examples
- `pubspec.yaml`: Dependencies and Flutter configuration
- `android/`, `ios/`, `web/`, `linux/`, `macos/`, `windows/`: Platform-specific code

## Development Workflow

### Environment Setup
- Flutter SDK version: ^3.9.0
- Key dependencies:
  - cupertino_icons: ^1.0.8
  - flutter_lints: ^5.0.0 (dev)

### Common Commands
- Run the app: `flutter run`
- Run tests: `flutter test`
- Hot reload: Press 'r' in terminal or use IDE button
- Hot restart: Press 'R' in terminal or use IDE button

### State Management
The project currently uses basic Flutter state management with `StatefulWidget`s and `setState()`. See `MyHomePageState` in `main.dart` for the pattern.

### Testing
Widget tests are written using the `flutter_test` package. Follow the pattern in `test/widget_test.dart`:
- Use `testWidgets` for widget testing
- Use `WidgetTester` for widget interactions
- Follow the Arrange-Act-Assert pattern

### Code Style
- Uses Flutter standard linting rules (flutter_lints package)
- Follows Material Design patterns
- Widget structure: 
  1. Constructor
  2. Static/final variables
  3. State variables
  4. Methods
  5. build method last

### Asset Management
Assets should be:
1. Placed in appropriate directories
2. Declared in `pubspec.yaml` under the `flutter:` section
3. Referenced using `AssetImage` or similar widgets

## Common Patterns
- Use `const` constructors when possible
- Follow widget composition over inheritance
- Keep widget tree depth reasonable
- Extract reusable widgets into separate components

## Platform-Specific Code
- Platform-specific code goes in respective platform directories
- Use conditional imports for platform-specific features
- Follow platform UI guidelines (Material for Android, Cupertino for iOS)