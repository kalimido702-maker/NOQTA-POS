/// Tab Bar Widget - Browser-style tab bar with horizontal scrollable tabs.
/// Matches Electron TabBar.tsx.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mahaly_pos/features/auth/presentation/providers/auth_providers.dart';

import '../../localization/arb/app_localizations.dart';
import '../tab_entity.dart';
import '../menu_models.dart';
import '../providers/tab_state.dart';

/// Browser-style tab bar
class AppTabBar extends ConsumerWidget {
  const AppTabBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tabState = ref.watch(tabStateProvider);
    final tabNotifier = ref.read(tabStateProvider.notifier);
    final l10n = AppLocalizations.of(context)!;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primary,
            Theme.of(context).colorScheme.primary.withValues(alpha: 0.9),
          ],
        ),
      ),
      padding: const EdgeInsets.only(left: 8, right: 8, top: 16, bottom: 0),
      child: Row(
        children: [
          // Tabs (scrollable)
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: tabState.tabs.map((tab) {
                  final isActive = tab.id == tabState.activeTabId;
                  return _TabItem(
                    tab: tab,
                    isActive: isActive,
                    onTap: () => tabNotifier.setActiveTab(tab.id),
                    onClose: tab.closeable
                        ? () => tabNotifier.closeTab(tab.id)
                        : null,
                  );
                }).toList(),
              ),
            ),
          ),

          // Refresh button
          IconButton(
            icon: const Icon(Icons.refresh_rounded, size: 20),
            color: Colors.white,
            tooltip: l10n.tab_refreshPage,
            onPressed: () => tabNotifier.refreshActiveTab(),
          ),

          // Add tab button with menu
          _AddTabButton(onAddTab: (path) => tabNotifier.addTab(path)),
        ],
      ),
    );
  }
}

/// Single tab item
class _TabItem extends StatelessWidget {
  final AppTab tab;
  final bool isActive;
  final VoidCallback onTap;
  final VoidCallback? onClose;

  const _TabItem({
    required this.tab,
    required this.isActive,
    required this.onTap,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 2),
      child: Material(
        color: isActive
            ? Theme.of(context).colorScheme.surface
            : Colors.white.withValues(alpha: 0.1),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),
          child: Container(
            constraints: const BoxConstraints(minWidth: 120, maxWidth: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon
                Icon(
                  tab.icon,
                  size: 16,
                  color: isActive
                      ? Theme.of(context).colorScheme.primary
                      : Colors.white,
                ),
                const SizedBox(width: 8),

                // Title
                Flexible(
                  child: Text(
                    tab.title,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: isActive
                          ? FontWeight.w600
                          : FontWeight.normal,
                      color: isActive
                          ? Theme.of(context).colorScheme.onSurface
                          : Colors.white,
                    ),
                  ),
                ),

                // Close button
                if (onClose != null) ...[
                  const SizedBox(width: 4),
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: onClose,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        child: Icon(
                          Icons.close_rounded,
                          size: 14,
                          color: isActive
                              ? Theme.of(
                                  context,
                                ).colorScheme.onSurface.withValues(alpha: 0.6)
                              : Colors.white.withValues(alpha: 0.6),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Add tab button with dropdown menu
class _AddTabButton extends ConsumerWidget {
  final void Function(String path) onAddTab;

  const _AddTabButton({required this.onAddTab});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);
    final userPermissions = authState.session?.user.permissions ?? [];
    final l10n = AppLocalizations.of(context)!;
    // TODO: Get license features from license provider
    final licenseFeatures = <String>[]; // Placeholder

    return MenuAnchor(
      builder:
          (BuildContext context, MenuController controller, Widget? child) {
            return IconButton(
              onPressed: () {
                if (controller.isOpen) {
                  controller.close();
                } else {
                  controller.open();
                }
              },
              icon: const Icon(Icons.add_rounded, color: Colors.white),
              tooltip: l10n.tab_openNewPage,
            );
          },
      menuChildren: MenuGroups.all
          .map<Widget>((group) {
            // Filter visible items based on permissions and license
            final visibleItems = group.items.where((item) {
              final hasPermission = _hasPermission(
                userPermissions,
                item.permission,
              );
              final hasLicenseFeature =
                  item.licenseFeature == null ||
                  licenseFeatures.contains(item.licenseFeature);
              return hasPermission && hasLicenseFeature;
            }).toList();

            if (visibleItems.isEmpty) return const SizedBox.shrink();

            return SubmenuButton(
              menuChildren: visibleItems.map((item) {
                return MenuItemButton(
                  onPressed: () => onAddTab(item.path),
                  leadingIcon: Icon(item.icon, size: 18),
                  child: Text(item.nameKey.getName(l10n)),
                );
              }).toList(),
              child: Text(
                group.labelKey.getName(l10n),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            );
          })
          .where((widget) => widget is! SizedBox)
          .toList(),
    );
  }

  /// Check if user has permission
  bool _hasPermission(List<String> permissions, String permission) {
    if (permissions.isEmpty) return true; // TODO: Remove loop hole after dev
    // Check for exact match or wildcard (admin has all)
    return permissions.contains('$permission.view') ||
        permissions.contains(permission) ||
        permissions.any((p) => p.startsWith('$permission.'));
  }
}
