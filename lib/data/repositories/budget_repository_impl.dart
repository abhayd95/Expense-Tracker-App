import '../../domain/repositories/budget_repository.dart';
import '../models/budget_entity.dart';
import '../db/database.dart';
import '../db/daos.dart';
import '../../core/constants/app_constants.dart';

class BudgetRepositoryImpl implements BudgetRepository {
  final AppDatabase _database;

  BudgetRepositoryImpl(this._database);

  @override
  Future<List<BudgetEntity>> getAllBudgets() async {
    final budgets = await _database.budgetDao.getAllBudgets();
    return budgets.map(_mapToEntity).toList();
  }

  @override
  Future<BudgetEntity?> getBudgetById(String id) async {
    final budget = await _database.budgetDao.getBudgetById(id);
    if (budget == null) return null;
    return _mapToEntity(budget);
  }

  @override
  Future<BudgetEntity?> getBudgetByCategoryAndMonth(String categoryId, String month) async {
    final budget = await _database.budgetDao.getBudgetByCategoryAndMonth(categoryId, month);
    if (budget == null) return null;
    return _mapToEntity(budget);
  }

  @override
  Future<List<BudgetEntity>> getBudgetsForCurrentMonth() async {
    final budgets = await _database.budgetDao.getBudgetsForCurrentMonth();
    return budgets.map(_mapToEntity).toList();
  }

  @override
  Future<List<BudgetEntity>> getBudgetsForMonth(String month) async {
    final budgets = await _database.budgetDao.getBudgetsForMonth(month);
    return budgets.map(_mapToEntity).toList();
  }

  @override
  Future<List<BudgetEntity>> getBudgetsByCategory(String categoryId) async {
    final budgets = await _database.budgetDao.getBudgetsByCategory(categoryId);
    return budgets.map(_mapToEntity).toList();
  }

  @override
  Future<List<BudgetWithSpent>> getBudgetsWithSpentForMonth(String month) async {
    final results = await _database.budgetDao.getBudgetsWithSpentForMonth(month);
    return results.map((result) => BudgetWithSpent(
      budget: _mapToEntity(result.budget),
      spentCents: result.spentCents,
    )).toList();
  }

  @override
  Future<String> addBudget(BudgetEntity budget) async {
    final companion = _mapToCompanion(budget);
    await _database.budgetDao.insertBudget(companion);
    return budget.id;
  }

  @override
  Future<void> updateBudget(BudgetEntity budget) async {
    final companion = _mapToCompanion(budget.copyWith(updatedAt: DateTime.now()));
    await _database.budgetDao.updateBudget(budget.id, companion);
  }

  @override
  Future<void> deleteBudget(String id) async {
    await _database.budgetDao.deleteBudget(id);
  }

  @override
  Future<void> permanentlyDeleteBudget(String id) async {
    await _database.budgetDao.permanentlyDeleteBudget(id);
  }

  @override
  Future<BudgetProgress> getBudgetProgress(String categoryId, String month) async {
    final progress = await _database.budgetDao.getBudgetProgress(categoryId, month);
    
    final spentAmount = progress.spentCents / 100.0;
    final limitAmount = progress.limitCents / 100.0;
    final spentPercentage = progress.limitCents > 0 ? spentAmount / limitAmount : 0.0;
    final remainingAmount = limitAmount - spentAmount;
    final remainingPercentage = 1.0 - spentPercentage;
    
    return BudgetProgress(
      categoryId: progress.categoryId,
      month: progress.month,
      spentAmount: spentAmount,
      limitAmount: limitAmount,
      hasBudget: progress.hasBudget,
      spentPercentage: spentPercentage,
      remainingAmount: remainingAmount,
      remainingPercentage: remainingPercentage,
      isExceeded: spentAmount > limitAmount,
      isInWarningZone: spentPercentage >= 0.8 && spentPercentage < 0.9,
      isInDangerZone: spentPercentage >= 0.9,
      isOnTrack: spentPercentage < 0.8,
    );
  }

  @override
  Future<List<BudgetWithSpent>> getBudgetsInWarningZone(String month) async {
    final budgets = await getBudgetsWithSpentForMonth(month);
    return budgets.where((budget) => budget.isInWarningZone).toList();
  }

  @override
  Future<List<BudgetWithSpent>> getBudgetsInDangerZone(String month) async {
    final budgets = await getBudgetsWithSpentForMonth(month);
    return budgets.where((budget) => budget.isInDangerZone).toList();
  }

  @override
  Future<List<BudgetWithSpent>> getExceededBudgets(String month) async {
    final budgets = await getBudgetsWithSpentForMonth(month);
    return budgets.where((budget) => budget.isExceeded).toList();
  }

  BudgetEntity _mapToEntity(Budget budget) {
    return BudgetEntity(
      id: budget.id,
      categoryId: budget.categoryId,
      month: budget.month,
      limitCents: budget.limitCents,
      createdAt: budget.createdAt,
      updatedAt: budget.updatedAt,
      isDeleted: budget.isDeleted,
    );
  }

  BudgetsCompanion _mapToCompanion(BudgetEntity entity) {
    return BudgetsCompanion.insert(
      id: entity.id,
      categoryId: entity.categoryId,
      month: entity.month,
      limitCents: entity.limitCents,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      isDeleted: entity.isDeleted,
    );
  }
}
