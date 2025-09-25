import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';
import 'package:sqlite3_flutter_libs/sqlite3_flutter_libs.dart';

import 'tables.dart';
import 'daos.dart';

part 'database.g.dart';

@DriftDatabase(tables: [Transactions, Categories, Budgets], daos: [TransactionDao, CategoryDao, BudgetDao])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      await _seedDefaultData();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        // Future migrations will be handled here
      },
    );

  Future<void> _seedDefaultData() async {
    // Seed default categories
    await _seedDefaultCategories();
  }

  Future<void> _seedDefaultCategories() async {
    const defaultExpenseCategories = [
      {'name': 'Food', 'icon': 'restaurant', 'color': 0xFFFF5722},
      {'name': 'Transport', 'icon': 'directions_car', 'color': 0xFF2196F3},
      {'name': 'Shopping', 'icon': 'shopping_bag', 'color': 0xFFE91E63},
      {'name': 'Bills', 'icon': 'receipt', 'color': 0xFF9C27B0},
      {'name': 'Entertainment', 'icon': 'movie', 'color': 0xFF673AB7},
      {'name': 'Health', 'icon': 'local_hospital', 'color': 0xFF4CAF50},
      {'name': 'Education', 'icon': 'school', 'color': 0xFF3F51B5},
      {'name': 'Travel', 'icon': 'flight', 'color': 0xFF00BCD4},
      {'name': 'Other', 'icon': 'more_horiz', 'color': 0xFF607D8B},
    ];

    const defaultIncomeCategories = [
      {'name': 'Salary', 'icon': 'work', 'color': 0xFF4CAF50},
      {'name': 'Business', 'icon': 'business', 'color': 0xFF2196F3},
      {'name': 'Gifts', 'icon': 'card_giftcard', 'color': 0xFFE91E63},
      {'name': 'Interest', 'icon': 'trending_up', 'color': 0xFF9C27B0},
      {'name': 'Other', 'icon': 'more_horiz', 'color': 0xFF607D8B},
    ];

    // Insert expense categories
    for (final category in defaultExpenseCategories) {
      await into(categories).insert(
        CategoriesCompanion.insert(
          id: Value(category['name']!.toLowerCase().replaceAll(' ', '_')),
          name: category['name']!,
          type: const Value('expense'),
          icon: category['icon']!,
          color: category['color']!,
          isDefault: const Value(true),
        ),
      );
    }

    // Insert income categories
    for (final category in defaultIncomeCategories) {
      await into(categories).insert(
        CategoriesCompanion.insert(
          id: Value(category['name']!.toLowerCase().replaceAll(' ', '_')),
          name: category['name']!,
          type: const Value('income'),
          icon: category['icon']!,
          color: category['color']!,
          isDefault: const Value(true),
        ),
      );
    }
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'expense_tracker.db'));

    if (Platform.isAndroid) {
      await applyWorkaroundToOpenSqlite3OnOldAndroidVersions();
    }

    final cachebase = (await getTemporaryDirectory()).path;
    sqlite3.tempDirectory = cachebase;

    return NativeDatabase.createInBackground(file);
  });
}