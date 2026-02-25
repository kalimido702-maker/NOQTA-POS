/// ==================== Durations ====================
/// All animation and timing constants.

class AppDurations {
  AppDurations._();

  // ==================== Animations ====================
  static const Duration instant = Duration(milliseconds: 0);
  static const Duration fastest = Duration(milliseconds: 100);
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 350);
  static const Duration slower = Duration(milliseconds: 500);
  static const Duration slowest = Duration(milliseconds: 700);

  // ==================== Transitions ====================
  static const Duration pageTransition = Duration(milliseconds: 300);
  static const Duration dialogTransition = Duration(milliseconds: 200);
  static const Duration bottomSheetTransition = Duration(milliseconds: 250);

  // ==================== Debounce ====================
  static const Duration debounceShort = Duration(milliseconds: 300);
  static const Duration debounceNormal = Duration(milliseconds: 500);
  static const Duration debounceLong = Duration(milliseconds: 800);

  // ==================== Network ====================
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // ==================== Sync ====================
  static const Duration syncInterval = Duration(minutes: 5);
  static const Duration syncRetryDelay = Duration(seconds: 30);
  static const int syncBatchSize = 50;
  static const int syncMaxRetries = 3;

  // ==================== WebSocket ====================
  static const Duration wsReconnectDelay = Duration(seconds: 5);
  static const Duration wsPingInterval = Duration(seconds: 30);
  static const int wsMaxReconnectAttempts = 10;

  // ==================== Toast ====================
  static const Duration toastShort = Duration(seconds: 2);
  static const Duration toastNormal = Duration(seconds: 3);
  static const Duration toastLong = Duration(seconds: 5);

  // ==================== Auto Actions ====================
  static const Duration autoSaveDelay = Duration(seconds: 2);
  static const Duration autoLogoutWarning = Duration(minutes: 25);
  static const Duration sessionTimeout = Duration(minutes: 30);
}
