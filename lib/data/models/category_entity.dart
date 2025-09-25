import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'category_entity.freezed.dart';
part 'category_entity.g.dart';

@freezed
class CategoryEntity with _$CategoryEntity {
  const factory CategoryEntity({
    required String id,
    required String name,
    required CategoryType type,
    required String icon,
    required int color,
    @Default(false) bool isDefault,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default(false) bool isDeleted,
  }) = _CategoryEntity;

  factory CategoryEntity.fromJson(Map<String, dynamic> json) =>
      _$CategoryEntityFromJson(json);

  factory CategoryEntity.create({
    required String name,
    required CategoryType type,
    required String icon,
    required int color,
    bool isDefault = false,
  }) {
    final now = DateTime.now();
    return CategoryEntity(
      id: const Uuid().v4(),
      name: name,
      type: type,
      icon: icon,
      color: color,
      isDefault: isDefault,
      createdAt: now,
      updatedAt: now,
      isDeleted: false,
    );
  }

  factory CategoryEntity.defaultExpense({
    required String name,
    required String icon,
    required int color,
  }) {
    return CategoryEntity.create(
      name: name,
      type: CategoryType.expense,
      icon: icon,
      color: color,
      isDefault: true,
    );
  }

  factory CategoryEntity.defaultIncome({
    required String name,
    required String icon,
    required int color,
  }) {
    return CategoryEntity.create(
      name: name,
      type: CategoryType.income,
      icon: icon,
      color: color,
      isDefault: true,
    );
  }

  factory CategoryEntity.custom({
    required String name,
    required CategoryType type,
    required String icon,
    required int color,
  }) {
    return CategoryEntity.create(
      name: name,
      type: type,
      icon: icon,
      color: color,
      isDefault: false,
    );
  }
}

@JsonEnum()
enum CategoryType {
  @JsonValue('expense')
  expense,
  @JsonValue('income')
  income,
}

extension CategoryTypeExtension on CategoryType {
  String get displayName {
    switch (this) {
      case CategoryType.expense:
        return 'Expense';
      case CategoryType.income:
        return 'Income';
    }
  }

  bool get isExpense => this == CategoryType.expense;
  bool get isIncome => this == CategoryType.income;
}

extension CategoryEntityExtension on CategoryEntity {
  /// Get the color as a Flutter Color object
  Color get flutterColor => Color(color);

  /// Check if this category can be deleted (only custom categories)
  bool get canDelete => !isDefault;

  /// Check if this category can be edited (name, icon, color)
  bool get canEdit => true;

  /// Get display name with type indicator for custom categories
  String get displayName {
    if (isDefault) {
      return name;
    }
    return '$name (${type.displayName})';
  }

  /// Create a copy with updated name
  CategoryEntity updateName(String newName) {
    return copyWith(
      name: newName,
      updatedAt: DateTime.now(),
    );
  }

  /// Create a copy with updated icon
  CategoryEntity updateIcon(String newIcon) {
    return copyWith(
      icon: newIcon,
      updatedAt: DateTime.now(),
    );
  }

  /// Create a copy with updated color
  CategoryEntity updateColor(int newColor) {
    return copyWith(
      color: newColor,
      updatedAt: DateTime.now(),
    );
  }

  /// Create a soft delete copy
  CategoryEntity markAsDeleted() {
    return copyWith(
      isDeleted: true,
      updatedAt: DateTime.now(),
    );
  }
}
