import '../../data/models/category_entity.dart';

abstract class CategoryRepository {
  /// Get all categories
  Future<List<CategoryEntity>> getAllCategories();

  /// Get categories by type
  Future<List<CategoryEntity>> getCategoriesByType(CategoryType type);

  /// Get default categories
  Future<List<CategoryEntity>> getDefaultCategories();

  /// Get custom categories
  Future<List<CategoryEntity>> getCustomCategories();

  /// Get category by ID
  Future<CategoryEntity?> getCategoryById(String id);

  /// Add a new category
  Future<String> addCategory(CategoryEntity category);

  /// Update an existing category
  Future<void> updateCategory(CategoryEntity category);

  /// Delete a category
  Future<void> deleteCategory(String id);

  /// Permanently delete a category
  Future<void> permanentlyDeleteCategory(String id);

  /// Check if category name exists
  Future<bool> categoryNameExists(String name, {String? excludeId});

  /// Get category usage count
  Future<int> getCategoryUsageCount(String categoryId);

  /// Seed default categories
  Future<void> seedDefaultCategories();
}
