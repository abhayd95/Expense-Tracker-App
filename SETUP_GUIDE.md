# Expense Tracker App - Setup Guide

## Prerequisites

1. **Install Flutter SDK**
   - Download from: https://flutter.dev/docs/get-started/install
   - Follow the installation guide for your platform
   - Run `flutter doctor` to verify installation

2. **Install Android Studio (for Android development)**
   - Download from: https://developer.android.com/studio
   - Install Android SDK and emulator

3. **Install Xcode (for iOS development - macOS only)**
   - Install from Mac App Store

## Quick Setup Commands

Run these commands in the project directory:

### 1. Get Dependencies
```bash
flutter pub get
```

### 2. Generate Code
```bash
# Generate Freezed classes and JSON serialization
flutter packages pub run build_runner build --delete-conflicting-outputs
```

### 3. Run the App
```bash
# Run on connected device/emulator
flutter run

# Run on specific platform
flutter run -d android    # Android
flutter run -d ios        # iOS
flutter run -d chrome     # Web
flutter run -d macos      # macOS Desktop
```

## Using the Build Script

The project includes a build script for easier management:

```bash
# Make script executable
chmod +x scripts/build.sh

# Setup project (clean, get deps, generate code)
./scripts/build.sh setup

# Run tests
./scripts/build.sh test

# Build for Android
./scripts/build.sh build-android

# Build for iOS
./scripts/build.sh build-ios

# Build for Web
./scripts/build.sh build-web

# Build for Desktop
./scripts/build.sh build-desktop windows  # or macos/linux

# Run app
./scripts/build.sh run
```

## Troubleshooting

### Common Issues:

1. **Flutter not found:**
   - Make sure Flutter is in your PATH
   - Restart your terminal after adding Flutter to PATH

2. **Build errors:**
   - Run `flutter clean` then `flutter pub get`
   - Regenerate code with build_runner

3. **Android build issues:**
   - Make sure Android SDK is installed
   - Accept Android licenses: `flutter doctor --android-licenses`

4. **iOS build issues:**
   - Make sure Xcode is installed and updated
   - Run `sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer`

### Development Workflow:

1. **Start development:**
   ```bash
   flutter run --hot-reload
   ```

2. **Hot reload changes:**
   - Press `r` in terminal while app is running
   - Or save files in your IDE

3. **Hot restart:**
   - Press `R` in terminal while app is running

4. **Stop the app:**
   - Press `q` in terminal

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── app.dart                     # Main app widget
├── core/                        # Core utilities
├── data/                        # Data layer (models, repositories, database)
├── domain/                      # Business logic
└── presentation/                # UI layer (screens, widgets, providers)
```

## Features Ready to Use

- ✅ **Onboarding Flow** - Currency selection, theme selection
- ✅ **Dashboard** - Overview with balance cards and quick stats
- ✅ **Navigation** - Bottom navigation between main sections
- ✅ **Theme Support** - Light/dark theme with system detection
- ✅ **Database** - Offline-first with Drift (SQLite)
- ✅ **State Management** - Riverpod for reactive state

## Features to Implement

The foundation is complete. You can now implement:
- Transaction management (add/edit/delete)
- Budget management
- Analytics and charts
- Category management
- Settings screen
- Export/import functionality

## Next Steps

1. Install Flutter SDK
2. Run the setup commands
3. Start the app with `flutter run`
4. Begin implementing the remaining features using the established patterns
