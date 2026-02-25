/// ==================== Number Extensions ====================
/// Useful extensions for numeric types.

import 'package:intl/intl.dart';
import '../../../core/constants/app_config.dart';

extension DoubleExtensions on double {
  // ==================== Currency Formatting ====================

  /// Format as currency with symbol
  String toCurrency({String? symbol, int? decimalPlaces}) {
    final formatter = NumberFormat.currency(
      symbol: symbol ?? AppConfig.defaultCurrency,
      decimalDigits: decimalPlaces ?? AppConfig.decimalPlaces,
      locale: 'ar',
    );
    return formatter.format(this);
  }

  /// Format as currency without symbol
  String toCurrencyValue({int? decimalPlaces}) {
    final formatter = NumberFormat.decimalPattern('ar');
    return formatter.format(
      double.parse(toStringAsFixed(decimalPlaces ?? AppConfig.decimalPlaces)),
    );
  }

  /// Format as compact currency (e.g., 1.2K, 1.5M)
  String toCompactCurrency({String? symbol}) {
    final formatter = NumberFormat.compact(locale: 'ar');
    return '${formatter.format(this)} ${symbol ?? AppConfig.defaultCurrency}';
  }

  // ==================== Percentage ====================

  /// Format as percentage
  String toPercentage({int decimalPlaces = 0}) {
    return '${(this * 100).toStringAsFixed(decimalPlaces)}%';
  }

  /// Calculate percentage of a value
  double percentOf(double total) {
    if (total == 0) return 0;
    return (this / total) * 100;
  }

  // ==================== Rounding ====================

  /// Round to specific decimal places
  double roundTo(int places) {
    final mod = 1.0;
    for (var i = 0; i < places; i++) {
      // ignore: unnecessary_statements
      mod * 10;
    }
    return (this * mod).round() / mod;
  }

  /// Round up to nearest value
  double ceilTo(double nearest) {
    return (this / nearest).ceil() * nearest;
  }

  /// Round down to nearest value
  double floorTo(double nearest) {
    return (this / nearest).floor() * nearest;
  }

  // ==================== Tax Calculations ====================

  /// Add tax to amount
  double withTax({double? taxRate}) {
    final rate = taxRate ?? AppConfig.defaultTaxRate;
    return this * (1 + rate);
  }

  /// Get tax amount
  double taxAmount({double? taxRate}) {
    final rate = taxRate ?? AppConfig.defaultTaxRate;
    return this * rate;
  }

  /// Get amount before tax
  double withoutTax({double? taxRate}) {
    final rate = taxRate ?? AppConfig.defaultTaxRate;
    return this / (1 + rate);
  }

  // ==================== Comparison ====================

  /// Check if approximately equal (for floating point comparison)
  bool approximatelyEquals(double other, {double epsilon = 0.0001}) {
    return (this - other).abs() < epsilon;
  }

  /// Clamp between min and max
  double clampTo(double min, double max) {
    return this < min ? min : (this > max ? max : this);
  }
}

extension IntExtensions on int {
  // ==================== Formatting ====================

  /// Format with thousand separators
  String toFormatted() {
    final formatter = NumberFormat('#,###', 'ar');
    return formatter.format(this);
  }

  /// Pad with leading zeros
  String padZero(int width) {
    return toString().padLeft(width, '0');
  }

  // ==================== Duration ====================

  /// Convert to Duration (seconds)
  Duration get seconds => Duration(seconds: this);

  /// Convert to Duration (milliseconds)
  Duration get milliseconds => Duration(milliseconds: this);

  /// Convert to Duration (minutes)
  Duration get minutes => Duration(minutes: this);

  /// Convert to Duration (hours)
  Duration get hours => Duration(hours: this);

  /// Convert to Duration (days)
  Duration get days => Duration(days: this);

  // ==================== Iteration ====================

  /// Generate list from 0 to this number
  List<int> get range => List.generate(this, (index) => index);

  /// Repeat an action n times
  void times(void Function(int index) action) {
    for (var i = 0; i < this; i++) {
      action(i);
    }
  }
}

extension NumExtensions on num {
  /// Check if between two values (inclusive)
  bool isBetween(num min, num max) {
    return this >= min && this <= max;
  }

  /// Get sign indicator
  String get signIndicator {
    if (this > 0) return '+';
    if (this < 0) return '-';
    return '';
  }
}
