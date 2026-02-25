/// ==================== Connectivity Service ====================
/// Monitors network connectivity status.

import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../logging/logger_service.dart';

/// Connectivity status
enum ConnectivityStatus { connected, disconnected }

/// Connectivity service for monitoring network state
class ConnectivityService {
  final Connectivity _connectivity = Connectivity();
  final StreamController<ConnectivityStatus> _controller =
      StreamController<ConnectivityStatus>.broadcast();

  StreamSubscription<List<ConnectivityResult>>? _subscription;
  ConnectivityStatus _currentStatus = ConnectivityStatus.disconnected;

  /// Stream of connectivity status changes
  Stream<ConnectivityStatus> get statusStream => _controller.stream;

  /// Current connectivity status
  ConnectivityStatus get currentStatus => _currentStatus;

  /// Check if currently connected
  bool get isConnected => _currentStatus == ConnectivityStatus.connected;

  /// Initialize and start monitoring
  Future<void> initialize() async {
    final results = await _connectivity.checkConnectivity();
    _updateStatus(results);

    _subscription = _connectivity.onConnectivityChanged.listen((results) {
      _updateStatus(results);
    });

    AppLogger.info('Connectivity service initialized: $_currentStatus');
  }

  void _updateStatus(List<ConnectivityResult> results) {
    final hasConnection = results.any(
      (result) =>
          result == ConnectivityResult.wifi ||
          result == ConnectivityResult.mobile ||
          result == ConnectivityResult.ethernet,
    );

    final newStatus = hasConnection
        ? ConnectivityStatus.connected
        : ConnectivityStatus.disconnected;

    if (newStatus != _currentStatus) {
      _currentStatus = newStatus;
      _controller.add(_currentStatus);
      AppLogger.info('Connectivity changed: $_currentStatus');
    }
  }

  /// Check current connectivity
  Future<bool> checkConnectivity() async {
    final results = await _connectivity.checkConnectivity();
    _updateStatus(results);
    return isConnected;
  }

  /// Dispose resources
  void dispose() {
    _subscription?.cancel();
    _controller.close();
  }
}

/// Provider for connectivity service
final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  final service = ConnectivityService();
  ref.onDispose(service.dispose);
  return service;
});

/// Provider for current connectivity status
final connectivityStatusProvider = StreamProvider<ConnectivityStatus>((ref) {
  final service = ref.watch(connectivityServiceProvider);
  return service.statusStream;
});

/// Provider for simple is-connected check
final isConnectedProvider = Provider<bool>((ref) {
  final status = ref.watch(connectivityStatusProvider);
  return status.whenData((s) => s == ConnectivityStatus.connected).value ??
      false;
});
