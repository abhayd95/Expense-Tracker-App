import 'dart:convert';
import 'package:hive/hive.dart';
import '../../domain/repositories/settings_repository.dart';
import '../models/app_settings.dart';
import '../db/database.dart';
import '../../core/constants/app_constants.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  static const String _settingsBoxName = 'settings';
  static const String _settingsKey = 'app_settings';
  static const String _firstLaunchKey = 'first_launch';

  final AppDatabase _database;
  late final Box<dynamic> _settingsBox;

  SettingsRepositoryImpl(this._database) {
    _initializeHive();
  }

  Future<void> _initializeHive() async {
    _settingsBox = await Hive.openBox<dynamic>(_settingsBoxName);
  }

  @override
  Future<AppSettings> getSettings() async {
    try {
      final settingsJson = _settingsBox.get(_settingsKey);
      if (settingsJson != null) {
        final Map<String, dynamic> settingsMap;
        if (settingsJson is String) {
          settingsMap = jsonDecode(settingsJson) as Map<String, dynamic>;
        } else {
          settingsMap = settingsJson as Map<String, dynamic>;
        }
        return AppSettings.fromJson(settingsMap);
      }
    } catch (e) {
      // If there's an error reading settings, return default settings
    }
    
    return const AppSettings();
  }

  @override
  Future<void> updateSettings(AppSettings settings) async {
    await _settingsBox.put(_settingsKey, settings.toJson());
  }

  @override
  Future<void> updateCurrency(String currencyCode) async {
    final currentSettings = await getSettings();
    final updatedSettings = currentSettings.updateCurrency(currencyCode);
    await updateSettings(updatedSettings);
  }

  @override
  Future<void> updateThemeMode(ThemeMode themeMode) async {
    final currentSettings = await getSettings();
    final updatedSettings = currentSettings.updateThemeMode(themeMode);
    await updateSettings(updatedSettings);
  }

  @override
  Future<void> updatePasscode(String? passcodeHash) async {
    final currentSettings = await getSettings();
    final updatedSettings = currentSettings.updatePasscode(passcodeHash);
    await updateSettings(updatedSettings);
  }

  @override
  Future<void> updateBiometric(bool enabled) async {
    final currentSettings = await getSettings();
    final updatedSettings = currentSettings.updateBiometric(enabled);
    await updateSettings(updatedSettings);
  }

  @override
  Future<void> updateNotifications({
    bool? enabled,
    bool? budgetAlerts,
    bool? reminders,
    int? reminderHour,
    int? reminderMinute,
  }) async {
    final currentSettings = await getSettings();
    final updatedSettings = currentSettings.updateNotifications(
      enabled: enabled,
      budgetAlerts: budgetAlerts,
      reminders: reminders,
      reminderHour: reminderHour,
      reminderMinute: reminderMinute,
    );
    await updateSettings(updatedSettings);
  }

  @override
  Future<bool> isFirstLaunch() async {
    return _settingsBox.get(_firstLaunchKey, defaultValue: true) as bool;
  }

  @override
  Future<void> markFirstLaunchCompleted() async {
    await _settingsBox.put(_firstLaunchKey, false);
  }

  @override
  Future<String> exportData() async {
    final Map<String, dynamic> exportData = {
      'version': '1.0.0',
      'exportDate': DateTime.now().toIso8601String(),
      'settings': (await getSettings()).toJson(),
      'transactions': await _exportTransactions(),
      'categories': await _exportCategories(),
      'budgets': await _exportBudgets(),
    };

    return jsonEncode(exportData);
  }

  @override
  Future<void> importData(String jsonData) async {
    try {
      final Map<String, dynamic> importData = jsonDecode(jsonData);
      
      // Import settings
      if (importData['settings'] != null) {
        final settings = AppSettings.fromJson(importData['settings'] as Map<String, dynamic>);
        await updateSettings(settings);
      }

      // Import categories
      if (importData['categories'] != null) {
        await _importCategories(importData['categories'] as List<dynamic>);
      }

      // Import budgets
      if (importData['budgets'] != null) {
        await _importBudgets(importData['budgets'] as List<dynamic>);
      }

      // Import transactions
      if (importData['transactions'] != null) {
        await _importTransactions(importData['transactions'] as List<dynamic>);
      }
    } catch (e) {
      throw Exception('Failed to import data: $e');
    }
  }

  @override
  Future<void> clearAllData() async {
    // Clear all tables
    await _database.transactionDao.permanentlyDeleteTransaction('');
    await _database.categoryDao.permanentlyDeleteCategory('');
    await _database.budgetDao.permanentlyDeleteBudget('');

    // Clear settings
    await _settingsBox.clear();

    // Re-seed default categories
    await _database.categoryDao.seedDefaultCategories();
  }

  Future<List<Map<String, dynamic>>> _exportTransactions() async {
    final transactions = await _database.transactionDao.getAllTransactions();
    return transactions.map((t) => {
      'id': t.id,
      'amountCents': t.amountCents,
      'type': t.type,
      'categoryId': t.categoryId,
      'subcategoryId': t.subcategoryId,
      'account': t.account,
      'date': t.date.toIso8601String(),
      'note': t.note,
      'attachmentPath': t.attachmentPath,
      'recurrence': t.recurrence,
      'reminderAt': t.reminderAt?.toIso8601String(),
      'createdAt': t.createdAt.toIso8601String(),
      'updatedAt': t.updatedAt.toIso8601String(),
      'isDeleted': t.isDeleted,
    }).toList();
  }

  Future<List<Map<String, dynamic>>> _exportCategories() async {
    final categories = await _database.categoryDao.getAllCategories();
    return categories.map((c) => {
      'id': c.id,
      'name': c.name,
      'type': c.type,
      'icon': c.icon,
      'color': c.color,
      'isDefault': c.isDefault,
      'createdAt': c.createdAt.toIso8601String(),
      'updatedAt': c.updatedAt.toIso8601String(),
      'isDeleted': c.isDeleted,
    }).toList();
  }

  Future<List<Map<String, dynamic>>> _exportBudgets() async {
    final budgets = await _database.budgetDao.getAllBudgets();
    return budgets.map((b) => {
      'id': b.id,
      'categoryId': b.categoryId,
      'month': b.month,
      'limitCents': b.limitCents,
      'createdAt': b.createdAt.toIso8601String(),
      'updatedAt': b.updatedAt.toIso8601String(),
      'isDeleted': b.isDeleted,
    }).toList();
  }

  Future<void> _importTransactions(List<dynamic> transactionsData) async {
    for (final data in transactionsData) {
      try {
        final transaction = TransactionsCompanion.insert(
          id: data['id'],
          amountCents: data['amountCents'],
          type: data['type'],
          categoryId: data['categoryId'],
          subcategoryId: Value(data['subcategoryId']),
          account: data['account'],
          date: DateTime.parse(data['date']),
          note: Value(data['note']),
          attachmentPath: Value(data['attachmentPath']),
          recurrence: data['recurrence'],
          reminderAt: Value(data['reminderAt'] != null ? DateTime.parse(data['reminderAt']) : null),
          createdAt: DateTime.parse(data['createdAt']),
          updatedAt: DateTime.parse(data['updatedAt']),
          isDeleted: data['isDeleted'],
        );
        await _database.transactionDao.insertTransaction(transaction);
      } catch (e) {
        // Skip invalid transactions
        continue;
      }
    }
  }

  Future<void> _importCategories(List<dynamic> categoriesData) async {
    for (final data in categoriesData) {
      try {
        final category = CategoriesCompanion.insert(
          id: data['id'],
          name: data['name'],
          type: data['type'],
          icon: data['icon'],
          color: data['color'],
          isDefault: data['isDefault'],
          createdAt: DateTime.parse(data['createdAt']),
          updatedAt: DateTime.parse(data['updatedAt']),
          isDeleted: data['isDeleted'],
        );
        await _database.categoryDao.insertCategory(category);
      } catch (e) {
        // Skip invalid categories
        continue;
      }
    }
  }

  Future<void> _importBudgets(List<dynamic> budgetsData) async {
    for (final data in budgetsData) {
      try {
        final budget = BudgetsCompanion.insert(
          id: data['id'],
          categoryId: data['categoryId'],
          month: data['month'],
          limitCents: data['limitCents'],
          createdAt: DateTime.parse(data['createdAt']),
          updatedAt: DateTime.parse(data['updatedAt']),
          isDeleted: data['isDeleted'],
        );
        await _database.budgetDao.insertBudget(budget);
      } catch (e) {
        // Skip invalid budgets
        continue;
      }
    }
  }
}