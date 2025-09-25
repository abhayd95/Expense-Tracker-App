import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/repositories/settings_repository.dart';
import '../../data/models/app_settings.dart';
import 'settings_provider.dart';

final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

final appThemeProvider = FutureProvider<ThemeMode>((ref) async {
  final settingsRepository = ref.read(settingsRepositoryProvider);
  final settings = await settingsRepository.getSettings();
  
  // Update the state provider with the loaded theme mode
  ref.read(themeModeProvider.notifier).state = settings.themeMode;
  
  return settings.themeMode;
});

class ThemeNotifier extends StateNotifier<ThemeMode> {
  final SettingsRepository _settingsRepository;

  ThemeNotifier(this._settingsRepository) : super(ThemeMode.system) {
    _loadThemeMode();
  }

  Future<void> _loadThemeMode() async {
    final settings = await _settingsRepository.getSettings();
    state = settings.themeMode;
  }

  Future<void> setThemeMode(ThemeMode themeMode) async {
    state = themeMode;
    final settings = await _settingsRepository.getSettings();
    await _settingsRepository.updateThemeMode(themeMode);
  }

  Future<void> toggleTheme() async {
    switch (state) {
      case ThemeMode.light:
        await setThemeMode(ThemeMode.dark);
        break;
      case ThemeMode.dark:
        await setThemeMode(ThemeMode.light);
        break;
      case ThemeMode.system:
        // If system, toggle to light
        await setThemeMode(ThemeMode.light);
        break;
    }
  }
}

final themeNotifierProvider = StateNotifierProvider<ThemeNotifier, ThemeMode>((ref) {
  final settingsRepository = ref.read(settingsRepositoryProvider);
  return ThemeNotifier(settingsRepository);
});
