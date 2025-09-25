import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_settings.freezed.dart';
part 'app_settings.g.dart';

@freezed
class AppSettings with _$AppSettings {
  const factory AppSettings({
    @Default('INR') String baseCurrencyCode,
    @Default(ThemeMode.system) ThemeMode themeMode,
    String? passcodeHash,
    @Default(false) bool biometricEnabled,
    @Default(true) bool notificationsEnabled,
    @Default(true) bool budgetAlertsEnabled,
    @Default(true) bool reminderNotificationsEnabled,
    @Default(9) int reminderHour, // 24-hour format
    @Default(0) int reminderMinute,
  }) = _AppSettings;

  factory AppSettings.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsFromJson(json);
}

@JsonEnum()
enum ThemeMode {
  @JsonValue('system')
  system,
  @JsonValue('light')
  light,
  @JsonValue('dark')
  dark,
}

extension AppSettingsExtension on AppSettings {
  /// Create a copy with updated currency
  AppSettings updateCurrency(String currencyCode) {
    return copyWith(baseCurrencyCode: currencyCode);
  }

  /// Create a copy with updated theme mode
  AppSettings updateThemeMode(ThemeMode mode) {
    return copyWith(themeMode: mode);
  }

  /// Create a copy with updated passcode
  AppSettings updatePasscode(String? passcodeHash) {
    return copyWith(passcodeHash: passcodeHash);
  }

  /// Create a copy with updated biometric setting
  AppSettings updateBiometric(bool enabled) {
    return copyWith(biometricEnabled: enabled);
  }

  /// Create a copy with updated notification settings
  AppSettings updateNotifications({
    bool? enabled,
    bool? budgetAlerts,
    bool? reminders,
    int? reminderHour,
    int? reminderMinute,
  }) {
    return copyWith(
      notificationsEnabled: enabled ?? notificationsEnabled,
      budgetAlertsEnabled: budgetAlerts ?? budgetAlertsEnabled,
      reminderNotificationsEnabled: reminders ?? reminderNotificationsEnabled,
      reminderHour: reminderHour ?? this.reminderHour,
      reminderMinute: reminderMinute ?? this.reminderMinute,
    );
  }

  /// Check if passcode is set
  bool get hasPasscode => passcodeHash != null && passcodeHash!.isNotEmpty;

  /// Check if security is enabled (passcode or biometric)
  bool get isSecurityEnabled => hasPasscode || biometricEnabled;

  /// Get the reminder time as DateTime (today with specified hour/minute)
  DateTime get reminderTime {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day, reminderHour, reminderMinute);
  }
}

extension ThemeModeExtension on ThemeMode {
  String get displayName {
    switch (this) {
      case ThemeMode.system:
        return 'System';
      case ThemeMode.light:
        return 'Light';
      case ThemeMode.dark:
        return 'Dark';
    }
  }

  String get description {
    switch (this) {
      case ThemeMode.system:
        return 'Follow system theme';
      case ThemeMode.light:
        return 'Always use light theme';
      case ThemeMode.dark:
        return 'Always use dark theme';
    }
  }
}
