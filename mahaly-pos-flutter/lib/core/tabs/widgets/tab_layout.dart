/// ==================== Tab Layout Widget ====================
/// Main layout with tab bar and content.
/// Matches Electron TabLayout.tsx.

import 'package:flutter/material.dart';

import 'tab_bar.dart';
import 'tab_content.dart';

/// Main tab layout - wraps TabBar + TabContent
class TabLayout extends StatelessWidget {
  const TabLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          // Tab Bar at top
          AppTabBar(),

          // Tab Content
          Expanded(child: TabContent()),
        ],
      ),
    );
  }
}
