import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'budget_entity.freezed.dart';
part 'budget_entity.g.dart';

@freezed
class BudgetEntity with _$BudgetEntity {
  const factory BudgetEntity({
    required String id,
    required String categoryId,
    required String month, // Format: yyyy-MM
    required int limitCents,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default(false) bool isDeleted,
  }) = _BudgetEntity;

  factory BudgetEntity.fromJson(Map<String, dynamic> json) =>
      _$BudgetEntityFromJson(json);

  factory BudgetEntity.create({
    required String categoryId,
    required String month,
    required int limitCents,
  }) {
    final now = DateTime.now();
    return BudgetEntity(
      id: const Uuid().v4(),
      categoryId: categoryId,
      month: month,
      limitCents: limitCents,
      createdAt: now,
      updatedAt: now,
      isDeleted: false,
    );
  }

  factory BudgetEntity.forCurrentMonth({
    required String categoryId,
    required int limitCents,
  }) {
    final now = DateTime.now();
    final month = '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}';
    return BudgetEntity.create(
      categoryId: categoryId,
      month: month,
      limitCents: limitCents,
    );
  }
}

@freezed
class BudgetWithSpent with _$BudgetWithSpent {
  const factory BudgetWithSpent({
    required BudgetEntity budget,
    required int spentCents,
  }) = _BudgetWithSpent;

  factory BudgetWithSpent.fromJson(Map<String, dynamic> json) =>
      _$BudgetWithSpentFromJson(json);
}

extension BudgetEntityExtension on BudgetEntity {
  /// Get the limit as a double amount
  double get limitAmount => limitCents / 100.0;

  /// Create a copy with updated limit
  BudgetEntity updateLimit(int newLimitCents) {
    return copyWith(
      limitCents: newLimitCents,
      updatedAt: DateTime.now(),
    );
  }

  /// Create a soft delete copy
  BudgetEntity markAsDeleted() {
    return copyWith(
      isDeleted: true,
      updatedAt: DateTime.now(),
    );
  }

  /// Get the month as a DateTime object
  DateTime get monthDateTime {
    final parts = month.split('-');
    return DateTime(int.parse(parts[0]), int.parse(parts[1]));
  }

  /// Check if this budget is for the current month
  bool get isCurrentMonth {
    final now = DateTime.now();
    final currentMonth = '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}';
    return month == currentMonth;
  }

  /// Check if this budget is for the given month
  bool isForMonth(DateTime date) {
    final monthString = '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}';
    return month == monthString;
  }
}

extension BudgetWithSpentExtension on BudgetWithSpent {
  /// Get the spent amount as a double
  double get spentAmount => spentCents / 100.0;

  /// Get the remaining amount in cents
  int get remainingCents => budget.limitCents - spentCents;

  /// Get the remaining amount as a double
  double get remainingAmount => remainingCents / 100.0;

  /// Get the spent percentage (0.0 to 1.0+)
  double get spentPercentage {
    if (budget.limitCents == 0) return 0.0;
    return spentCents / budget.limitCents;
  }

  /// Get the remaining percentage (0.0 to 1.0)
  double get remainingPercentage {
    return 1.0 - spentPercentage;
  }

  /// Check if budget is exceeded
  bool get isExceeded => spentCents > budget.limitCents;

  /// Check if budget is in warning zone (80-90%)
  bool get isInWarningZone {
    final percentage = spentPercentage;
    return percentage >= 0.8 && percentage < 0.9;
  }

  /// Check if budget is in danger zone (90%+)
  bool get isInDangerZone => spentPercentage >= 0.9;

  /// Check if budget is on track (< 80%)
  bool get isOnTrack => spentPercentage < 0.8;

  /// Get budget status
  BudgetStatus get status {
    if (isExceeded) return BudgetStatus.exceeded;
    if (isInDangerZone) return BudgetStatus.danger;
    if (isInWarningZone) return BudgetStatus.warning;
    return BudgetStatus.safe;
  }

  /// Get status color as integer
  int get statusColor {
    switch (status) {
      case BudgetStatus.safe:
        return 0xFF4CAF50; // Green
      case BudgetStatus.warning:
        return 0xFFFF9800; // Orange
      case BudgetStatus.danger:
        return 0xFFFF5722; // Red
      case BudgetStatus.exceeded:
        return 0xFFF44336; // Dark Red
    }
  }
}

enum BudgetStatus {
  safe,
  warning,
  danger,
  exceeded,
}
