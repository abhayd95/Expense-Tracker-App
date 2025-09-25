import 'package:drift/drift.dart';

// Transactions table
class Transactions extends Table {
  TextColumn get id => text()();
  IntColumn get amountCents => integer()();
  TextColumn get type => text().withLength(min: 1, max: 10)(); // 'expense' or 'income'
  TextColumn get categoryId => text()();
  TextColumn get subcategoryId => text().nullable()();
  TextColumn get account => text().withLength(min: 1, max: 20)(); // 'cash', 'upi', 'card', 'bank', 'wallet'
  DateTimeColumn get date => dateTime()();
  TextColumn get note => text().nullable()();
  TextColumn get attachmentPath => text().nullable()();
  TextColumn get recurrence => text().withLength(min: 1, max: 20)(); // 'none', 'daily', 'weekly', 'monthly'
  DateTimeColumn get reminderAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {id},
  ];
}

// Categories table
class Categories extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  TextColumn get type => text().withLength(min: 1, max: 10)(); // 'expense' or 'income'
  TextColumn get icon => text().withLength(min: 1, max: 50)();
  IntColumn get color => integer()();
  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {id},
  ];
}

// Budgets table
class Budgets extends Table {
  TextColumn get id => text()();
  TextColumn get categoryId => text()();
  TextColumn get month => text().withLength(min: 7, max: 7)(); // Format: 'yyyy-MM'
  IntColumn get limitCents => integer()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {id},
    {categoryId, month}, // Unique constraint: one budget per category per month
  ];
}