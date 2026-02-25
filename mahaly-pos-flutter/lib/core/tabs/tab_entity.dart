/// ==================== Tab Entity ====================
/// Tab model for browser-style tabs.
/// Matches Electron TabContext Tab interface.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/material.dart';

part 'tab_entity.freezed.dart';

@freezed
class AppTab with _$AppTab {
  const factory AppTab({
    required String id,
    required String path,
    required String title,
    required IconData icon,
    @Default(true) bool closeable,
  }) = _AppTab;

  const AppTab._();

  /// Default POS tab (always open, not closeable)
  static AppTab get defaultPosTab => const AppTab(
    id: 'pos-main',
    path: '/',
    title: 'نقطة البيع',
    icon: Icons.shopping_cart_rounded,
    closeable: false,
  );
}
