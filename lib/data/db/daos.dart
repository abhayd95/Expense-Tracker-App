import 'package:drift/drift.dart';
import '../models/transaction_entity.dart';
import '../models/category_entity.dart';
import '../models/budget_entity.dart';
import 'database.dart';
import 'tables.dart';

part 'daos.g.dart';

@DriftAccessor(tables: [Transactions, Categories, Budgets])
class TransactionDao extends DatabaseAccessor<AppDatabase> with _$TransactionDaoMixin {
  TransactionDao(AppDatabase db) : super(db);

  /// Get all transactions (excluding deleted)
  Future<List<Transaction>> getAllTransactions() async {
    return await (select(transactions)..where((t) => t.isDeleted.equals(false))).get();
  }

  /// Insert a new transaction
  Future<int> insertTransaction(TransactionsCompanion transaction) async {
    return await into(transactions).insert(transaction);
  }

  /// Update an existing transaction
  Future<bool> updateTransaction(String id, TransactionsCompanion transaction) async {
    return await update(transactions).replace(transaction.copyWith(id: Value(id)));
  }

  /// Delete a transaction (soft delete)
  Future<int> deleteTransaction(String id) async {
    return await (update(transactions)..where((t) => t.id.equals(id)))
        .write(const TransactionsCompanion(isDeleted: Value(true)));
  }

  /// Permanently delete a transaction
  Future<int> permanentlyDeleteTransaction(String id) async {
    return await (delete(transactions)..where((t) => t.id.equals(id))).go();
  }
}

@DriftAccessor(tables: [Categories])
class CategoryDao extends DatabaseAccessor<AppDatabase> with _$CategoryDaoMixin {
  CategoryDao(AppDatabase db) : super(db);

  /// Get all categories (excluding deleted)
  Future<List<Category>> getAllCategories() async {
    return await (select(categories)..where((c) => c.isDeleted.equals(false))).get();
  }

  /// Insert a new category
  Future<int> insertCategory(CategoriesCompanion category) async {
    return await into(categories).insert(category);
  }

  /// Update an existing category
  Future<bool> updateCategory(String id, CategoriesCompanion category) async {
    return await update(categories).replace(category.copyWith(id: Value(id)));
  }

  /// Delete a category (soft delete)
  Future<int> deleteCategory(String id) async {
    return await (update(categories)..where((c) => c.id.equals(id)))
        .write(const CategoriesCompanion(isDeleted: Value(true)));
  }

  /// Permanently delete a category
  Future<int> permanentlyDeleteCategory(String id) async {
    return await (delete(categories)..where((c) => c.id.equals(id))).go();
  }
}

@DriftAccessor(tables: [Budgets])
class BudgetDao extends DatabaseAccessor<AppDatabase> with _$BudgetDaoMixin {
  BudgetDao(AppDatabase db) : super(db);

  /// Get all budgets (excluding deleted)
  Future<List<Budget>> getAllBudgets() async {
    return await (select(budgets)..where((b) => b.isDeleted.equals(false))).get();
  }

  /// Insert a new budget
  Future<int> insertBudget(BudgetsCompanion budget) async {
    return await into(budgets).insert(budget);
  }

  /// Update an existing budget
  Future<bool> updateBudget(String id, BudgetsCompanion budget) async {
    return await update(budgets).replace(budget.copyWith(id: Value(id)));
  }

  /// Delete a budget (soft delete)
  Future<int> deleteBudget(String id) async {
    return await (update(budgets)..where((b) => b.id.equals(id)))
        .write(const BudgetsCompanion(isDeleted: Value(true)));
  }

  /// Permanently delete a budget
  Future<int> permanentlyDeleteBudget(String id) async {
    return await (delete(budgets)..where((b) => b.id.equals(id))).go();
  }
}