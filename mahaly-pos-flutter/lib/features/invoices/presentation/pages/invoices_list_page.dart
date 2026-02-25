/// Invoices List Page - View and manage invoices.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/dimensions.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/localization/arb/app_localizations.dart';

/// Invoices Provider
final invoicesProvider = StreamProvider<List<InvoiceEntity>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.invoicesDao.watchTodayInvoices();
});

class InvoicesListPage extends ConsumerWidget {
  const InvoicesListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final invoicesAsync = ref.watch(invoicesProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.nav_invoices)),
      body: invoicesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('خطأ: $e')),
        data: (invoices) {
          if (invoices.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 64,
                    color: theme.colorScheme.outline,
                  ),
                  const SizedBox(height: AppDimensions.spacingM),
                  Text(
                    l10n.invoices_noInvoices,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(AppDimensions.paddingM),
            itemCount: invoices.length,
            itemBuilder: (context, index) {
              final invoice = invoices[index];
              return _buildInvoiceCard(context, invoice, theme, l10n);
            },
          );
        },
      ),
    );
  }

  Widget _buildInvoiceCard(
    BuildContext context,
    InvoiceEntity invoice,
    ThemeData theme,
    AppLocalizations l10n,
  ) {
    final dateFormat = DateFormat('yyyy/MM/dd - HH:mm');
    final isPaid = invoice.paymentStatus == 'paid';

    return Card(
      margin: const EdgeInsets.only(bottom: AppDimensions.spacingS),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isPaid ? Colors.green : Colors.orange,
          child: Icon(
            isPaid ? Icons.check : Icons.schedule,
            color: Colors.white,
          ),
        ),
        title: Text(
          '${l10n.invoices_invoiceNumber} ${invoice.invoiceNumber ?? invoice.id.substring(0, 8)}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(dateFormat.format(invoice.createdAt)),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${invoice.total.toStringAsFixed(2)} ج.م',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            Text(
              isPaid ? l10n.invoices_paid : l10n.invoices_unpaid,
              style: TextStyle(
                color: isPaid ? Colors.green : Colors.orange,
                fontSize: 12,
              ),
            ),
          ],
        ),
        onTap: () {
          // TODO: Show invoice details
        },
      ),
    );
  }
}
