/// ==================== Permission Widget ====================
/// Widget that conditionally shows/hides based on user permission.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mahaly_pos/core/permissions/permission_service.dart';

/// Widget that only shows its child if user has the required permission
class PermissionWidget extends ConsumerWidget {
  const PermissionWidget({
    super.key,
    required this.permission,
    required this.child,
    this.fallback,
    this.onNoPermission,
  });

  /// Permission code required to show the child
  final String permission;

  /// Widget to show if user has permission
  final Widget child;

  /// Widget to show if user doesn't have permission (default: nothing)
  final Widget? fallback;

  /// Callback when user doesn't have permission
  final VoidCallback? onNoPermission;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasPermission = ref.watch(permissionProvider(permission));

    if (hasPermission) {
      return child;
    }

    onNoPermission?.call();
    return fallback ?? const SizedBox.shrink();
  }
}

/// Widget that checks multiple permissions (user must have ALL)
class PermissionWidgetAll extends ConsumerWidget {
  const PermissionWidgetAll({
    super.key,
    required this.permissions,
    required this.child,
    this.fallback,
  });

  final List<String> permissions;
  final Widget child;
  final Widget? fallback;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final service = ref.watch(permissionServiceProvider);
    final hasPermissions = service.hasAllPermissions(permissions);

    if (hasPermissions) {
      return child;
    }

    return fallback ?? const SizedBox.shrink();
  }
}

/// Widget that checks multiple permissions (user must have ANY)
class PermissionWidgetAny extends ConsumerWidget {
  const PermissionWidgetAny({
    super.key,
    required this.permissions,
    required this.child,
    this.fallback,
  });

  final List<String> permissions;
  final Widget child;
  final Widget? fallback;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final service = ref.watch(permissionServiceProvider);
    final hasPermissions = service.hasAnyPermission(permissions);

    if (hasPermissions) {
      return child;
    }

    return fallback ?? const SizedBox.shrink();
  }
}

/// Extension on Widget for easier permission wrapping
extension PermissionWidgetExtension on Widget {
  /// Wrap this widget with permission check
  Widget withPermission(String permission, {Widget? fallback}) {
    return PermissionWidget(
      permission: permission,
      fallback: fallback,
      child: this,
    );
  }

  /// Wrap with multiple permissions (must have ALL)
  Widget withPermissionsAll(List<String> permissions, {Widget? fallback}) {
    return PermissionWidgetAll(
      permissions: permissions,
      fallback: fallback,
      child: this,
    );
  }

  /// Wrap with multiple permissions (must have ANY)
  Widget withPermissionsAny(List<String> permissions, {Widget? fallback}) {
    return PermissionWidgetAny(
      permissions: permissions,
      fallback: fallback,
      child: this,
    );
  }
}
