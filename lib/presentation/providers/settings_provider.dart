import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/repositories/settings_repository.dart';
import '../../data/models/app_settings.dart';
import '../providers/theme_provider.dart';

final isFirstLaunchProvider = FutureProvider<bool>((ref) async {
  final settingsRepository = ref.read(settingsRepositoryProvider);
  return await settingsRepository.isFirstLaunch();
});

final appSettingsProvider = FutureProvider<AppSettings>((ref) async {
  final settingsRepository = ref.read(settingsRepositoryProvider);
  return await settingsRepository.getSettings();
});

class SettingsNotifier extends StateNotifier<AsyncValue<AppSettings>> {
  final SettingsRepository _settingsRepository;

  SettingsNotifier(this._settingsRepository) : super(const AsyncValue.loading()) {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    try {
      state = const AsyncValue.loading();
      final settings = await _settingsRepository.getSettings();
      state = AsyncValue.data(settings);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> updateCurrency(String currencyCode) async {
    try {
      await _settingsRepository.updateCurrency(currencyCode);
      await _loadSettings();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> updateThemeMode(ThemeMode themeMode) async {
    try {
      await _settingsRepository.updateThemeMode(themeMode);
      await _loadSettings();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> updatePasscode(String? passcodeHash) async {
    try {
      await _settingsRepository.updatePasscode(passcodeHash);
      await _loadSettings();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> updateBiometric(bool enabled) async {
    try {
      await _settingsRepository.updateBiometric(enabled);
      await _loadSettings();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> updateNotifications({
    bool? enabled,
    bool? budgetAlerts,
    bool? reminders,
    int? reminderHour,
    int? reminderMinute,
  }) async {
    try {
      await _settingsRepository.updateNotifications(
        enabled: enabled,
        budgetAlerts: budgetAlerts,
        reminders: reminders,
        reminderHour: reminderHour,
        reminderMinute: reminderMinute,
      );
      await _loadSettings();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> markFirstLaunchCompleted() async {
    try {
      await _settingsRepository.markFirstLaunchCompleted();
      await _loadSettings();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<String> exportData() async {
    try {
      return await _settingsRepository.exportData();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
      rethrow;
    }
  }

  Future<void> importData(String jsonData) async {
    try {
      await _settingsRepository.importData(jsonData);
      await _loadSettings();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> clearAllData() async {
    try {
      await _settingsRepository.clearAllData();
      await _loadSettings();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}

final settingsNotifierProvider = StateNotifierProvider<SettingsNotifier, AsyncValue<AppSettings>>((ref) {
  final settingsRepository = ref.read(settingsRepositoryProvider);
  return SettingsNotifier(settingsRepository);
});