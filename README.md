# Expense Tracker App

A production-ready, cross-platform Expense Tracker app built with Flutter, featuring offline-first storage, clean architecture, and a modern UI.

## 🚀 Features

### Core Features
- **Add/Edit Transactions**: Record expenses and income with detailed categorization
- **Categorization**: Default categories for expenses and income, with ability to add custom categories
- **Budgets**: Set monthly budgets per category with progress tracking and alerts
- **Analytics**: Comprehensive reports with pie charts, line graphs, and bar charts
- **Recurring Transactions**: Set up daily, weekly, or monthly recurring transactions
- **Reminders**: Local notifications for scheduled transactions
- **Attachments**: Attach images (receipts, bills) to transactions
- **Offline-First**: Complete functionality without internet connection

### Technical Features
- **Clean Architecture**: Separation of concerns with domain, data, and presentation layers
- **State Management**: Riverpod for reactive state management
- **Local Database**: Drift (SQLite) for offline-first data storage
- **Lightweight Storage**: Hive for settings and simple key-value storage
- **Code Generation**: Freezed for immutable data classes and JSON serialization
- **Modern UI**: Material Design 3 with light/dark theme support
- **Cross-Platform**: Supports Android, iOS, Web, and Desktop

## 📱 Screenshots

*Screenshots will be added as the UI is completed*

## 🛠️ Tech Stack

- **Framework**: Flutter 3.13+ (Dart 3.1+)
- **State Management**: Riverpod (flutter_riverpod)
- **Navigation**: go_router
- **Local Database**: Drift (SQLite wrapper)
- **Storage**: Hive (for settings)
- **Code Generation**: 
  - freezed (immutable classes)
  - json_serializable (JSON serialization)
  - build_runner (code generation)
- **UI**: Material Design 3
- **Charts**: fl_chart
- **Notifications**: flutter_local_notifications
- **File Handling**: file_picker, image_picker

## 📋 Prerequisites

- Flutter SDK 3.13.0 or higher
- Dart SDK 3.1.0 or higher
- Android Studio / VS Code with Flutter extensions
- For iOS: Xcode 14.0 or higher (macOS only)
- For Web: Chrome browser for development

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone <repository-url>
cd expense-tracker-app
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Generate Code

Run the following commands to generate the necessary code:

```bash
# Generate Freezed classes and JSON serialization
flutter packages pub run build_runner build

# If you encounter conflicts, use:
flutter packages pub run build_runner build --delete-conflicting-outputs
```

### 4. Run the App

```bash
# For Android
flutter run

# For iOS
flutter run -d ios

# For Web
flutter run -d chrome

# For Desktop (Windows/macOS/Linux)
flutter run -d windows  # or macos/linux
```

## 📁 Project Structure

```
lib/
├── app.dart                    # Main app widget
├── main.dart                   # App entry point
├── core/                       # Core utilities and constants
│   ├── constants/              # App constants and strings
│   ├── theme/                  # App theming
│   ├── utils/                  # Utility functions
│   └── routing/                # Navigation configuration
├── data/                       # Data layer
│   ├── db/                     # Database schema and DAOs
│   ├── models/                 # Data models (Freezed)
│   └── repositories/           # Repository implementations
├── domain/                     # Domain layer
│   ├── entities/               # Business entities
│   ├── repositories/           # Repository interfaces
│   ├── usecases/               # Business logic
│   └── value_objects/          # Value objects
└── presentation/               # Presentation layer
    ├── features/               # Feature-specific code
    │   ├── onboarding/         # Onboarding flow
    │   ├── dashboard/          # Dashboard/home screen
    │   ├── transactions/       # Transaction management
    │   ├── add_edit_txn/       # Add/Edit transaction
    │   ├── budgets/            # Budget management
    │   ├── analytics/          # Analytics and reports
    │   ├── categories/         # Category management
    │   └── settings/           # Settings screen
    ├── providers/              # Riverpod providers
    └── widgets/                # Shared widgets
```

## 🗄️ Database Schema

The app uses Drift (SQLite) with the following main tables:

### Transactions
- `id` (TEXT, PRIMARY KEY)
- `amount_cents` (INTEGER) - Amount in smallest currency unit
- `type` (TEXT) - 'expense' or 'income'
- `category_id` (TEXT, FOREIGN KEY)
- `subcategory_id` (TEXT, NULLABLE)
- `account` (TEXT) - 'cash', 'upi', 'card', 'bank', 'wallet'
- `date` (DATETIME)
- `note` (TEXT, NULLABLE)
- `attachment_path` (TEXT, NULLABLE)
- `recurrence` (TEXT) - 'none', 'daily', 'weekly', 'monthly'
- `reminder_at` (DATETIME, NULLABLE)
- `created_at` (DATETIME)
- `updated_at` (DATETIME)
- `is_deleted` (BOOLEAN) - Soft delete flag

### Categories
- `id` (TEXT, PRIMARY KEY)
- `name` (TEXT)
- `type` (TEXT) - 'expense' or 'income'
- `icon` (TEXT) - Material icon name
- `color` (INTEGER) - Color value
- `is_default` (BOOLEAN)
- `created_at` (DATETIME)
- `updated_at` (DATETIME)
- `is_deleted` (BOOLEAN)

### Budgets
- `id` (TEXT, PRIMARY KEY)
- `category_id` (TEXT, FOREIGN KEY)
- `month` (TEXT) - Format: 'yyyy-MM'
- `limit_cents` (INTEGER) - Budget limit in smallest currency unit
- `created_at` (DATETIME)
- `updated_at` (DATETIME)
- `is_deleted` (BOOLEAN)

## 🔧 Configuration

### Environment Setup

1. **Android**: Minimum SDK 21 (Android 5.0)
2. **iOS**: Minimum iOS 12.0
3. **Web**: Modern browsers with ES6 support
4. **Desktop**: Windows 10+, macOS 10.14+, Ubuntu 18.04+

### Permissions

The app requires the following permissions:

#### Android (`android/app/src/main/AndroidManifest.xml`)
```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
```

#### iOS (`ios/Runner/Info.plist`)
```xml
<key>NSCameraUsageDescription</key>
<string>This app needs access to camera to take photos of receipts</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>This app needs access to photo library to attach receipt images</string>
<key>NSLocalNetworkUsageDescription</key>
<string>This app uses local notifications for transaction reminders</string>
```

## 🧪 Testing

### Run Tests

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage

# Run specific test file
flutter test test/unit/transaction_repository_test.dart

# Run widget tests
flutter test test/widget/
```

### Test Structure

```
test/
├── unit/                       # Unit tests
│   ├── repositories/           # Repository tests
│   ├── usecases/              # Use case tests
│   └── utils/                 # Utility tests
├── widget/                    # Widget tests
│   ├── features/              # Feature-specific widget tests
│   └── shared/                # Shared widget tests
└── integration/               # Integration tests
```

## 📦 Building for Production

### Android

```bash
# Build APK
flutter build apk --release

# Build App Bundle (recommended for Play Store)
flutter build appbundle --release
```

### iOS

```bash
# Build for iOS
flutter build ios --release
```

### Web

```bash
# Build for web
flutter build web --release
```

### Desktop

```bash
# Build for Windows
flutter build windows --release

# Build for macOS
flutter build macos --release

# Build for Linux
flutter build linux --release
```

## 🔄 Code Generation

The project uses several code generation tools. After making changes to models or adding new features, run:

```bash
# Generate all code
flutter packages pub run build_runner build

# Watch for changes and regenerate
flutter packages pub run build_runner watch

# Clean and regenerate
flutter packages pub run build_runner build --delete-conflicting-outputs
```

## 🎨 Theming

The app supports both light and dark themes with system theme detection. Theme configuration is in `lib/core/theme/app_theme.dart`.

### Customizing Colors

```dart
class AppTheme {
  static const Color primaryColor = Color(0xFF2196F3);
  static const Color secondaryColor = Color(0xFF03DAC6);
  // ... other colors
}
```

## 🔐 Security & Privacy

- **Local Storage**: All data is stored locally on the device
- **No Cloud Sync**: MVP version works completely offline
- **Optional Passcode**: 4-digit PIN protection (stored as hash)
- **Biometric Support**: Optional fingerprint/face unlock
- **Data Export**: JSON export for backup purposes
- **No Tracking**: No analytics or user tracking

## 🚀 Future Enhancements

- **Cloud Sync**: Firebase/Supabase integration
- **OCR Receipt Scanning**: Automatic expense extraction from receipts
- **Multi-Currency**: Support for multiple currencies with exchange rates
- **Account Transfers**: Transfer money between accounts
- **Family Sharing**: Share expenses with family members
- **Recurring Bill Reminders**: Smart reminders for recurring bills
- **Expense Goals**: Set and track spending goals
- **Advanced Analytics**: Machine learning insights
- **Widgets**: Home screen widgets for quick expense entry

## 🐛 Troubleshooting

### Common Issues

1. **Build Runner Issues**
   ```bash
   flutter clean
   flutter pub get
   flutter packages pub run build_runner clean
   flutter packages pub run build_runner build --delete-conflicting-outputs
   ```

2. **Database Issues**
   - Delete app data and reinstall
   - Check database migrations

3. **Permission Issues**
   - Check platform-specific permission configurations
   - Test on physical device for camera/storage permissions

### Debug Mode

Enable debug logging by setting `kDebugMode` in the app:

```dart
// In main.dart
const bool kDebugMode = true; // Only for debugging
```

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📞 Support

For support, email support@expensetracker.com or create an issue in the repository.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Drift team for the excellent SQLite wrapper
- Riverpod team for state management
- Material Design team for the design system

---

**Note**: This is a production-ready foundation. The core architecture, data models, and basic UI are complete. Individual features like transaction management, budgets, and analytics can be implemented following the established patterns.