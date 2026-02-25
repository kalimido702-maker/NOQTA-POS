/// Reports Page - Main reports navigation.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/dimensions.dart';
import '../../../../core/localization/arb/app_localizations.dart';
import 'daily_summary_page.dart';
import 'sales_report_page.dart';

class ReportsPage extends ConsumerWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.nav_reports)),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.paddingM),
        children: [
          // Daily Summary
          _buildReportCard(
            context,
            icon: Icons.today,
            title: l10n.reports_dailySummary,
            description: l10n.reports_dailySummaryDesc,
            color: Colors.blue,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const DailySummaryPage()),
            ),
          ),

          // Sales Report
          _buildReportCard(
            context,
            icon: Icons.trending_up,
            title: l10n.reports_salesReport,
            description: l10n.reports_salesReportDesc,
            color: Colors.green,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SalesReportPage()),
            ),
          ),

          // Products Report
          _buildReportCard(
            context,
            icon: Icons.inventory,
            title: l10n.reports_productsReport,
            description: l10n.reports_productsReportDesc,
            color: Colors.orange,
            onTap: () {
              // TODO: Products report
            },
          ),

          // Customers Report
          _buildReportCard(
            context,
            icon: Icons.people,
            title: l10n.reports_customersReport,
            description: l10n.reports_customersReportDesc,
            color: Colors.purple,
            onTap: () {
              // TODO: Customers report
            },
          ),
        ],
      ),
    );
  }

  Widget _buildReportCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
    required Color color,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: AppDimensions.spacingM),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingL),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(width: AppDimensions.spacingM),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.outline,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: theme.colorScheme.outline),
            ],
          ),
        ),
      ),
    );
  }
}
