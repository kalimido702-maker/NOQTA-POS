/// Sales Report Page - Detailed sales analysis.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/dimensions.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/localization/arb/app_localizations.dart';

class SalesReportPage extends ConsumerStatefulWidget {
  const SalesReportPage({super.key});

  @override
  ConsumerState<SalesReportPage> createState() => _SalesReportPageState();
}

class _SalesReportPageState extends ConsumerState<SalesReportPage> {
  DateTime _startDate = DateTime.now().subtract(const Duration(days: 7));
  DateTime _endDate = DateTime.now();
  List<InvoiceEntity> _invoices = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    try {
      final db = ref.read(appDatabaseProvider);
      final invoices = await db.invoicesDao.getInvoicesByDateRange(
        _startDate,
        _endDate.add(const Duration(days: 1)),
      );
      setState(() => _invoices = invoices);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final dateFormat = DateFormat('yyyy/MM/dd');

    // Calculate stats
    final totalSales = _invoices.fold(0.0, (sum, inv) => sum + inv.total);
    final averageSale = _invoices.isEmpty ? 0.0 : totalSales / _invoices.length;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.reports_salesReport)),
      body: Column(
        children: [
          // Date Range Picker
          Container(
            padding: const EdgeInsets.all(AppDimensions.paddingM),
            color: theme.colorScheme.surfaceContainerHighest,
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _selectDate(context, true),
                    icon: const Icon(Icons.calendar_today),
                    label: Text(dateFormat.format(_startDate)),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Text('→'),
                ),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _selectDate(context, false),
                    icon: const Icon(Icons.calendar_today),
                    label: Text(dateFormat.format(_endDate)),
                  ),
                ),
                const SizedBox(width: AppDimensions.spacingS),
                FilledButton(
                  onPressed: _loadData,
                  child: Text(l10n.general_search),
                ),
              ],
            ),
          ),

          // Loading or Content
          if (_isLoading)
            const Expanded(child: Center(child: CircularProgressIndicator()))
          else
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppDimensions.paddingM),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Summary Cards
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            l10n.reports_totalSales,
                            '${totalSales.toStringAsFixed(2)} ج.م',
                            Colors.green,
                            theme,
                          ),
                        ),
                        const SizedBox(width: AppDimensions.spacingM),
                        Expanded(
                          child: _buildStatCard(
                            l10n.reports_invoiceCount,
                            '${_invoices.length}',
                            Colors.blue,
                            theme,
                          ),
                        ),
                        const SizedBox(width: AppDimensions.spacingM),
                        Expanded(
                          child: _buildStatCard(
                            l10n.reports_averageSale,
                            '${averageSale.toStringAsFixed(2)} ج.م',
                            Colors.purple,
                            theme,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.spacingL),

                    // Invoices Table
                    Text(
                      l10n.reports_invoicesList,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spacingS),
                    Card(
                      child: DataTable(
                        columns: [
                          DataColumn(label: Text(l10n.invoices_invoiceNumber)),
                          DataColumn(label: Text(l10n.reports_date)),
                          DataColumn(label: Text(l10n.reports_total)),
                          DataColumn(label: Text(l10n.reports_status)),
                        ],
                        rows: _invoices.map((inv) {
                          return DataRow(
                            cells: [
                              DataCell(
                                Text(
                                  '#${inv.invoiceNumber ?? inv.id.substring(0, 8)}',
                                ),
                              ),
                              DataCell(
                                Text(
                                  DateFormat(
                                    'MM/dd HH:mm',
                                  ).format(inv.createdAt),
                                ),
                              ),
                              DataCell(Text('${inv.total.toStringAsFixed(2)}')),
                              DataCell(
                                Chip(
                                  label: Text(
                                    inv.paymentStatus == 'paid'
                                        ? l10n.invoices_paid
                                        : l10n.invoices_unpaid,
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                  backgroundColor: inv.paymentStatus == 'paid'
                                      ? Colors.green
                                      : Colors.orange,
                                  padding: EdgeInsets.zero,
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    Color color,
    ThemeData theme,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingM),
        child: Column(
          children: [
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

  Future<void> _selectDate(BuildContext context, bool isStart) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isStart ? _startDate : _endDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _startDate = picked;
        } else {
          _endDate = picked;
        }
      });
    }
  }
}
