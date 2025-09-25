import 'package:flutter_test/flutter_test.dart';
import 'package:expense_tracker/core/utils/validation_utils.dart';

void main() {
  group('ValidationUtils', () {
    test('should validate amount correctly', () {
      expect(ValidationUtils.validateAmount('100.50'), isNull);
      expect(ValidationUtils.validateAmount('0.01'), isNull);
      expect(ValidationUtils.validateAmount('999999999'), isNull);
      
      expect(ValidationUtils.validateAmount(''), equals('Amount is required'));
      expect(ValidationUtils.validateAmount('0'), equals('Amount must be greater than 0'));
      expect(ValidationUtils.validateAmount('-10'), equals('Amount must be greater than 0'));
      expect(ValidationUtils.validateAmount('invalid'), equals('Please enter a valid amount'));
      expect(ValidationUtils.validateAmount('9999999999'), equals('Amount is too large'));
    });

    test('should validate category name correctly', () {
      expect(ValidationUtils.validateCategoryName('Food'), isNull);
      expect(ValidationUtils.validateCategoryName('Transport & Travel'), isNull);
      
      expect(ValidationUtils.validateCategoryName(''), equals('Category name is required'));
      expect(ValidationUtils.validateCategoryName('F'), equals('Category name must be at least 2 characters'));
      expect(ValidationUtils.validateCategoryName('A' * 51), equals('Category name must be less than 50 characters'));
      expect(ValidationUtils.validateCategoryName('Food<'), equals('Category name contains invalid characters'));
    });

    test('should validate budget limit correctly', () {
      expect(ValidationUtils.validateBudgetLimit('1000.50'), isNull);
      expect(ValidationUtils.validateBudgetLimit('1'), isNull);
      
      expect(ValidationUtils.validateBudgetLimit(''), equals('Budget limit is required'));
      expect(ValidationUtils.validateBudgetLimit('0'), equals('Limit must be greater than 0'));
      expect(ValidationUtils.validateBudgetLimit('invalid'), equals('Please enter a valid limit'));
    });

    test('should validate notes correctly', () {
      expect(ValidationUtils.validateNotes('Short note'), isNull);
      expect(ValidationUtils.validateNotes(null), isNull);
      expect(ValidationUtils.validateNotes('A' * 500), isNull);
      
      expect(ValidationUtils.validateNotes('A' * 501), equals('Notes must be less than 500 characters'));
    });

    test('should validate passcode correctly', () {
      expect(ValidationUtils.validatePasscode('1234'), isNull);
      
      expect(ValidationUtils.validatePasscode(''), equals('Passcode is required'));
      expect(ValidationUtils.validatePasscode('123'), equals('Passcode must be 4 digits'));
      expect(ValidationUtils.validatePasscode('12345'), equals('Passcode must be 4 digits'));
      expect(ValidationUtils.validatePasscode('abcd'), equals('Passcode must be 4 digits'));
    });

    test('should validate passcode confirmation correctly', () {
      expect(ValidationUtils.validatePasscodeConfirmation('1234', '1234'), isNull);
      
      expect(ValidationUtils.validatePasscodeConfirmation('', '1234'), equals('Please confirm your passcode'));
      expect(ValidationUtils.validatePasscodeConfirmation('1234', '5678'), equals('Passcodes do not match'));
    });

    test('should validate email correctly', () {
      expect(ValidationUtils.validateEmail('test@example.com'), isNull);
      expect(ValidationUtils.validateEmail(null), isNull);
      expect(ValidationUtils.validateEmail(''), isNull);
      
      expect(ValidationUtils.validateEmail('invalid-email'), equals('Please enter a valid email address'));
      expect(ValidationUtils.validateEmail('test@'), equals('Please enter a valid email address'));
    });

    test('should validate phone number correctly', () {
      expect(ValidationUtils.validatePhoneNumber('+1234567890'), isNull);
      expect(ValidationUtils.validatePhoneNumber('123-456-7890'), isNull);
      expect(ValidationUtils.validatePhoneNumber(null), isNull);
      
      expect(ValidationUtils.validatePhoneNumber('123'), equals('Please enter a valid phone number'));
    });

    test('should validate required field correctly', () {
      expect(ValidationUtils.validateRequired('value', 'Field'), isNull);
      
      expect(ValidationUtils.validateRequired('', 'Field'), equals('Field is required'));
      expect(ValidationUtils.validateRequired(null, 'Field'), equals('Field is required'));
    });

    test('should validate date range correctly', () {
      final startDate = DateTime(2024, 1, 1);
      final endDate = DateTime(2024, 1, 31);
      
      expect(ValidationUtils.validateDateRange(startDate, endDate), isNull);
      
      expect(ValidationUtils.validateDateRange(null, endDate), equals('Both start and end dates are required'));
      expect(ValidationUtils.validateDateRange(startDate, null), equals('Both start and end dates are required'));
      expect(ValidationUtils.validateDateRange(endDate, startDate), equals('Start date must be before end date'));
      
      final longEndDate = DateTime(2025, 1, 1);
      expect(ValidationUtils.validateDateRange(startDate, longEndDate), equals('Date range cannot exceed 1 year'));
    });

    test('should validate file size correctly', () {
      expect(ValidationUtils.validateFileSize(1024 * 1024, 2), isNull); // 1MB file, 2MB limit
      
      expect(ValidationUtils.validateFileSize(3 * 1024 * 1024, 2), equals('File size must be less than 2MB'));
    });

    test('should validate file type correctly', () {
      expect(ValidationUtils.validateFileType('image.jpg', ['jpg', 'png']), isNull);
      
      expect(ValidationUtils.validateFileType('document.pdf', ['jpg', 'png']), 
             equals('File type not supported. Allowed types: jpg, png'));
    });

    test('should sanitize input correctly', () {
      expect(ValidationUtils.sanitizeInput('  hello world  '), equals('hello world'));
      expect(ValidationUtils.sanitizeInput('hello    world'), equals('hello world'));
      expect(ValidationUtils.sanitizeInput('hello\n\nworld'), equals('hello world'));
    });

    test('should check if string is numeric', () {
      expect(ValidationUtils.isNumeric('123'), isTrue);
      expect(ValidationUtils.isNumeric('0'), isTrue);
      
      expect(ValidationUtils.isNumeric(''), isFalse);
      expect(ValidationUtils.isNumeric(null), isFalse);
      expect(ValidationUtils.isNumeric('123a'), isFalse);
      expect(ValidationUtils.isNumeric('12.34'), isFalse);
    });

    test('should check if string is alphanumeric', () {
      expect(ValidationUtils.isAlphanumeric('abc123'), isTrue);
      expect(ValidationUtils.isAlphanumeric('ABC123'), isTrue);
      
      expect(ValidationUtils.isAlphanumeric(''), isFalse);
      expect(ValidationUtils.isAlphanumeric(null), isFalse);
      expect(ValidationUtils.isAlphanumeric('abc-123'), isFalse);
      expect(ValidationUtils.isAlphanumeric('abc 123'), isFalse);
    });

    test('should check if string is valid URL', () {
      expect(ValidationUtils.isValidUrl('https://example.com'), isTrue);
      expect(ValidationUtils.isValidUrl('http://example.com'), isTrue);
      
      expect(ValidationUtils.isValidUrl(''), isFalse);
      expect(ValidationUtils.isValidUrl(null), isFalse);
      expect(ValidationUtils.isValidUrl('invalid-url'), isFalse);
      expect(ValidationUtils.isValidUrl('ftp://example.com'), isFalse);
    });

    test('should check if string is valid UUID', () {
      expect(ValidationUtils.isValidUuid('550e8400-e29b-41d4-a716-446655440000'), isTrue);
      expect(ValidationUtils.isValidUuid('550E8400-E29B-41D4-A716-446655440000'), isTrue);
      
      expect(ValidationUtils.isValidUuid(''), isFalse);
      expect(ValidationUtils.isValidUuid(null), isFalse);
      expect(ValidationUtils.isValidUuid('invalid-uuid'), isFalse);
      expect(ValidationUtils.isValidUuid('550e8400-e29b-41d4-a716'), isFalse);
    });
  });
}
