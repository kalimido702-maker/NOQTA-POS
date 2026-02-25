/// ==================== WebSocket Client ====================
/// Handles WebSocket connection for real-time sync updates.
/// Matches Electron WebSocketClient.ts structure.

import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../constants/api_endpoints.dart';
import '../constants/app_config.dart';
import '../constants/durations.dart';
import '../logging/logger_service.dart';
import '../security/secure_storage.dart';

/// WebSocket connection state
enum WsConnectionState { disconnected, connecting, connected, reconnecting }

/// WebSocket message types (matching Electron)
enum WsMessageType { sync, update, delete, ping, pong }

/// WebSocket message
class WsMessage {
  final WsMessageType type;
  final String? table;
  final String? recordId;
  final Map<String, dynamic>? data;
  final bool? forceSync;

  const WsMessage({
    required this.type,
    this.table,
    this.recordId,
    this.data,
    this.forceSync,
  });

  factory WsMessage.fromJson(Map<String, dynamic> json) {
    final typeStr = json['type'] as String? ?? 'sync';
    return WsMessage(
      type: WsMessageType.values.firstWhere(
        (e) => e.name == typeStr,
        orElse: () => WsMessageType.sync,
      ),
      table: json['table'] as String?,
      recordId: json['recordId'] as String?,
      data: json['data'] as Map<String, dynamic>?,
      forceSync: json['forceSync'] as bool?,
    );
  }

  Map<String, dynamic> toJson() => {
    'type': type.name,
    if (table != null) 'table': table,
    if (recordId != null) 'recordId': recordId,
    if (data != null) 'data': data,
    if (forceSync != null) 'forceSync': forceSync,
  };
}

/// WebSocket Client for real-time sync
class WebSocketClient {
  WebSocketChannel? _channel;
  WsConnectionState _state = WsConnectionState.disconnected;
  Timer? _reconnectTimer;
  Timer? _pingTimer;
  int _reconnectAttempts = 0;

  final StreamController<WsConnectionState> _stateController =
      StreamController<WsConnectionState>.broadcast();
  final StreamController<WsMessage> _messageController =
      StreamController<WsMessage>.broadcast();

  /// Stream of connection state changes
  Stream<WsConnectionState> get stateStream => _stateController.stream;

  /// Stream of incoming messages
  Stream<WsMessage> get messageStream => _messageController.stream;

  /// Current connection state
  WsConnectionState get state => _state;

  /// Check if connected
  bool get isConnected => _state == WsConnectionState.connected;

  /// Connect to WebSocket server
  Future<void> connect() async {
    if (_state == WsConnectionState.connecting ||
        _state == WsConnectionState.connected) {
      return;
    }

    _updateState(WsConnectionState.connecting);
    AppLogger.info('WebSocket: Connecting...');

    try {
      // Get auth token
      final token = await SecureStorage.read(key: 'auth_token');

      // Build WebSocket URL
      final baseUrl = AppConfig.apiBaseUrl.replaceFirst('http', 'ws');
      final wsUrl = '$baseUrl${ApiEndpoints.wsPath}';
      final uri = Uri.parse(
        wsUrl,
      ).replace(queryParameters: token != null ? {'token': token} : null);

      _channel = WebSocketChannel.connect(uri);

      // Listen for messages
      _channel!.stream.listen(
        _handleMessage,
        onError: _handleError,
        onDone: _handleDone,
      );

      _updateState(WsConnectionState.connected);
      _reconnectAttempts = 0;
      _startPingTimer();

      AppLogger.info('WebSocket: Connected');
    } catch (e, stackTrace) {
      AppLogger.error(
        'WebSocket: Connection failed',
        error: e,
        stackTrace: stackTrace,
      );
      _handleError(e);
    }
  }

  /// Disconnect from WebSocket server
  void disconnect() {
    AppLogger.info('WebSocket: Disconnecting...');
    _stopPingTimer();
    _stopReconnectTimer();
    _channel?.sink.close();
    _channel = null;
    _updateState(WsConnectionState.disconnected);
  }

  /// Send message to server
  void send(WsMessage message) {
    if (!isConnected) {
      AppLogger.warning('WebSocket: Cannot send - not connected');
      return;
    }

    try {
      _channel?.sink.add(jsonEncode(message.toJson()));
    } catch (e) {
      AppLogger.error('WebSocket: Send failed', error: e);
    }
  }

  void _handleMessage(dynamic message) {
    try {
      final data = jsonDecode(message as String) as Map<String, dynamic>;
      final wsMessage = WsMessage.fromJson(data);

      AppLogger.debug('WebSocket: Received ${wsMessage.type.name}');

      if (wsMessage.type == WsMessageType.pong) {
        // Pong response - connection is alive
        return;
      }

      _messageController.add(wsMessage);
    } catch (e) {
      AppLogger.error('WebSocket: Parse message failed', error: e);
    }
  }

  void _handleError(dynamic error) {
    AppLogger.error('WebSocket: Error', error: error);
    _updateState(WsConnectionState.disconnected);
    _scheduleReconnect();
  }

  void _handleDone() {
    AppLogger.info('WebSocket: Connection closed');
    _updateState(WsConnectionState.disconnected);
    _scheduleReconnect();
  }

  void _scheduleReconnect() {
    if (_state == WsConnectionState.reconnecting) return;

    _stopPingTimer();
    _channel = null;

    // Exponential backoff
    final delay = Duration(
      seconds:
          AppDurations.wsReconnectDelay.inSeconds *
          (1 << _reconnectAttempts.clamp(0, 5)),
    );

    if (_reconnectAttempts < AppDurations.wsMaxReconnectAttempts) {
      _updateState(WsConnectionState.reconnecting);
      AppLogger.info(
        'WebSocket: Reconnecting in ${delay.inSeconds}s (attempt ${_reconnectAttempts + 1})',
      );

      _reconnectTimer = Timer(delay, () {
        _reconnectAttempts++;
        connect();
      });
    } else {
      AppLogger.warning('WebSocket: Max reconnect attempts reached');
    }
  }

  void _startPingTimer() {
    _pingTimer = Timer.periodic(AppDurations.wsPingInterval, (_) {
      send(const WsMessage(type: WsMessageType.ping));
    });
  }

  void _stopPingTimer() {
    _pingTimer?.cancel();
    _pingTimer = null;
  }

  void _stopReconnectTimer() {
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
  }

  void _updateState(WsConnectionState newState) {
    if (_state != newState) {
      _state = newState;
      _stateController.add(newState);
    }
  }

  /// Dispose resources
  void dispose() {
    disconnect();
    _stateController.close();
    _messageController.close();
  }
}

/// Provider for WebSocket client
final webSocketClientProvider = Provider<WebSocketClient>((ref) {
  final client = WebSocketClient();
  ref.onDispose(client.dispose);
  return client;
});

/// Provider for WebSocket connection state
final wsConnectionStateProvider = StreamProvider<WsConnectionState>((ref) {
  final client = ref.watch(webSocketClientProvider);
  return client.stateStream;
});

/// Provider for WebSocket messages
final wsMessageProvider = StreamProvider<WsMessage>((ref) {
  final client = ref.watch(webSocketClientProvider);
  return client.messageStream;
});
