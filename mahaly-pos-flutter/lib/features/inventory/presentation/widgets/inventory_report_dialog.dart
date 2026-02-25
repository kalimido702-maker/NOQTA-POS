/// Inventory Report Dialog - Shows stock valuation and summary
/// Matches Electron Inventory.tsx inventory dialog

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/dimensions.dart';
import '../../../../core/localization/arb/app_localizations.dart';
import '../../domain/entities/product.dart';
import '../providers/product_provider.dart';

class InventoryReportDialog extends ConsumerWidget {
  const InventoryReportDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final productsAsync = ref.watch(activeProductsProvider);

    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600, maxHeight: 600),
        child: Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                const Icon(Icons.calculate),
                const SizedBox(width: AppDimensions.spacingS),
                Text(l10n.inventory_stockReport),
              ],
            ),
          ),
          body: productsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('خطأ: $e')),
            data: (products) => _buildContent(context, l10n, theme, products),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingM),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('إغلاق'),
                ),
                const SizedBox(width: AppDimensions.spacingM),
                FilledButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.general_comingSoon)),
                    );
                  },
                  icon: const Icon(Icons.download, size: 18),
                  label: const Text('تصدير المنتجات'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    AppLocalizations l10n,
    ThemeData theme,
    List<ProductWithDetails> products,
  ) {
    // Calculate stats
    int itemsCount = products.length;
    double totalCost = 0;
    double totalValue = 0;
    int outOfStock = 0;
    int lowStock = 0;

    for (final p in products) {
      final stock = p.currentStock;
      totalCost += (p.product.costPrice) * stock;
      totalValue += (p.product.salePrice) * stock;

      if (stock == 0) {
        outOfStock++;
      } else if (stock <= p.product.minStock) {
        lowStock++;
      }
    }

    final expectedProfit = totalValue - totalCost;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats Grid (2x2)
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'عدد المنتجات',
                  '$itemsCount',
                  Icons.inventory,
                  theme.colorScheme.primary,
                  theme,
                ),
              ),
              const SizedBox(width: AppDimensions.spacingM),
              Expanded(
                child: _buildStatCard(
                  'قيمة التكلفة',
                  '${totalCost.toStringAsFixed(2)} ج.م',
                  Icons.money_off,
                  Colors.orange,
                  theme,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingM),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'قيمة البيع المتوقعة',
                  '${totalValue.toStringAsFixed(2)} ج.م',
                  Icons.attach_money,
                  Colors.green,
                  theme,
                ),
              ),
              const SizedBox(width: AppDimensions.spacingM),
              Expanded(
                child: _buildStatCard(
                  'الربح المتوقع',
                  '${expectedProfit.toStringAsFixed(2)} ج.م',
                  Icons.trending_up,
                  Colors.blue,
                  theme,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingL),

          // Stock Status Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'حالة المخزون',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.spacingM),
                  _buildStatusRow('منتجات نفذت', outOfStock, Colors.red, theme),
                  const SizedBox(height: AppDimensions.spacingS),
                  _buildStatusRow(
                    'منتجات قليلة',
                    lowStock,
                    Colors.orange,
                    theme,
                  ),
                  const SizedBox(height: AppDimensions.spacingS),
                  _buildStatusRow(
                    'منتجات متوفرة',
                    itemsCount - outOfStock - lowStock,
                    Colors.green,
                    theme,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.spacingL),

          // Info Note
          Container(
            padding: const EdgeInsets.all(AppDimensions.paddingM),
            decoration: BoxDecoration(
              color: Colors.blue.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              border: Border.all(color: Colors.blue.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                const Icon(Icons.info, color: Colors.blue, size: 20),
                const SizedBox(width: AppDimensions.spacingS),
                Expanded(
                  child: Text(
                    '💡 هذا الجرد يعتمد على أسعار التكلفة المسجلة. تأكد من تحديث أسعار التكلفة بشكل دوري للحصول على بيانات دقيقة.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.blue.shade900,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String label,
    String value,
    IconData icon,
    Color color,
    ThemeData theme,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(width: AppDimensions.spacingS),
                Text(
                  label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.outline,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacingS),
            Text(
              value,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusRow(
    String label,
    int count,
    Color color,
    ThemeData theme,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            '$count',
            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
