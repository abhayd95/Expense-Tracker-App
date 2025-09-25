import '../../data/models/transaction_entity.dart';

abstract class TransactionRepository {
  /// Get all transactions
  Future<List<TransactionEntity>> getAllTransactions();

  /// Get transactions by date range
  Future<List<TransactionEntity>> getTransactionsByDateRange(
    DateTime startDate,
    DateTime endDate,
  );

  /// Get transactions by type
  Future<List<TransactionEntity>> getTransactionsByType(TransactionType type);

  /// Get transactions by category
  Future<List<TransactionEntity>> getTransactionsByCategory(String categoryId);

  /// Get transactions by account type
  Future<List<TransactionEntity>> getTransactionsByAccount(AccountType account);

  /// Get recurring transactions
  Future<List<TransactionEntity>> getRecurringTransactions();

  /// Get transactions with reminders
  Future<List<TransactionEntity>> getTransactionsWithReminders();

  /// Get total amount by type and date range
  Future<double> getTotalAmountByTypeAndDateRange(
    TransactionType type,
    DateTime startDate,
    DateTime endDate,
  );

  /// Get monthly totals for the last N months
  Future<List<MonthlyTotal>> getMonthlyTotals(int months);

  /// Get category totals for date range
  Future<List<CategoryTotal>> getCategoryTotals(
    DateTime startDate,
    DateTime endDate,
  );

  /// Get daily totals for date range
  Future<List<DailyTotal>> getDailyTotals(
    DateTime startDate,
    DateTime endDate,
  );

  /// Get transaction by ID
  Future<TransactionEntity?> getTransactionById(String id);

  /// Add a new transaction
  Future<String> addTransaction(TransactionEntity transaction);

  /// Update an existing transaction
  Future<void> updateTransaction(TransactionEntity transaction);

  /// Delete a transaction
  Future<void> deleteTransaction(String id);

  /// Permanently delete a transaction
  Future<void> permanentlyDeleteTransaction(String id);

  /// Search transactions by note
  Future<List<TransactionEntity>> searchTransactionsByNote(String query);

  /// Get transactions for recurring materialization
  Future<List<TransactionEntity>> getTransactionsForRecurringMaterialization(
    DateTime date,
  );

  /// Materialize recurring transactions for a specific date
  Future<List<TransactionEntity>> materializeRecurringTransactions(
    DateTime date,
  );
}

class MonthlyTotal {
  final TransactionType type;
  final DateTime month;
  final double total;

  MonthlyTotal({
    required this.type,
    required this.month,
    required this.total,
  });
}

class CategoryTotal {
  final String categoryId;
  final TransactionType type;
  final double total;

  CategoryTotal({
    required this.categoryId,
    required this.type,
    required this.total,
  });
}

class DailyTotal {
  final DateTime day;
  final TransactionType type;
  final double total;

  DailyTotal({
    required this.day,
    required this.type,
    required this.total,
  });
}
