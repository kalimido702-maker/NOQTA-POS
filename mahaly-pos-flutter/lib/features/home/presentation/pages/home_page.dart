/// Home Page - Main container with browser-style tabs.
/// Matches Electron TabLayout.tsx.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/tabs/widgets/tab_layout.dart';

/// Main home page - wraps TabLayout for browser-style navigation
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // HomePage is simply a wrapper around TabLayout
    // All tab logic is handled by TabLayout, TabBar, and TabContent
    return const TabLayout();
  }
}
