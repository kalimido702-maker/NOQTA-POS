/// ==================== Tab State ====================
/// Riverpod state management for browser-style tabs.
/// Matches Electron TabContext.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../tab_entity.dart';
import '../path_to_tab_info.dart';

part 'tab_state.freezed.dart';

/// State for tabs
@freezed
class TabState with _$TabState {
  const factory TabState({
    required List<AppTab> tabs,
    required String activeTabId,
    @Default(0) int refreshCounter,
  }) = _TabState;

  const TabState._();

  /// Get active tab
  AppTab? get activeTab =>
      tabs.firstWhere((t) => t.id == activeTabId, orElse: () => tabs.first);
}

/// Tab state notifier
class TabNotifier extends StateNotifier<TabState> {
  TabNotifier()
    : super(
        TabState(
          tabs: [AppTab.defaultPosTab],
          activeTabId: AppTab.defaultPosTab.id,
        ),
      );

  /// Add a new tab or switch to existing
  void addTab(String path) {
    // Check if tab for this path already exists
    final existingTab = state.tabs.firstWhere(
      (t) => t.path == path,
      orElse: () => const AppTab(id: '', path: '', title: '', icon: Icons.abc),
    );

    if (existingTab.id.isNotEmpty) {
      // Tab exists - switch to it
      state = state.copyWith(activeTabId: existingTab.id);
      return;
    }

    // Get tab info for this path
    final tabInfo = getTabInfoForPath(path);

    // Create new tab
    final newTab = AppTab(
      id: 'tab-${DateTime.now().millisecondsSinceEpoch}',
      path: path,
      title: tabInfo.title,
      icon: tabInfo.icon,
      closeable: path != '/', // Only POS tab is not closeable
    );

    state = state.copyWith(
      tabs: [...state.tabs, newTab],
      activeTabId: newTab.id,
    );
  }

  /// Close a tab
  void closeTab(String id) {
    final tabToClose = state.tabs.firstWhere(
      (t) => t.id == id,
      orElse: () => const AppTab(id: '', path: '', title: '', icon: Icons.abc),
    );

    // Don't close non-closeable tabs
    if (!tabToClose.closeable || tabToClose.id.isEmpty) return;

    final tabIndex = state.tabs.indexWhere((t) => t.id == id);
    final newTabs = state.tabs.where((t) => t.id != id).toList();

    // If closing active tab, switch to adjacent tab
    String newActiveId = state.activeTabId;
    if (state.activeTabId == id && newTabs.isNotEmpty) {
      final newActiveIndex = tabIndex < newTabs.length
          ? tabIndex
          : newTabs.length - 1;
      newActiveId = newTabs[newActiveIndex].id;
    }

    state = state.copyWith(tabs: newTabs, activeTabId: newActiveId);
  }

  /// Set active tab
  void setActiveTab(String id) {
    final tab = state.tabs.firstWhere(
      (t) => t.id == id,
      orElse: () => const AppTab(id: '', path: '', title: '', icon: Icons.abc),
    );

    if (tab.id.isNotEmpty) {
      state = state.copyWith(activeTabId: id);
    }
  }

  /// Navigate within current tab (change path)
  void navigateInCurrentTab(String path) {
    final tabInfo = getTabInfoForPath(path);

    state = state.copyWith(
      tabs: state.tabs.map((t) {
        if (t.id == state.activeTabId) {
          return t.copyWith(
            path: path,
            title: tabInfo.title,
            icon: tabInfo.icon,
          );
        }
        return t;
      }).toList(),
    );
  }

  /// Refresh active tab
  void refreshActiveTab() {
    state = state.copyWith(refreshCounter: state.refreshCounter + 1);
  }
}

/// Provider for tab state
final tabStateProvider = StateNotifierProvider<TabNotifier, TabState>((ref) {
  return TabNotifier();
});

/// Convenience provider for active tab
final activeTabProvider = Provider<AppTab?>((ref) {
  return ref.watch(tabStateProvider).activeTab;
});
