import 'package:intl/intl.dart';

class CurrencyUtils {
  static const String defaultCurrency = 'INR';
  static const Map<String, String> currencySymbols = {
    'USD': '\$',
    'EUR': '€',
    'GBP': '£',
    'INR': '₹',
    'JPY': '¥',
    'CAD': 'C\$',
    'AUD': 'A\$',
    'CHF': 'CHF',
    'CNY': '¥',
    'SEK': 'kr',
    'NOK': 'kr',
    'DKK': 'kr',
    'PLN': 'zł',
    'CZK': 'Kč',
    'HUF': 'Ft',
    'RUB': '₽',
    'BRL': 'R\$',
    'MXN': '\$',
    'ZAR': 'R',
    'KRW': '₩',
    'SGD': 'S\$',
    'HKD': 'HK\$',
    'NZD': 'NZ\$',
    'TRY': '₺',
    'THB': '฿',
    'IDR': 'Rp',
    'MYR': 'RM',
    'PHP': '₱',
    'VND': '₫',
  };

  static final Map<String, NumberFormat> _formatters = {};

  /// Get currency symbol for currency code
  static String getCurrencySymbol(String currencyCode) {
    return currencySymbols[currencyCode] ?? currencyCode;
  }

  /// Format amount with currency
  static String formatAmount(double amount, {String? currencyCode}) {
    final currency = currencyCode ?? defaultCurrency;
    
    if (!_formatters.containsKey(currency)) {
      _formatters[currency] = NumberFormat.currency(
        locale: _getLocaleForCurrency(currency),
        symbol: getCurrencySymbol(currency),
        decimalDigits: 2,
      );
    }

    return _formatters[currency]!.format(amount);
  }

  /// Format amount without currency symbol
  static String formatAmountWithoutSymbol(double amount) {
    final formatter = NumberFormat('#,##0.00');
    return formatter.format(amount);
  }

  /// Parse amount from string
  static double? parseAmount(String amountString) {
    try {
      // Remove currency symbols and spaces
      final cleanString = amountString
          .replaceAll(RegExp(r'[^\d.,\-]'), '')
          .replaceAll(',', '');
      
      return double.parse(cleanString);
    } catch (e) {
      return null;
    }
  }

  /// Convert cents to amount (divide by 100)
  static double centsToAmount(int cents) {
    return cents / 100.0;
  }

  /// Convert amount to cents (multiply by 100)
  static int amountToCents(double amount) {
    return (amount * 100).round();
  }

  /// Get locale for currency
  static String _getLocaleForCurrency(String currency) {
    const currencyLocales = {
      'USD': 'en_US',
      'EUR': 'de_DE',
      'GBP': 'en_GB',
      'INR': 'en_IN',
      'JPY': 'ja_JP',
      'CAD': 'en_CA',
      'AUD': 'en_AU',
      'CHF': 'de_CH',
      'CNY': 'zh_CN',
      'SEK': 'sv_SE',
      'NOK': 'nb_NO',
      'DKK': 'da_DK',
      'PLN': 'pl_PL',
      'CZK': 'cs_CZ',
      'HUF': 'hu_HU',
      'RUB': 'ru_RU',
      'BRL': 'pt_BR',
      'MXN': 'es_MX',
      'ZAR': 'en_ZA',
      'KRW': 'ko_KR',
      'SGD': 'en_SG',
      'HKD': 'en_HK',
      'NZD': 'en_NZ',
      'TRY': 'tr_TR',
      'THB': 'th_TH',
      'IDR': 'id_ID',
      'MYR': 'ms_MY',
      'PHP': 'en_PH',
      'VND': 'vi_VN',
    };

    return currencyLocales[currency] ?? 'en_US';
  }

  /// Get list of supported currencies
  static List<String> getSupportedCurrencies() {
    return currencySymbols.keys.toList()..sort();
  }

  /// Format percentage
  static String formatPercentage(double percentage) {
    final formatter = NumberFormat('#,##0.0');
    return '${formatter.format(percentage)}%';
  }

  /// Format large numbers with K, M, B suffixes
  static String formatLargeNumber(double number) {
    if (number >= 1000000000) {
      return '${(number / 1000000000).toStringAsFixed(1)}B';
    } else if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    } else {
      return number.toStringAsFixed(0);
    }
  }

  /// Get compact amount format
  static String formatCompactAmount(double amount, {String? currencyCode}) {
    final currency = currencyCode ?? defaultCurrency;
    final symbol = getCurrencySymbol(currency);
    
    if (amount >= 1000000000) {
      return '$symbol${(amount / 1000000000).toStringAsFixed(1)}B';
    } else if (amount >= 1000000) {
      return '$symbol${(amount / 1000000).toStringAsFixed(1)}M';
    } else if (amount >= 1000) {
      return '$symbol${(amount / 1000).toStringAsFixed(1)}K';
    } else {
      return formatAmount(amount, currencyCode: currency);
    }
  }
}
