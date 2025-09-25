import '../../data/models/budget_entity.dart';

abstract class BudgetRepository {
  /// Get all budgets
  Future<List<BudgetEntity>> getAllBudgets();

  /// Get budget by ID
  Future<BudgetEntity?> getBudgetById(String id);

  /// Get budget by category and month
  Future<BudgetEntity?> getBudgetByCategoryAndMonth(String categoryId, String month);

  /// Get budgets for current month
  Future<List<BudgetEntity>> getBudgetsForCurrentMonth();

  /// Get budgets for a specific month
  Future<List<BudgetEntity>> getBudgetsForMonth(String month);

  /// Get budgets by category
  Future<List<BudgetEntity>> getBudgetsByCategory(String categoryId);

  /// Get budgets with spent amounts for a month
  Future<List<BudgetWithSpent>> getBudgetsWithSpentForMonth(String month);

  /// Add a new budget
  Future<String> addBudget(BudgetEntity budget);

  /// Update an existing budget
  Future<void> updateBudget(BudgetEntity budget);

  /// Delete a budget
  Future<void> deleteBudget(String id);

  /// Permanently delete a budget
  Future<void> permanentlyDeleteBudget(String id);

  /// Get budget progress for a category in a month
  Future<BudgetProgress> getBudgetProgress(String categoryId, String month);

  /// Get budgets that are in warning zone (80-90%)
  Future<List<BudgetWithSpent>> getBudgetsInWarningZone(String month);

  /// Get budgets that are in danger zone (90%+)
  Future<List<BudgetWithSpent>> getBudgetsInDangerZone(String month);

  /// Get budgets that are exceeded
  Future<List<BudgetWithSpent>> getExceededBudgets(String month);
}

class BudgetProgress {
  final String categoryId;
  final String month;
  final double spentAmount;
  final double limitAmount;
  final bool hasBudget;
  final double spentPercentage;
  final double remainingAmount;
  final double remainingPercentage;
  final bool isExceeded;
  final bool isInWarningZone;
  final bool isInDangerZone;
  final bool isOnTrack;

  BudgetProgress({
    required this.categoryId,
    required this.month,
    required this.spentAmount,
    required this.limitAmount,
    required this.hasBudget,
    required this.spentPercentage,
    required this.remainingAmount,
    required this.remainingPercentage,
    required this.isExceeded,
    required this.isInWarningZone,
    required this.isInDangerZone,
    required this.isOnTrack,
  });
}
