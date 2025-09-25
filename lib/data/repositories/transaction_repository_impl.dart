import '../../domain/repositories/transaction_repository.dart';
import '../models/transaction_entity.dart';
import '../db/database.dart';
import '../db/daos.dart';
import '../../core/utils/date_utils.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final AppDatabase _database;

  TransactionRepositoryImpl(this._database);

  @override
  Future<List<TransactionEntity>> getAllTransactions() async {
    final transactions = await _database.transactionDao.getAllTransactions();
    return transactions.map(_mapToEntity).toList();
  }

  @override
  Future<List<TransactionEntity>> getTransactionsByDateRange(
    DateTime startDate,
    DateTime endDate,
  ) async {
    final transactions = await _database.transactionDao.getTransactionsByDateRange(
      startDate,
      endDate,
    );
    return transactions.map(_mapToEntity).toList();
  }

  @override
  Future<List<TransactionEntity>> getTransactionsByType(TransactionType type) async {
    final transactions = await _database.transactionDao.getTransactionsByType(type.name);
    return transactions.map(_mapToEntity).toList();
  }

  @override
  Future<List<TransactionEntity>> getTransactionsByCategory(String categoryId) async {
    final transactions = await _database.transactionDao.getTransactionsByCategory(categoryId);
    return transactions.map(_mapToEntity).toList();
  }

  @override
  Future<List<TransactionEntity>> getTransactionsByAccount(AccountType account) async {
    final transactions = await _database.transactionDao.getTransactionsByAccount(account.name);
    return transactions.map(_mapToEntity).toList();
  }

  @override
  Future<List<TransactionEntity>> getRecurringTransactions() async {
    final transactions = await _database.transactionDao.getRecurringTransactions();
    return transactions.map(_mapToEntity).toList();
  }

  @override
  Future<List<TransactionEntity>> getTransactionsWithReminders() async {
    final transactions = await _database.transactionDao.getTransactionsWithReminders();
    return transactions.map(_mapToEntity).toList();
  }

  @override
  Future<double> getTotalAmountByTypeAndDateRange(
    TransactionType type,
    DateTime startDate,
    DateTime endDate,
  ) async {
    final totalCents = await _database.transactionDao.getTotalAmountByTypeAndDateRange(
      type.name,
      startDate,
      endDate,
    );
    return totalCents / 100.0;
  }

  @override
  Future<List<MonthlyTotal>> getMonthlyTotals(int months) async {
    final results = await _database.transactionDao.getMonthlyTotals(months);
    return results.map((result) => MonthlyTotal(
      type: TransactionType.values.firstWhere((e) => e.name == result.type),
      month: result.month,
      total: (result.total ?? 0) / 100.0,
    )).toList();
  }

  @override
  Future<List<CategoryTotal>> getCategoryTotals(
    DateTime startDate,
    DateTime endDate,
  ) async {
    final results = await _database.transactionDao.getCategoryTotals(startDate, endDate);
    return results.map((result) => CategoryTotal(
      categoryId: result.categoryId,
      type: TransactionType.values.firstWhere((e) => e.name == result.type),
      total: (result.total ?? 0) / 100.0,
    )).toList();
  }

  @override
  Future<List<DailyTotal>> getDailyTotals(
    DateTime startDate,
    DateTime endDate,
  ) async {
    final results = await _database.transactionDao.getDailyTotals(startDate, endDate);
    return results.map((result) => DailyTotal(
      day: result.day,
      type: TransactionType.values.firstWhere((e) => e.name == result.type),
      total: (result.total ?? 0) / 100.0,
    )).toList();
  }

  @override
  Future<TransactionEntity?> getTransactionById(String id) async {
    final transaction = await _database.select(_database.transactions)
        .where((t) => t.id.equals(id))
        .getSingleOrNull();
    
    if (transaction == null) return null;
    return _mapToEntity(transaction);
  }

  @override
  Future<String> addTransaction(TransactionEntity transaction) async {
    final companion = _mapToCompanion(transaction);
    await _database.transactionDao.insertTransaction(companion);
    return transaction.id;
  }

  @override
  Future<void> updateTransaction(TransactionEntity transaction) async {
    final companion = _mapToCompanion(transaction.copyWith(updatedAt: DateTime.now()));
    await _database.transactionDao.updateTransaction(transaction.id, companion);
  }

  @override
  Future<void> deleteTransaction(String id) async {
    await _database.transactionDao.deleteTransaction(id);
  }

  @override
  Future<void> permanentlyDeleteTransaction(String id) async {
    await _database.transactionDao.permanentlyDeleteTransaction(id);
  }

  @override
  Future<List<TransactionEntity>> searchTransactionsByNote(String query) async {
    final transactions = await _database.transactionDao.searchTransactionsByNote(query);
    return transactions.map(_mapToEntity).toList();
  }

  @override
  Future<List<TransactionEntity>> getTransactionsForRecurringMaterialization(
    DateTime date,
  ) async {
    final recurringTransactions = await getRecurringTransactions();
    final result = <TransactionEntity>[];

    for (final transaction in recurringTransactions) {
      if (transaction.recurrence == RecurrenceType.none) continue;

      final nextOccurrence = AppDateUtils.getNextOccurrence(
        transaction.date,
        transaction.recurrence.name,
      );

      if (AppDateUtils.isDateInRange(date, nextOccurrence, nextOccurrence)) {
        result.add(transaction);
      }
    }

    return result;
  }

  @override
  Future<List<TransactionEntity>> materializeRecurringTransactions(DateTime date) async {
    final recurringTemplates = await getTransactionsForRecurringMaterialization(date);
    final materializedTransactions = <TransactionEntity>[];

    for (final template in recurringTemplates) {
      // Check if this recurring transaction already exists for this date
      final existingTransaction = await getTransactionById(
        '${template.id}_${date.millisecondsSinceEpoch}',
      );

      if (existingTransaction == null) {
        final newTransaction = TransactionEntity.recurring(
          originId: template.id,
          amountCents: template.amountCents,
          type: template.type,
          categoryId: template.categoryId,
          subcategoryId: template.subcategoryId,
          account: template.account,
          date: date,
          note: template.note,
          attachmentPath: template.attachmentPath,
          recurrence: template.recurrence,
          reminderAt: template.reminderAt,
        );

        await addTransaction(newTransaction);
        materializedTransactions.add(newTransaction);
      }
    }

    return materializedTransactions;
  }

  TransactionEntity _mapToEntity(Transaction transaction) {
    return TransactionEntity(
      id: transaction.id,
      amountCents: transaction.amountCents,
      type: TransactionType.values.firstWhere((e) => e.name == transaction.type),
      categoryId: transaction.categoryId,
      subcategoryId: transaction.subcategoryId,
      account: AccountType.values.firstWhere((e) => e.name == transaction.account),
      date: transaction.date,
      note: transaction.note,
      attachmentPath: transaction.attachmentPath,
      recurrence: RecurrenceType.values.firstWhere((e) => e.name == transaction.recurrence),
      reminderAt: transaction.reminderAt,
      createdAt: transaction.createdAt,
      updatedAt: transaction.updatedAt,
      isDeleted: transaction.isDeleted,
    );
  }

  TransactionsCompanion _mapToCompanion(TransactionEntity entity) {
    return TransactionsCompanion.insert(
      id: entity.id,
      amountCents: entity.amountCents,
      type: entity.type.name,
      categoryId: entity.categoryId,
      subcategoryId: Value(entity.subcategoryId),
      account: entity.account.name,
      date: entity.date,
      note: Value(entity.note),
      attachmentPath: Value(entity.attachmentPath),
      recurrence: entity.recurrence.name,
      reminderAt: Value(entity.reminderAt),
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      isDeleted: entity.isDeleted,
    );
  }
}
