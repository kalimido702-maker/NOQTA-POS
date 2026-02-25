/// ==================== Sync Engine ====================
/// Handles offline-first data synchronization with the server.
/// Enhanced to match Electron SyncEngine.ts with WebSocket support.

import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' hide Insertable;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/app_database.dart';
import '../network/connectivity_service.dart';
import '../network/dio_client.dart';
import '../constants/api_endpoints.dart';
import '../constants/durations.dart';
import '../logging/logger_service.dart';
import '../security/secure_storage.dart';
import 'websocket_client.dart';

/// Sync status
enum SyncStatus { idle, syncing, error, paused }

/// Sync stats - matching Electron SyncStats
class SyncStats {
  final DateTime? lastSyncTime;
  final int totalSynced;
  final int totalFailed;
  final int pendingCount;
  final bool isOnline;
  final SyncStatus status;

  const SyncStats({
    this.lastSyncTime,
    this.totalSynced = 0,
    this.totalFailed = 0,
    this.pendingCount = 0,
    this.isOnline = false,
    this.status = SyncStatus.idle,
  });

  SyncStats copyWith({
    DateTime? lastSyncTime,
    int? totalSynced,
    int? totalFailed,
    int? pendingCount,
    bool? isOnline,
    SyncStatus? status,
  }) {
    return SyncStats(
      lastSyncTime: lastSyncTime ?? this.lastSyncTime,
      totalSynced: totalSynced ?? this.totalSynced,
      totalFailed: totalFailed ?? this.totalFailed,
      pendingCount: pendingCount ?? this.pendingCount,
      isOnline: isOnline ?? this.isOnline,
      status: status ?? this.status,
    );
  }
}

/// Sync Engine - enhanced with WebSocket and batch push
class SyncEngine {
  final AppDatabase _db;
  final ConnectivityService _connectivity;
  final WebSocketClient _wsClient;

  Timer? _syncTimer;
  bool _isProcessing = false;
  final StreamController<SyncStats> _statsController =
      StreamController<SyncStats>.broadcast();

  SyncStats _currentStats = const SyncStats();

  SyncEngine(this._db, this._connectivity, this._wsClient);

  /// Stream of sync stats changes
  Stream<SyncStats> get statsStream => _statsController.stream;

  /// Current sync stats
  SyncStats get currentStats => _currentStats;

  /// Initialize sync engine
  Future<void> initialize() async {
    AppLogger.info('Sync engine initialized');

    // Start periodic sync
    _syncTimer = Timer.periodic(
      AppDurations.syncInterval,
      (_) => syncIfNeeded(),
    );

    // Listen to connectivity changes
    _connectivity.statusStream.listen((status) {
      final isOnline = status == ConnectivityStatus.connected;
      _updateStats(_currentStats.copyWith(isOnline: isOnline));

      if (isOnline) {
        // Connected - try to sync pending changes
        syncIfNeeded();
        // Connect WebSocket
        _wsClient.connect();
      } else {
        // Disconnected - stop WebSocket
        _wsClient.disconnect();
      }
    });

    // Listen to WebSocket messages
    _wsClient.messageStream.listen(_handleWsMessage);

    // Initial sync
    final isOnline = _connectivity.isConnected;
    _updateStats(_currentStats.copyWith(isOnline: isOnline));

    if (isOnline) {
      await _wsClient.connect();
      await syncIfNeeded();
    }
  }

  /// Handle incoming WebSocket message
  void _handleWsMessage(WsMessage message) {
    AppLogger.sync(operation: 'WS message received', entity: message.type.name);

    switch (message.type) {
      case WsMessageType.sync:
        // Server requested sync
        if (message.forceSync == true) {
          sync();
        } else {
          syncIfNeeded();
        }
        break;
      case WsMessageType.update:
        // Remote update notification
        if (message.table != null && message.data != null) {
          _applyChange(message.table!, message.data!);
        }
        break;
      case WsMessageType.delete:
        // Remote delete notification
        if (message.table != null && message.recordId != null) {
          _applyDelete(message.table!, message.recordId!);
        }
        break;
      default:
        break;
    }
  }

  /// Sync if needed (has pending changes and connected)
  Future<void> syncIfNeeded() async {
    if (_currentStats.status == SyncStatus.syncing) return;
    if (_currentStats.status == SyncStatus.paused) return;
    if (!_connectivity.isConnected) return;

    final pendingCount = await _getPendingCount();
    if (pendingCount == 0) return;

    await sync();
  }

  /// Perform full sync
  Future<void> sync() async {
    if (_currentStats.status == SyncStatus.syncing) return;
    if (_isProcessing) return;

    _isProcessing = true;
    _updateStats(_currentStats.copyWith(status: SyncStatus.syncing));
    AppLogger.sync(operation: 'Starting sync');

    try {
      // 1. Push local changes to server (batch)
      await _batchPushChanges();

      // 2. Pull changes from server
      await _pullChanges();

      // 3. Update state
      final pendingCount = await _getPendingCount();
      _updateStats(
        _currentStats.copyWith(
          status: SyncStatus.idle,
          lastSyncTime: DateTime.now(),
          pendingCount: pendingCount,
        ),
      );

      AppLogger.sync(operation: 'Sync completed successfully');
    } catch (e, stackTrace) {
      AppLogger.error('Sync failed', error: e, stackTrace: stackTrace);
      _updateStats(_currentStats.copyWith(status: SyncStatus.error));
    } finally {
      _isProcessing = false;
    }
  }

  /// Pause sync
  void pause() {
    _updateStats(_currentStats.copyWith(status: SyncStatus.paused));
    _syncTimer?.cancel();
    _syncTimer = null;
    AppLogger.sync(operation: 'Sync paused');
  }

  /// Resume sync
  void resume() {
    if (_connectivity.isConnected) {
      _updateStats(_currentStats.copyWith(status: SyncStatus.idle));
      _syncTimer = Timer.periodic(
        AppDurations.syncInterval,
        (_) => syncIfNeeded(),
      );
      syncIfNeeded();
      AppLogger.sync(operation: 'Sync resumed');
    }
  }

  /// Add item to sync queue
  Future<void> queueForSync({
    required String entity,
    required String recordId,
    required String operation,
    required Map<String, dynamic> data,
  }) async {
    await _db
        .into(_db.syncQueue)
        .insert(
          SyncQueueCompanion.insert(
            entity: entity,
            recordId: recordId,
            operation: operation,
            data: jsonEncode(data),
          ),
        );

    final pendingCount = await _getPendingCount();
    _updateStats(_currentStats.copyWith(pendingCount: pendingCount));

    AppLogger.sync(operation: 'Queued for sync', entity: entity);

    // Trigger sync if online
    if (_connectivity.isConnected && !_isProcessing) {
      Future.delayed(const Duration(seconds: 1), () => syncIfNeeded());
    }
  }

  /// Batch push local changes to server (matching Electron)
  Future<void> _batchPushChanges() async {
    final pendingItems =
        await (_db.select(_db.syncQueue)
              ..where((q) => q.status.equals('pending'))
              ..orderBy([(q) => OrderingTerm.asc(q.createdAt)]))
            .get();

    if (pendingItems.isEmpty) return;

    AppLogger.sync(
      operation: 'Batch pushing changes',
      count: pendingItems.length,
    );

    // Create batches
    final batches = <List<SyncQueueItem>>[];
    for (var i = 0; i < pendingItems.length; i += AppDurations.syncBatchSize) {
      final end = (i + AppDurations.syncBatchSize < pendingItems.length)
          ? i + AppDurations.syncBatchSize
          : pendingItems.length;
      batches.add(pendingItems.sublist(i, end));
    }

    // Process each batch
    for (final batch in batches) {
      await _processBatch(batch);
    }
  }

  /// Process a single batch
  Future<void> _processBatch(List<SyncQueueItem> items) async {
    final deviceId = await _getDeviceId();

    final records = items
        .map(
          (item) => {
            'table_name': item.entity,
            'record_id': item.recordId,
            'data': jsonDecode(item.data),
            'local_updated_at': DateTime.now().toIso8601String(),
            'is_deleted': item.operation == 'delete',
          },
        )
        .toList();

    // Mark items as processing
    for (final item in items) {
      await (_db.update(_db.syncQueue)..where((q) => q.id.equals(item.id)))
          .write(const SyncQueueCompanion(status: Value('processing')));
    }

    try {
      final response = await DioClient.instance.post(
        ApiEndpoints.syncBatchPush,
        data: {'device_id': deviceId, 'records': records},
      );

      final responseData = response.data as Map<String, dynamic>?;
      final errors = responseData?['errors'] as List? ?? [];
      final errorMap = <String, String>{};

      for (final err in errors) {
        final errMap = err as Map<String, dynamic>;
        final key = '${errMap['table_name']}:${errMap['record_id']}';
        errorMap[key] = errMap['error'] as String? ?? 'Unknown error';
      }

      // Process each item based on server response
      for (final item in items) {
        final errorKey = '${item.entity}:${item.recordId}';
        final error = errorMap[errorKey];

        if (error != null) {
          // This specific item failed
          final retryCount = item.retryCount + 1;

          if (retryCount >= AppDurations.syncMaxRetries) {
            await (_db.update(
              _db.syncQueue,
            )..where((q) => q.id.equals(item.id))).write(
              SyncQueueCompanion(
                status: const Value('failed'),
                lastError: Value(error),
              ),
            );
            _updateStats(
              _currentStats.copyWith(
                totalFailed: _currentStats.totalFailed + 1,
              ),
            );
          } else {
            await (_db.update(
              _db.syncQueue,
            )..where((q) => q.id.equals(item.id))).write(
              SyncQueueCompanion(
                status: const Value('pending'),
                retryCount: Value(retryCount),
              ),
            );
          }
        } else {
          // This item synced successfully
          await (_db.update(
            _db.syncQueue,
          )..where((q) => q.id.equals(item.id))).write(
            SyncQueueCompanion(
              status: const Value('completed'),
              processedAt: Value(DateTime.now()),
            ),
          );
          _updateStats(
            _currentStats.copyWith(totalSynced: _currentStats.totalSynced + 1),
          );
        }
      }

      AppLogger.sync(operation: 'Batch processed', count: items.length);
    } catch (e) {
      AppLogger.error('Batch push failed', error: e);

      // Network error - retry all items
      for (final item in items) {
        final retryCount = item.retryCount + 1;

        if (retryCount >= AppDurations.syncMaxRetries) {
          await (_db.update(
            _db.syncQueue,
          )..where((q) => q.id.equals(item.id))).write(
            SyncQueueCompanion(
              status: const Value('failed'),
              lastError: Value(e.toString()),
            ),
          );
          _updateStats(
            _currentStats.copyWith(totalFailed: _currentStats.totalFailed + 1),
          );
        } else {
          await (_db.update(
            _db.syncQueue,
          )..where((q) => q.id.equals(item.id))).write(
            SyncQueueCompanion(
              status: const Value('pending'),
              retryCount: Value(retryCount),
            ),
          );
        }
      }
    }
  }

  /// Get device ID
  Future<String> _getDeviceId() async {
    var deviceId = await SecureStorage.read(key: 'device_id');
    if (deviceId == null) {
      deviceId = 'device-${DateTime.now().millisecondsSinceEpoch}';
      await SecureStorage.write(key: 'device_id', value: deviceId);
    }
    return deviceId;
  }

  /// Pull changes from server
  Future<void> _pullChanges() async {
    final lastSync = _currentStats.lastSyncTime;

    final response = await DioClient.instance.get(
      ApiEndpoints.syncPullChanges,
      queryParameters: {'since': lastSync?.toIso8601String()},
    );

    final changes = response.data as Map<String, dynamic>?;
    if (changes == null || changes.isEmpty) return;

    AppLogger.sync(operation: 'Pulling changes');

    // Process each entity type
    for (final entry in changes.entries) {
      final entityName = entry.key;
      final records = entry.value as List<dynamic>;

      for (final record in records) {
        await _applyChange(entityName, record as Map<String, dynamic>);
      }
    }
  }

  /// Apply a change from server to local database
  Future<void> _applyChange(
    String entityName,
    Map<String, dynamic> record,
  ) async {
    // TODO: Implement per-entity change application
    // This should be customized based on your entity types
    AppLogger.debug('Applying change: $entityName - ${record['id']}');
  }

  /// Apply a delete from server to local database
  Future<void> _applyDelete(String entityName, String recordId) async {
    // TODO: Implement per-entity delete application
    AppLogger.debug('Applying delete: $entityName - $recordId');
  }

  /// Retry all failed sync items
  Future<int> retryFailedItems() async {
    final failedItems = await (_db.select(
      _db.syncQueue,
    )..where((q) => q.status.equals('failed'))).get();

    if (failedItems.isEmpty) return 0;

    for (final item in failedItems) {
      await (_db.update(
        _db.syncQueue,
      )..where((q) => q.id.equals(item.id))).write(
        const SyncQueueCompanion(
          status: Value('pending'),
          retryCount: Value(0),
        ),
      );
    }

    if (_connectivity.isConnected) {
      syncIfNeeded();
    }

    return failedItems.length;
  }

  /// Get failed items
  Future<List<SyncQueueItem>> getFailedItems() async {
    return await (_db.select(
      _db.syncQueue,
    )..where((q) => q.status.equals('failed'))).get();
  }

  /// Clear completed items
  Future<void> clearCompleted() async {
    await (_db.delete(
      _db.syncQueue,
    )..where((q) => q.status.equals('completed'))).go();
  }

  /// Get count of pending sync items
  Future<int> _getPendingCount() async {
    final result = await _db
        .customSelect(
          'SELECT COUNT(*) as count FROM sync_queue WHERE status = ?',
          variables: [const Variable('pending')],
        )
        .getSingle();
    return result.read<int>('count');
  }

  void _updateStats(SyncStats stats) {
    _currentStats = stats;
    _statsController.add(stats);
  }

  /// Dispose resources
  void dispose() {
    _syncTimer?.cancel();
    _statsController.close();
    _wsClient.dispose();
  }
}

/// Provider for Sync Engine
final syncEngineProvider = Provider<SyncEngine>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final connectivity = ref.watch(connectivityServiceProvider);
  final wsClient = ref.watch(webSocketClientProvider);
  final engine = SyncEngine(db, connectivity, wsClient);
  ref.onDispose(engine.dispose);
  return engine;
});

/// Provider for sync stats stream
final syncStatsProvider = StreamProvider<SyncStats>((ref) {
  final engine = ref.watch(syncEngineProvider);
  return engine.statsStream;
});
