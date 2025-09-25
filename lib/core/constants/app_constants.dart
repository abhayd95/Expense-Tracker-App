class AppConstants {
  static const String appName = 'Expense Tracker';
  static const String appVersion = '1.0.0';
  
  // Database
  static const String databaseName = 'expense_tracker.db';
  static const int databaseVersion = 1;
  
  // Hive boxes
  static const String settingsBox = 'settings';
  static const String categoriesBox = 'categories';
  
  // Default currency
  static const String defaultCurrency = 'INR';
  
  // Notification IDs
  static const int reminderNotificationId = 1000;
  static const int budgetAlertNotificationId = 2000;
  
  // Budget thresholds
  static const double budgetWarningThreshold = 0.8; // 80%
  static const double budgetDangerThreshold = 0.9; // 90%
  
  // Recurrence types
  static const List<String> recurrenceTypes = [
    'none',
    'daily',
    'weekly',
    'monthly',
  ];
  
  // Account types
  static const List<String> accountTypes = [
    'cash',
    'upi',
    'card',
    'bank',
    'wallet',
  ];
  
  // Transaction types
  static const List<String> transactionTypes = [
    'expense',
    'income',
  ];
  
  // Default categories
  static const Map<String, List<Map<String, dynamic>>> defaultCategories = {
    'expense': [
      {'name': 'Food', 'icon': 'restaurant', 'color': 0xFFFF5722},
      {'name': 'Transport', 'icon': 'directions_car', 'color': 0xFF2196F3},
      {'name': 'Shopping', 'icon': 'shopping_bag', 'color': 0xFFE91E63},
      {'name': 'Bills', 'icon': 'receipt', 'color': 0xFF9C27B0},
      {'name': 'Entertainment', 'icon': 'movie', 'color': 0xFF673AB7},
      {'name': 'Health', 'icon': 'local_hospital', 'color': 0xFF4CAF50},
      {'name': 'Education', 'icon': 'school', 'color': 0xFF3F51B5},
      {'name': 'Travel', 'icon': 'flight', 'color': 0xFF00BCD4},
      {'name': 'Other', 'icon': 'more_horiz', 'color': 0xFF607D8B},
    ],
    'income': [
      {'name': 'Salary', 'icon': 'work', 'color': 0xFF4CAF50},
      {'name': 'Business', 'icon': 'business', 'color': 0xFF2196F3},
      {'name': 'Gifts', 'icon': 'card_giftcard', 'color': 0xFFE91E63},
      {'name': 'Interest', 'icon': 'trending_up', 'color': 0xFF9C27B0},
      {'name': 'Other', 'icon': 'more_horiz', 'color': 0xFF607D8B},
    ],
  };
}
