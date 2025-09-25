import '../../domain/repositories/category_repository.dart';
import '../models/category_entity.dart';
import '../db/database.dart';
import '../db/daos.dart';
import '../../core/constants/app_constants.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final AppDatabase _database;

  CategoryRepositoryImpl(this._database);

  @override
  Future<List<CategoryEntity>> getAllCategories() async {
    final categories = await _database.categoryDao.getAllCategories();
    return categories.map(_mapToEntity).toList();
  }

  @override
  Future<List<CategoryEntity>> getCategoriesByType(CategoryType type) async {
    final categories = await _database.categoryDao.getCategoriesByType(type.name);
    return categories.map(_mapToEntity).toList();
  }

  @override
  Future<List<CategoryEntity>> getDefaultCategories() async {
    final categories = await _database.categoryDao.getDefaultCategories();
    return categories.map(_mapToEntity).toList();
  }

  @override
  Future<List<CategoryEntity>> getCustomCategories() async {
    final categories = await _database.categoryDao.getCustomCategories();
    return categories.map(_mapToEntity).toList();
  }

  @override
  Future<CategoryEntity?> getCategoryById(String id) async {
    final category = await _database.categoryDao.getCategoryById(id);
    if (category == null) return null;
    return _mapToEntity(category);
  }

  @override
  Future<String> addCategory(CategoryEntity category) async {
    final companion = _mapToCompanion(category);
    await _database.categoryDao.insertCategory(companion);
    return category.id;
  }

  @override
  Future<void> updateCategory(CategoryEntity category) async {
    final companion = _mapToCompanion(category.copyWith(updatedAt: DateTime.now()));
    await _database.categoryDao.updateCategory(category.id, companion);
  }

  @override
  Future<void> deleteCategory(String id) async {
    await _database.categoryDao.deleteCategory(id);
  }

  @override
  Future<void> permanentlyDeleteCategory(String id) async {
    await _database.categoryDao.permanentlyDeleteCategory(id);
  }

  @override
  Future<bool> categoryNameExists(String name, {String? excludeId}) async {
    return await _database.categoryDao.categoryNameExists(name, excludeId: excludeId);
  }

  @override
  Future<int> getCategoryUsageCount(String categoryId) async {
    return await _database.categoryDao.getCategoryUsageCount(categoryId);
  }

  @override
  Future<void> seedDefaultCategories() async {
    // Check if default categories already exist
    final existingCategories = await getDefaultCategories();
    if (existingCategories.isNotEmpty) return;

    // Create expense categories
    for (final categoryData in AppConstants.defaultCategories['expense']!) {
      final category = CategoryEntity.defaultExpense(
        name: categoryData['name'],
        icon: categoryData['icon'],
        color: categoryData['color'],
      );
      await addCategory(category);
    }

    // Create income categories
    for (final categoryData in AppConstants.defaultCategories['income']!) {
      final category = CategoryEntity.defaultIncome(
        name: categoryData['name'],
        icon: categoryData['icon'],
        color: categoryData['color'],
      );
      await addCategory(category);
    }
  }

  CategoryEntity _mapToEntity(Category category) {
    return CategoryEntity(
      id: category.id,
      name: category.name,
      type: CategoryType.values.firstWhere((e) => e.name == category.type),
      icon: category.icon,
      color: category.color,
      isDefault: category.isDefault,
      createdAt: category.createdAt,
      updatedAt: category.updatedAt,
      isDeleted: category.isDeleted,
    );
  }

  CategoriesCompanion _mapToCompanion(CategoryEntity entity) {
    return CategoriesCompanion.insert(
      id: entity.id,
      name: entity.name,
      type: entity.type.name,
      icon: entity.icon,
      color: entity.color,
      isDefault: entity.isDefault,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      isDeleted: entity.isDeleted,
    );
  }
}
