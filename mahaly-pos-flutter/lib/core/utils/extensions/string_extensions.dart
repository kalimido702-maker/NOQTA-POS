/// ==================== String Extensions ====================
/// Useful extensions for String type.

extension StringExtensions on String {
  // ==================== Validation ====================

  /// Check if string is a valid email
  bool get isValidEmail {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(this);
  }

  /// Check if string is a valid phone number
  bool get isValidPhone {
    final phoneRegex = RegExp(r'^[0-9]{10,15}$');
    return phoneRegex.hasMatch(replaceAll(RegExp(r'[\s\-\(\)]'), ''));
  }

  /// Check if string is a valid Saudi phone number
  bool get isValidSaudiPhone {
    final cleaned = replaceAll(RegExp(r'[\s\-\(\)]'), '');
    final saudiRegex = RegExp(r'^(05|5|\+9665|009665)[0-9]{8}$');
    return saudiRegex.hasMatch(cleaned);
  }

  /// Check if string is a valid barcode
  bool get isValidBarcode {
    final barcodeRegex = RegExp(r'^[0-9A-Za-z\-\.]+$');
    return length >= 4 && barcodeRegex.hasMatch(this);
  }

  // ==================== Transformation ====================

  /// Capitalize first letter
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Capitalize each word
  String get capitalizeWords {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalize).join(' ');
  }

  /// Remove extra whitespace
  String get trimAll {
    return replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  /// Convert to snake_case
  String get toSnakeCase {
    return replaceAllMapped(
      RegExp(r'[A-Z]'),
      (match) => '_${match.group(0)!.toLowerCase()}',
    ).replaceFirst(RegExp(r'^_'), '');
  }

  /// Convert to camelCase
  String get toCamelCase {
    final words = split(RegExp(r'[_\-\s]+'));
    if (words.isEmpty) return this;
    return words.first.toLowerCase() +
        words.skip(1).map((w) => w.capitalize).join();
  }

  // ==================== Parsing ====================

  /// Try parse to int
  int? toIntOrNull() => int.tryParse(this);

  /// Try parse to double
  double? toDoubleOrNull() => double.tryParse(this);

  /// Parse to int with default
  int toInt({int defaultValue = 0}) => int.tryParse(this) ?? defaultValue;

  /// Parse to double with default
  double toDouble({double defaultValue = 0.0}) =>
      double.tryParse(this) ?? defaultValue;

  // ==================== Truncation ====================

  /// Truncate with ellipsis
  String truncate(int maxLength, {String suffix = '...'}) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength - suffix.length)}$suffix';
  }

  // ==================== Masking ====================

  /// Mask phone number (05*****89)
  String get maskedPhone {
    if (length < 4) return this;
    final visible = 2;
    return '${substring(0, visible)}${'*' * (length - visible * 2)}${substring(length - visible)}';
  }

  /// Mask email (ab***@gmail.com)
  String get maskedEmail {
    final parts = split('@');
    if (parts.length != 2) return this;
    final name = parts[0];
    final domain = parts[1];
    if (name.length <= 2) return this;
    return '${name.substring(0, 2)}${'*' * (name.length - 2)}@$domain';
  }

  // ==================== Arabic ====================

  /// Check if contains Arabic
  bool get containsArabic {
    return RegExp(r'[\u0600-\u06FF]').hasMatch(this);
  }

  /// Check if only Arabic
  bool get isArabicOnly {
    return RegExp(r'^[\u0600-\u06FF\s\d\.,!?]+$').hasMatch(this);
  }
}

extension NullableStringExtensions on String? {
  /// Check if null or empty
  bool get isNullOrEmpty => this == null || this!.isEmpty;

  /// Check if not null and not empty
  bool get isNotNullOrEmpty => this != null && this!.isNotEmpty;

  /// Get value or default
  String orDefault([String defaultValue = '']) => this ?? defaultValue;
}
