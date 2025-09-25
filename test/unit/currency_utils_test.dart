import 'package:flutter_test/flutter_test.dart';
import 'package:expense_tracker/core/utils/currency_utils.dart';

void main() {
  group('CurrencyUtils', () {
    test('should format amount with currency symbol', () {
      expect(CurrencyUtils.formatAmount(100.50, currencyCode: 'USD'), equals('\$100.50'));
      expect(CurrencyUtils.formatAmount(100.50, currencyCode: 'INR'), equals('₹100.50'));
      expect(CurrencyUtils.formatAmount(100.50, currencyCode: 'EUR'), equals('€100.50'));
    });

    test('should get currency symbol', () {
      expect(CurrencyUtils.getCurrencySymbol('USD'), equals('\$'));
      expect(CurrencyUtils.getCurrencySymbol('INR'), equals('₹'));
      expect(CurrencyUtils.getCurrencySymbol('EUR'), equals('€'));
    });

    test('should convert cents to amount', () {
      expect(CurrencyUtils.centsToAmount(10050), equals(100.50));
      expect(CurrencyUtils.centsToAmount(1000), equals(10.0));
      expect(CurrencyUtils.centsToAmount(1), equals(0.01));
    });

    test('should convert amount to cents', () {
      expect(CurrencyUtils.amountToCents(100.50), equals(10050));
      expect(CurrencyUtils.amountToCents(10.0), equals(1000));
      expect(CurrencyUtils.amountToCents(0.01), equals(1));
    });

    test('should parse amount from string', () {
      expect(CurrencyUtils.parseAmount('\$100.50'), equals(100.50));
      expect(CurrencyUtils.parseAmount('₹100.50'), equals(100.50));
      expect(CurrencyUtils.parseAmount('100.50'), equals(100.50));
      expect(CurrencyUtils.parseAmount('1,000.50'), equals(1000.50));
    });

    test('should return null for invalid amount string', () {
      expect(CurrencyUtils.parseAmount('invalid'), isNull);
      expect(CurrencyUtils.parseAmount(''), isNull);
    });

    test('should format percentage', () {
      expect(CurrencyUtils.formatPercentage(85.5), equals('85.5%'));
      expect(CurrencyUtils.formatPercentage(100.0), equals('100.0%'));
    });

    test('should format large numbers with suffixes', () {
      expect(CurrencyUtils.formatLargeNumber(1500), equals('1.5K'));
      expect(CurrencyUtils.formatLargeNumber(1500000), equals('1.5M'));
      expect(CurrencyUtils.formatLargeNumber(1500000000), equals('1.5B'));
    });

    test('should get supported currencies', () {
      final currencies = CurrencyUtils.getSupportedCurrencies();
      expect(currencies, isNotEmpty);
      expect(currencies, contains('USD'));
      expect(currencies, contains('INR'));
      expect(currencies, contains('EUR'));
    });
  });
}
