import '../../data/models/app_settings.dart';

abstract class SettingsRepository {
  /// Get current app settings
  Future<AppSettings> getSettings();

  /// Update app settings
  Future<void> updateSettings(AppSettings settings);

  /// Update base currency
  Future<void> updateCurrency(String currencyCode);

  /// Update theme mode
  Future<void> updateThemeMode(ThemeMode themeMode);

  /// Update passcode
  Future<void> updatePasscode(String? passcodeHash);

  /// Update biometric setting
  Future<void> updateBiometric(bool enabled);

  /// Update notification settings
  Future<void> updateNotifications({
    bool? enabled,
    bool? budgetAlerts,
    bool? reminders,
    int? reminderHour,
    int? reminderMinute,
  });

  /// Check if this is the first launch
  Future<bool> isFirstLaunch();

  /// Mark first launch as completed
  Future<void> markFirstLaunchCompleted();

  /// Export data to JSON
  Future<String> exportData();

  /// Import data from JSON
  Future<void> importData(String jsonData);

  /// Clear all data
  Future<void> clearAllData();
}