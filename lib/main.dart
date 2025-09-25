import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'app.dart';
import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'data/db/database.dart';
import 'data/repositories/transaction_repository_impl.dart';
import 'data/repositories/category_repository_impl.dart';
import 'data/repositories/budget_repository_impl.dart';
import 'data/repositories/settings_repository_impl.dart';
import 'domain/repositories/transaction_repository.dart';
import 'domain/repositories/category_repository.dart';
import 'domain/repositories/budget_repository.dart';
import 'domain/repositories/settings_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Initialize Hive
  await _initializeHive();

  // Initialize database and repositories
  final database = AppDatabase();
  final transactionRepository = TransactionRepositoryImpl(database);
  final categoryRepository = CategoryRepositoryImpl(database);
  final budgetRepository = BudgetRepositoryImpl(database);
  final settingsRepository = SettingsRepositoryImpl(database);

  runApp(
    ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(database),
        transactionRepositoryProvider.overrideWithValue(transactionRepository),
        categoryRepositoryProvider.overrideWithValue(categoryRepository),
        budgetRepositoryProvider.overrideWithValue(budgetRepository),
        settingsRepositoryProvider.overrideWithValue(settingsRepository),
      ],
      child: const ExpenseTrackerApp(),
    ),
  );
}

Future<void> _initializeHive() async {
  final appDocumentDir = await getApplicationDocumentsDirectory();
  Hive.init(appDocumentDir.path);
}

// Provider definitions
final databaseProvider = Provider<AppDatabase>((ref) {
  throw UnimplementedError();
});

final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  throw UnimplementedError();
});

final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  throw UnimplementedError();
});

final budgetRepositoryProvider = Provider<BudgetRepository>((ref) {
  throw UnimplementedError();
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  throw UnimplementedError();
});