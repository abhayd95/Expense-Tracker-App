import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'transaction_entity.freezed.dart';
part 'transaction_entity.g.dart';

@freezed
class TransactionEntity with _$TransactionEntity {
  const factory TransactionEntity({
    required String id,
    required int amountCents,
    required TransactionType type,
    required String categoryId,
    String? subcategoryId,
    required AccountType account,
    required DateTime date,
    String? note,
    String? attachmentPath,
    @Default(RecurrenceType.none) RecurrenceType recurrence,
    DateTime? reminderAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default(false) bool isDeleted,
  }) = _TransactionEntity;

  factory TransactionEntity.fromJson(Map<String, dynamic> json) =>
      _$TransactionEntityFromJson(json);

  factory TransactionEntity.create({
    required int amountCents,
    required TransactionType type,
    required String categoryId,
    String? subcategoryId,
    required AccountType account,
    required DateTime date,
    String? note,
    String? attachmentPath,
    RecurrenceType recurrence = RecurrenceType.none,
    DateTime? reminderAt,
  }) {
    final now = DateTime.now();
    return TransactionEntity(
      id: const Uuid().v4(),
      amountCents: amountCents,
      type: type,
      categoryId: categoryId,
      subcategoryId: subcategoryId,
      account: account,
      date: date,
      note: note,
      attachmentPath: attachmentPath,
      recurrence: recurrence,
      reminderAt: reminderAt,
      createdAt: now,
      updatedAt: now,
      isDeleted: false,
    );
  }

  factory TransactionEntity.recurring({
    required String originId,
    required int amountCents,
    required TransactionType type,
    required String categoryId,
    String? subcategoryId,
    required AccountType account,
    required DateTime date,
    String? note,
    String? attachmentPath,
    RecurrenceType recurrence = RecurrenceType.none,
    DateTime? reminderAt,
  }) {
    final now = DateTime.now();
    return TransactionEntity(
      id: '${originId}_${date.millisecondsSinceEpoch}',
      amountCents: amountCents,
      type: type,
      categoryId: categoryId,
      subcategoryId: subcategoryId,
      account: account,
      date: date,
      note: note,
      attachmentPath: attachmentPath,
      recurrence: recurrence,
      reminderAt: reminderAt,
      createdAt: now,
      updatedAt: now,
      isDeleted: false,
    );
  }
}

@JsonEnum()
enum TransactionType {
  @JsonValue('expense')
  expense,
  @JsonValue('income')
  income,
}

@JsonEnum()
enum AccountType {
  @JsonValue('cash')
  cash,
  @JsonValue('upi')
  upi,
  @JsonValue('card')
  card,
  @JsonValue('bank')
  bank,
  @JsonValue('wallet')
  wallet,
}

@JsonEnum()
enum RecurrenceType {
  @JsonValue('none')
  none,
  @JsonValue('daily')
  daily,
  @JsonValue('weekly')
  weekly,
  @JsonValue('monthly')
  monthly,
}

extension TransactionTypeExtension on TransactionType {
  String get displayName {
    switch (this) {
      case TransactionType.expense:
        return 'Expense';
      case TransactionType.income:
        return 'Income';
    }
  }

  bool get isExpense => this == TransactionType.expense;
  bool get isIncome => this == TransactionType.income;
}

extension AccountTypeExtension on AccountType {
  String get displayName {
    switch (this) {
      case AccountType.cash:
        return 'Cash';
      case AccountType.upi:
        return 'UPI';
      case AccountType.card:
        return 'Card';
      case AccountType.bank:
        return 'Bank';
      case AccountType.wallet:
        return 'Wallet';
    }
  }

  String get icon {
    switch (this) {
      case AccountType.cash:
        return 'money';
      case AccountType.upi:
        return 'account_balance_wallet';
      case AccountType.card:
        return 'credit_card';
      case AccountType.bank:
        return 'account_balance';
      case AccountType.wallet:
        return 'wallet';
    }
  }
}

extension RecurrenceTypeExtension on RecurrenceType {
  String get displayName {
    switch (this) {
      case RecurrenceType.none:
        return 'None';
      case RecurrenceType.daily:
        return 'Daily';
      case RecurrenceType.weekly:
        return 'Weekly';
      case RecurrenceType.monthly:
        return 'Monthly';
    }
  }
}
