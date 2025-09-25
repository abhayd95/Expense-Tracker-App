class AppStrings {
  // General
  static const String appName = 'Expense Tracker';
  static const String loading = 'Loading...';
  static const String error = 'Error';
  static const String success = 'Success';
  static const String cancel = 'Cancel';
  static const String save = 'Save';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String add = 'Add';
  static const String confirm = 'Confirm';
  static const String yes = 'Yes';
  static const String no = 'No';
  static const String ok = 'OK';
  static const String retry = 'Retry';
  
  // Navigation
  static const String home = 'Home';
  static const String transactions = 'Transactions';
  static const String budgets = 'Budgets';
  static const String analytics = 'Analytics';
  static const String categories = 'Categories';
  static const String settings = 'Settings';
  
  // Onboarding
  static const String welcome = 'Welcome to Expense Tracker';
  static const String chooseCurrency = 'Choose your base currency';
  static const String chooseTheme = 'Choose your preferred theme';
  static const String getStarted = 'Get Started';
  
  // Dashboard
  static const String totalExpense = 'Total Expense';
  static const String totalIncome = 'Total Income';
  static const String netBalance = 'Net Balance';
  static const String thisMonth = 'This Month';
  static const String topCategories = 'Top Categories';
  static const String budgetOverview = 'Budget Overview';
  static const String addTransaction = 'Add Transaction';
  
  // Transactions
  static const String expense = 'Expense';
  static const String income = 'Income';
  static const String amount = 'Amount';
  static const String category = 'Category';
  static const String subcategory = 'Subcategory';
  static const String date = 'Date';
  static const String account = 'Account';
  static const String notes = 'Notes';
  static const String attachment = 'Attachment';
  static const String recurrence = 'Recurrence';
  static const String reminder = 'Reminder';
  static const String today = 'Today';
  static const String yesterday = 'Yesterday';
  static const String thisWeek = 'This Week';
  static const String thisMonthFilter = 'This Month';
  static const String lastMonth = 'Last Month';
  static const String customRange = 'Custom Range';
  
  // Budgets
  static const String setBudget = 'Set Budget';
  static const String budgetLimit = 'Budget Limit';
  static const String spent = 'Spent';
  static const String remaining = 'Remaining';
  static const String budgetWarning = 'Budget Warning';
  static const String budgetExceeded = 'Budget Exceeded';
  static const String budgetOnTrack = 'Budget On Track';
  
  // Categories
  static const String createCategory = 'Create Category';
  static const String editCategory = 'Edit Category';
  static const String categoryName = 'Category Name';
  static const String categoryIcon = 'Category Icon';
  static const String categoryColor = 'Category Color';
  static const String categoryType = 'Category Type';
  static const String defaultCategories = 'Default Categories';
  static const String customCategories = 'Custom Categories';
  
  // Settings
  static const String currency = 'Currency';
  static const String theme = 'Theme';
  static const String lightTheme = 'Light';
  static const String darkTheme = 'Dark';
  static const String systemTheme = 'System';
  static const String passcodeLock = 'Passcode Lock';
  static const String dataExport = 'Data Export';
  static const String dataImport = 'Data Import';
  static const String backup = 'Backup';
  static const String restore = 'Restore';
  static const String about = 'About';
  
  // Validation
  static const String amountRequired = 'Amount is required';
  static const String amountMustBePositive = 'Amount must be greater than 0';
  static const String categoryRequired = 'Category is required';
  static const String dateRequired = 'Date is required';
  static const String nameRequired = 'Name is required';
  static const String limitRequired = 'Limit is required';
  static const String limitMustBePositive = 'Limit must be greater than 0';
  
  // Notifications
  static const String reminderTitle = 'Transaction Reminder';
  static const String reminderBody = 'You have a transaction scheduled';
  static const String budgetAlertTitle = 'Budget Alert';
  static const String budgetAlertBody = 'You have reached 80% of your budget';
  static const String budgetExceededTitle = 'Budget Exceeded';
  static const String budgetExceededBody = 'You have exceeded your budget limit';
  
  // Analytics
  static const String expensesByCategory = 'Expenses by Category';
  static const String monthlyTrend = 'Monthly Trend';
  static const String dailyTrend = 'Daily Trend';
  static const String yearlyOverview = 'Yearly Overview';
  
  // Errors
  static const String networkError = 'Network error occurred';
  static const String databaseError = 'Database error occurred';
  static const String fileError = 'File error occurred';
  static const String permissionError = 'Permission denied';
  static const String unknownError = 'Unknown error occurred';
}
