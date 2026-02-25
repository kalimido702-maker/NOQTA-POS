/// ==================== Context Extensions ====================
/// Useful extensions for BuildContext.

import 'package:flutter/material.dart';

extension BuildContextExtensions on BuildContext {
  // ==================== Theme ====================

  /// Get the current theme
  ThemeData get theme => Theme.of(this);

  /// Get color scheme
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// Get text theme
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Check if dark mode
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  // ==================== Media Query ====================

  /// Get media query data
  MediaQueryData get mediaQuery => MediaQuery.of(this);

  /// Get screen size
  Size get screenSize => MediaQuery.sizeOf(this);

  /// Get screen width
  double get screenWidth => MediaQuery.sizeOf(this).width;

  /// Get screen height
  double get screenHeight => MediaQuery.sizeOf(this).height;

  /// Get padding
  EdgeInsets get padding => MediaQuery.paddingOf(this);

  /// Get view insets (keyboard)
  EdgeInsets get viewInsets => MediaQuery.viewInsetsOf(this);

  /// Check if keyboard is visible
  bool get isKeyboardVisible => MediaQuery.viewInsetsOf(this).bottom > 0;

  // ==================== Responsive ====================

  /// Check if mobile (< 600)
  bool get isMobile => screenWidth < 600;

  /// Check if tablet (600 - 1024)
  bool get isTablet => screenWidth >= 600 && screenWidth < 1024;

  /// Check if desktop (>= 1024)
  bool get isDesktop => screenWidth >= 1024;

  /// Check if wide desktop (>= 1440)
  bool get isWideDesktop => screenWidth >= 1440;

  /// Get responsive value based on screen size
  T responsive<T>({required T mobile, T? tablet, T? desktop}) {
    if (isDesktop) return desktop ?? tablet ?? mobile;
    if (isTablet) return tablet ?? mobile;
    return mobile;
  }

  // ==================== Navigation ====================

  /// Pop the current route
  void pop<T>([T? result]) => Navigator.of(this).pop(result);

  /// Check if can pop
  bool get canPop => Navigator.of(this).canPop();

  // ==================== Focus ====================

  /// Unfocus (hide keyboard)
  void unfocus() => FocusScope.of(this).unfocus();

  /// Request focus on a node
  void requestFocus(FocusNode node) => FocusScope.of(this).requestFocus(node);

  // ==================== Overlay ====================

  /// Show a snackbar
  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? colorScheme.error : null,
      ),
    );
  }

  /// Show a loading dialog
  void showLoadingDialog({String? message}) {
    showDialog(
      context: this,
      barrierDismissible: false,
      builder: (context) => PopScope(
        canPop: false,
        child: Center(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(),
                  if (message != null) ...[
                    const SizedBox(height: 16),
                    Text(message),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Hide loading dialog
  void hideLoadingDialog() {
    if (canPop) pop();
  }
}
