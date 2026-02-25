/// ==================== License State ====================
/// State management for license activation.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/usecases/activate_license_usecase.dart';
import 'auth_providers.dart';
import '../../../../core/security/secure_storage.dart';
import 'package:device_info_plus/device_info_plus.dart';

part 'license_state.freezed.dart';

@freezed
class LicenseState with _$LicenseState {
  const factory LicenseState({
    @Default(false) bool isLoading,
    String? errorMessage,
  }) = _LicenseState;
}

class LicenseNotifier extends StateNotifier<LicenseState> {
  final ActivateLicenseUseCase _activateLicenseUseCase;

  LicenseNotifier(this._activateLicenseUseCase) : super(const LicenseState());

  /// Activate license with device ID
  Future<bool> activate(String licenseKey) async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    // Get device ID
    final deviceId = await _getDeviceId();

    final result = await _activateLicenseUseCase(
      licenseKey: licenseKey,
      deviceId: deviceId,
    );

    return result.fold(
      (failure) {
        state = state.copyWith(isLoading: false, errorMessage: failure.code);
        return false;
      },
      (session) {
        state = state.copyWith(isLoading: false, errorMessage: null);
        return true;
      },
    );
  }

  /// Get unique device ID
  Future<String> _getDeviceId() async {
    try {
      final deviceInfo = DeviceInfoPlugin();
      // Try to get from storage first
      final stored = await SecureStorage.read(key: 'device_id');
      if (stored != null) return stored;

      // Generate new device ID based on hardware info
      String deviceId = '';

      // Platform-specific device ID generation would go here
      // For now, generate a simple UUID-like ID
      deviceId = DateTime.now().millisecondsSinceEpoch.toString();

      // Store for future use
      await SecureStorage.write(key: 'device_id', value: deviceId);

      return deviceId;
    } catch (e) {
      // Fallback to timestamp-based ID
      return DateTime.now().millisecondsSinceEpoch.toString();
    }
  }

  /// Clear error
  void clearError() {
    state = state.copyWith(errorMessage: null);
  }
}

/// Provider for license state
final licenseStateProvider =
    StateNotifierProvider<LicenseNotifier, LicenseState>((ref) {
      return LicenseNotifier(ref.watch(activateLicenseUseCaseProvider));
    });
