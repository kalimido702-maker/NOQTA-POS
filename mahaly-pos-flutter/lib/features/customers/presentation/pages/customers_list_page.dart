/// Customers List Page - View and manage customers.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/dimensions.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/localization/arb/app_localizations.dart';
import 'add_customer_page.dart';

/// Customers Provider
final customersProvider = StreamProvider<List<CustomerEntity>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.customersDao.watchAllCustomers();
});

class CustomersListPage extends ConsumerWidget {
  const CustomersListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final customersAsync = ref.watch(customersProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.nav_customers),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddCustomer(context),
          ),
        ],
      ),
      body: customersAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('خطأ: $e')),
        data: (customers) {
          if (customers.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.people_outline,
                    size: 64,
                    color: theme.colorScheme.outline,
                  ),
                  const SizedBox(height: AppDimensions.spacingM),
                  Text(
                    l10n.customers_noCustomers,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.spacingL),
                  FilledButton.icon(
                    onPressed: () => _showAddCustomer(context),
                    icon: const Icon(Icons.add),
                    label: Text(l10n.customers_addCustomer),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(AppDimensions.paddingM),
            itemCount: customers.length,
            itemBuilder: (context, index) {
              final customer = customers[index];
              return _buildCustomerCard(context, customer, theme, l10n);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddCustomer(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildCustomerCard(
    BuildContext context,
    CustomerEntity customer,
    ThemeData theme,
    AppLocalizations l10n,
  ) {
    final hasBalance = customer.balance > 0;

    return Card(
      margin: const EdgeInsets.only(bottom: AppDimensions.spacingS),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primaryContainer,
          child: Text(
            customer.name.isNotEmpty ? customer.name[0].toUpperCase() : '?',
            style: TextStyle(
              color: theme.colorScheme.onPrimaryContainer,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          customer.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(customer.phone ?? l10n.customers_noPhone),
        trailing: hasBalance
            ? Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingS,
                  vertical: AppDimensions.paddingXS,
                ),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                ),
                child: Text(
                  '${customer.balance.toStringAsFixed(2)} ${l10n.customers_debit}',
                  style: const TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              )
            : null,
        onTap: () {
          // TODO: Show customer details
        },
      ),
    );
  }

  void _showAddCustomer(BuildContext context) {
    showDialog(context: context, builder: (context) => const AddCustomerPage());
  }
}
