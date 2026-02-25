/// ==================== App Configuration ====================
/// Application-wide configuration constants.

class AppConfig {
  AppConfig._();

  // ==================== API ====================
  static const String apiBaseUrl =
      'https://api.example.com'; // TODO: Update for production
  static const String wsBaseUrl = 'wss://api.example.com'; // WebSocket URL

  // ==================== App Info ====================
  static const String appName = 'محلي';
  static const String appNameEn = 'Mahaly POS';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';

  // ==================== Database ====================
  static const String databaseName = 'mahaly_pos.db';
  static const int databaseVersion = 1;

  // ==================== Security ====================
  static const String encryptionKey =
      'MAHALY_POS_ENCRYPTION_KEY_2024'; // TODO: Secure this
  static const int sessionTimeoutMinutes = 30;
  static const int maxLoginAttempts = 5;
  static const int lockoutDurationMinutes = 15;

  // ==================== Sync ====================
  static const int syncBatchSize = 100;
  static const int maxSyncRetries = 3;
  static const int syncIntervalMinutes = 5;

  // ==================== Pagination ====================
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // ==================== Receipt ====================
  static const int receiptCpl58mm = 32; // Characters per line for 58mm
  static const int receiptCpl80mm = 48; // Characters per line for 80mm

  // ==================== Currency ====================
  static const String defaultCurrency = 'ر.س';
  static const String defaultCurrencyCode = 'SAR';
  static const int decimalPlaces = 2;

  // ==================== Tax ====================
  static const double defaultTaxRate = 0.15; // 15% VAT

  // ==================== Date/Time ====================
  static const String dateFormat = 'yyyy-MM-dd';
  static const String timeFormat = 'HH:mm:ss';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm:ss';
  static const String displayDateFormat = 'dd/MM/yyyy';
  static const String displayTimeFormat = 'hh:mm a';
}
