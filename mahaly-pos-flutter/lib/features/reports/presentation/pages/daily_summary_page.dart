/// Daily Summary Page - Today's sales summary.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/dimensions.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/localization/arb/app_localizations.dart';

/// Today's Invoices Provider
final todayInvoicesProvider = FutureProvider<List<InvoiceEntity>>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  final today = DateTime.now();
  final startOfDay = DateTime(today.year, today.month, today.day);
  final endOfDay = startOfDay.add(const Duration(days: 1));

  return db.invoicesDao.getInvoicesByDateRange(startOfDay, endOfDay);
});

class DailySummaryPage extends ConsumerWidget {
  const DailySummaryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final invoicesAsync = ref.watch(todayInvoicesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.reports_dailySummary),
        actions: [
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: () {
              // TODO: Print daily summary
            },
          ),
        ],
      ),
      body: invoicesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('خطأ: $e')),
        data: (invoices) {
          // Calculate stats
          final totalSales = invoices.fold(0.0, (sum, inv) => sum + inv.total);
          final totalPaid = invoices.fold(
            0.0,
            (sum, inv) => sum + inv.paidAmount,
          );
          final totalCredit = totalSales - totalPaid;
          final invoiceCount = invoices.length;
          final cashCount = invoices
              .where((i) => i.paymentStatus == 'paid')
              .length;
          final creditCount = invoices
              .where((i) => i.paymentStatus != 'paid')
              .length;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.paddingM),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Date Header
                Text(
                  DateFormat('EEEE، yyyy/MM/dd', 'ar').format(DateTime.now()),
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppDimensions.spacingL),

                // Summary Cards
                Row(
                  children: [
                    Expanded(
                      child: _buildSummaryCard(
                        l10n.reports_totalSales,
                        '${totalSales.toStringAsFixed(2)} ج.م',
                        Icons.attach_money,
                        Colors.green,
                        theme,
                      ),
                    ),
                    const SizedBox(width: AppDimensions.spacingM),
                    Expanded(
                      child: _buildSummaryCard(
                        l10n.reports_invoiceCount,
                        '$invoiceCount',
                        Icons.receipt,
                        Colors.blue,
                        theme,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.spacingM),
                Row(
                  children: [
                    Expanded(
                      child: _buildSummaryCard(
                        l10n.reports_cashSales,
                        '${totalPaid.toStringAsFixed(2)} ج.م',
                        Icons.payments,
                        Colors.teal,
                        theme,
                      ),
                    ),
                    const SizedBox(width: AppDimensions.spacingM),
                    Expanded(
                      child: _buildSummaryCard(
                        l10n.reports_creditSales,
                        '${totalCredit.toStringAsFixed(2)} ج.م',
                        Icons.credit_card,
                        Colors.orange,
                        theme,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.spacingL),

                // Payment Type Breakdown
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppDimensions.paddingM),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.reports_paymentBreakdown,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: AppDimensions.spacingM),
                        _buildBreakdownRow(
                          l10n.reports_cashInvoices,
                          '$cashCount',
                          theme,
                        ),
                        _buildBreakdownRow(
                          l10n.reports_creditInvoices,
                          '$creditCount',
                          theme,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppDimensions.spacingL),

                // Recent Invoices
                Text(
                  l10n.reports_recentInvoices,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacingS),
                ...invoices
                    .take(5)
                    .map((inv) => _buildInvoiceItem(inv, theme, l10n)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSummaryCard(
    String title,
    String value,
    IconData icon,
    Color color,
    ThemeData theme,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingM),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: AppDimensions.spacingS),
            Text(
              value,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              title,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBreakdownRow(String label, String value, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildInvoiceItem(
    InvoiceEntity inv,
    ThemeData theme,
    AppLocalizations l10n,
  ) {
    final dateFormat = DateFormat('HH:mm');
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: inv.paymentStatus == 'paid'
            ? Colors.green
            : Colors.orange,
        child: Icon(
          inv.paymentStatus == 'paid' ? Icons.check : Icons.schedule,
          color: Colors.white,
          size: 20,
        ),
      ),
      title: Text('#${inv.invoiceNumber ?? inv.id.substring(0, 8)}'),
      subtitle: Text(dateFormat.format(inv.createdAt)),
      trailing: Text(
        '${inv.total.toStringAsFixed(2)} ج.م',
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
