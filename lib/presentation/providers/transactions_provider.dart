import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/transactions_repository.dart';
import '../../data/repositories/transactions_repository_impl.dart';
import '../../data/repositories/categories_repository.dart';
import '../../data/repositories/categories_repository_impl.dart';
import '../../data/db/database.dart';
import '../../data/models/transaction_entity.dart';
import '../../data/models/category_entity.dart';

// Database provider
final databaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase.instance;
});

// Repository providers
final transactionsRepositoryProvider = Provider<TransactionsRepository>((ref) {
  final database = ref.read(databaseProvider);
  return TransactionsRepositoryImpl(database);
});

final categoriesRepositoryProvider = Provider<CategoriesRepository>((ref) {
  final database = ref.read(databaseProvider);
  return CategoriesRepositoryImpl(database);
});

// Transactions state provider
final transactionsProvider = StateNotifierProvider<TransactionsNotifier, AsyncValue<List<TransactionEntity>>>((ref) {
  final repository = ref.read(transactionsRepositoryProvider);
  return TransactionsNotifier(repository);
});

// Categories state provider
final categoriesProvider = StateNotifierProvider<CategoriesNotifier, AsyncValue<List<CategoryEntity>>>((ref) {
  final repository = ref.read(categoriesRepositoryProvider);
  return CategoriesNotifier(repository);
});

class TransactionsNotifier extends StateNotifier<AsyncValue<List<TransactionEntity>>> {
  final TransactionsRepository _repository;

  TransactionsNotifier(this._repository) : super(const AsyncValue.loading());

  /// Load all transactions
  Future<void> loadTransactions({
    DateTime? startDate,
    DateTime? endDate,
    TransactionType? type,
    String? categoryId,
  }) async {
    try {
      state = const AsyncValue.loading();
      final transactions = await _repository.getTransactions(
        startDate: startDate,
        endDate: endDate,
        type: type,
        categoryId: categoryId,
      );
      state = AsyncValue.data(transactions);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  /// Create a new transaction
  Future<void> createTransaction(TransactionEntity transaction) async {
    try {
      await _repository.createTransaction(transaction);
      // Reload transactions
      await loadTransactions();
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }

  /// Update an existing transaction
  Future<void> updateTransaction(TransactionEntity transaction) async {
    try {
      await _repository.updateTransaction(transaction);
      // Reload transactions
      await loadTransactions();
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }

  /// Delete a transaction
  Future<void> deleteTransaction(String id) async {
    try {
      await _repository.deleteTransaction(id);
      // Reload transactions
      await loadTransactions();
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }

  /// Get transaction by ID
  Future<TransactionEntity?> getTransactionById(String id) async {
    try {
      return await _repository.getTransactionById(id);
    } catch (e) {
      return null;
    }
  }

  /// Get total amount with filters
  Future<double> getTotalAmount({
    DateTime? startDate,
    DateTime? endDate,
    TransactionType? type,
    String? categoryId,
  }) async {
    try {
      return await _repository.getTotalAmount(
        startDate: startDate,
        endDate: endDate,
        type: type,
        categoryId: categoryId,
      );
    } catch (e) {
      return 0.0;
    }
  }
}

class CategoriesNotifier extends StateNotifier<AsyncValue<List<CategoryEntity>>> {
  final CategoriesRepository _repository;

  CategoriesNotifier(this._repository) : super(const AsyncValue.loading());

  /// Load all categories
  Future<void> loadCategories({
    CategoryType? type,
    bool? isDefault,
  }) async {
    try {
      state = const AsyncValue.loading();
      final categories = await _repository.getCategories(
        type: type,
        isDefault: isDefault,
      );
      state = AsyncValue.data(categories);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  /// Create a new category
  Future<void> createCategory(CategoryEntity category) async {
    try {
      await _repository.createCategory(category);
      // Reload categories
      await loadCategories();
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }

  /// Update an existing category
  Future<void> updateCategory(CategoryEntity category) async {
    try {
      await _repository.updateCategory(category);
      // Reload categories
      await loadCategories();
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }

  /// Delete a category
  Future<void> deleteCategory(String id) async {
    try {
      await _repository.deleteCategory(id);
      // Reload categories
      await loadCategories();
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }

  /// Get category by ID
  Future<CategoryEntity?> getCategoryById(String id) async {
    try {
      return await _repository.getCategoryById(id);
    } catch (e) {
      return null;
    }
  }
}
