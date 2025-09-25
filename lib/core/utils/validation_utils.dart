class ValidationUtils {
  /// Validate amount (must be positive)
  static String? validateAmount(String? value) {
    if (value == null || value.isEmpty) {
      return 'Amount is required';
    }

    final amount = double.tryParse(value);
    if (amount == null) {
      return 'Please enter a valid amount';
    }

    if (amount <= 0) {
      return 'Amount must be greater than 0';
    }

    if (amount > 999999999) {
      return 'Amount is too large';
    }

    return null;
  }

  /// Validate category name
  static String? validateCategoryName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Category name is required';
    }

    if (value.length < 2) {
      return 'Category name must be at least 2 characters';
    }

    if (value.length > 50) {
      return 'Category name must be less than 50 characters';
    }

    // Check for invalid characters
    if (RegExp(r'[<>:"/\\|?*]').hasMatch(value)) {
      return 'Category name contains invalid characters';
    }

    return null;
  }

  /// Validate budget limit
  static String? validateBudgetLimit(String? value) {
    if (value == null || value.isEmpty) {
      return 'Budget limit is required';
    }

    final limit = double.tryParse(value);
    if (limit == null) {
      return 'Please enter a valid limit';
    }

    if (limit <= 0) {
      return 'Limit must be greater than 0';
    }

    if (limit > 999999999) {
      return 'Limit is too large';
    }

    return null;
  }

  /// Validate notes
  static String? validateNotes(String? value) {
    if (value != null && value.length > 500) {
      return 'Notes must be less than 500 characters';
    }
    return null;
  }

  /// Validate passcode (4 digits)
  static String? validatePasscode(String? value) {
    if (value == null || value.isEmpty) {
      return 'Passcode is required';
    }

    if (!RegExp(r'^\d{4}$').hasMatch(value)) {
      return 'Passcode must be 4 digits';
    }

    return null;
  }

  /// Validate passcode confirmation
  static String? validatePasscodeConfirmation(String? value, String? originalPasscode) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your passcode';
    }

    if (value != originalPasscode) {
      return 'Passcodes do not match';
    }

    return null;
  }

  /// Validate email format
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Email is optional
    }

    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }

    return null;
  }

  /// Validate phone number
  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Phone number is optional
    }

    final phoneRegex = RegExp(r'^\+?[\d\s\-\(\)]{10,}$');
    if (!phoneRegex.hasMatch(value)) {
      return 'Please enter a valid phone number';
    }

    return null;
  }

  /// Validate required field
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  /// Validate minimum length
  static String? validateMinLength(String? value, int minLength, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }

    if (value.length < minLength) {
      return '$fieldName must be at least $minLength characters';
    }

    return null;
  }

  /// Validate maximum length
  static String? validateMaxLength(String? value, int maxLength, String fieldName) {
    if (value != null && value.length > maxLength) {
      return '$fieldName must be less than $maxLength characters';
    }
    return null;
  }

  /// Validate date range
  static String? validateDateRange(DateTime? startDate, DateTime? endDate) {
    if (startDate == null || endDate == null) {
      return 'Both start and end dates are required';
    }

    if (startDate.isAfter(endDate)) {
      return 'Start date must be before end date';
    }

    final difference = endDate.difference(startDate).inDays;
    if (difference > 365) {
      return 'Date range cannot exceed 1 year';
    }

    return null;
  }

  /// Validate file size (in bytes)
  static String? validateFileSize(int fileSizeInBytes, int maxSizeInMB) {
    final maxSizeInBytes = maxSizeInMB * 1024 * 1024;
    
    if (fileSizeInBytes > maxSizeInBytes) {
      return 'File size must be less than ${maxSizeInMB}MB';
    }

    return null;
  }

  /// Validate file type
  static String? validateFileType(String fileName, List<String> allowedExtensions) {
    final extension = fileName.toLowerCase().split('.').last;
    
    if (!allowedExtensions.contains(extension)) {
      return 'File type not supported. Allowed types: ${allowedExtensions.join(', ')}';
    }

    return null;
  }

  /// Sanitize input string
  static String sanitizeInput(String input) {
    return input.trim().replaceAll(RegExp(r'\s+'), ' ');
  }

  /// Check if string contains only digits
  static bool isNumeric(String? value) {
    if (value == null || value.isEmpty) return false;
    return RegExp(r'^\d+$').hasMatch(value);
  }

  /// Check if string contains only alphanumeric characters
  static bool isAlphanumeric(String? value) {
    if (value == null || value.isEmpty) return false;
    return RegExp(r'^[a-zA-Z0-9]+$').hasMatch(value);
  }

  /// Check if string is a valid URL
  static bool isValidUrl(String? value) {
    if (value == null || value.isEmpty) return false;
    try {
      final uri = Uri.parse(value);
      return uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https');
    } catch (e) {
      return false;
    }
  }

  /// Check if string is a valid UUID
  static bool isValidUuid(String? value) {
    if (value == null || value.isEmpty) return false;
    final uuidRegex = RegExp(
      r'^[0-9a-f]{8}-[0-9a-f]{4}-[1-5][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
      caseSensitive: false,
    );
    return uuidRegex.hasMatch(value);
  }
}
