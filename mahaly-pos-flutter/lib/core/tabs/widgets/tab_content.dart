/// Tab Content Widget - Renders content of the active tab.
/// Lazy loads pages and preserves state.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../localization/arb/app_localizations.dart';
import '../providers/tab_state.dart';

// Import pages
import '../../../features/pos/presentation/pages/pos_page.dart';
import '../../../features/inventory/presentation/pages/products_list_page.dart';
import '../../../features/inventory/presentation/pages/categories_list_page.dart';
import '../../../features/invoices/presentation/pages/invoices_list_page.dart';
import '../../../features/customers/presentation/pages/customers_list_page.dart';
import '../../../features/reports/presentation/pages/reports_page.dart';
import '../../../features/settings/presentation/pages/settings_page.dart';
import '../../../features/settings/presentation/pages/shifts_page.dart';

/// Tab content - shows active tab's page
class TabContent extends ConsumerWidget {
  const TabContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tabState = ref.watch(tabStateProvider);

    return Stack(
      children: tabState.tabs.map((tab) {
        final isActive = tab.id == tabState.activeTabId;
        final key = isActive
            ? ValueKey('${tab.id}-${tabState.refreshCounter}')
            : ValueKey(tab.id);

        return Visibility(
          key: key,
          visible: isActive,
          maintainState: true, // Preserve state when hidden
          child: _buildPageForPath(context, tab.path),
        );
      }).toList(),
    );
  }

  /// Build page widget for path
  Widget _buildPageForPath(BuildContext context, String path) {
    switch (path) {
      case '/':
      case '/pos':
        return const POSPage();
      case '/products':
      case '/inventory':
        return const ProductsListPage();
      case '/product-categories':
        return const CategoriesListPage();
      case '/invoices':
        return const InvoicesListPage();
      case '/customers':
        return const CustomersListPage();
      case '/reports':
        return const ReportsPage();
      case '/settings':
        return const SettingsPage();
      case '/shifts':
        return const ShiftsPage();
      default:
        return _PlaceholderPage(path: path);
    }
  }
}

/// Placeholder for unimplemented pages
class _PlaceholderPage extends StatelessWidget {
  final String path;

  const _PlaceholderPage({required this.path});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.construction_rounded,
              size: 64,
              color: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.tab_pageUnderDevelopment,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              path,
              style: TextStyle(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
