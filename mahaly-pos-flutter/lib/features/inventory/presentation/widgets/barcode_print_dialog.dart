/// Barcode Print Dialog - Select products and quantities for barcode printing
/// Matches Electron Inventory.tsx barcode print dialog

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/dimensions.dart';
import '../../../../core/localization/arb/app_localizations.dart';
import '../../domain/entities/product.dart';
import '../providers/product_provider.dart';

class BarcodePrintDialog extends ConsumerStatefulWidget {
  const BarcodePrintDialog({super.key});

  @override
  ConsumerState<BarcodePrintDialog> createState() => _BarcodePrintDialogState();
}

class _BarcodePrintDialogState extends ConsumerState<BarcodePrintDialog> {
  // Track selected products and their quantities
  Map<String, int> _selectedQuantities = {};
  bool _showPriceOnBarcode = true;
  bool _selectAll = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final productsAsync = ref.watch(activeProductsProvider);

    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700, maxHeight: 700),
        child: Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                const Icon(Icons.print),
                const SizedBox(width: AppDimensions.spacingS),
                Text(l10n.inventory_printBarcode),
              ],
            ),
            actions: [
              // Select All Checkbox
              Row(
                children: [
                  const Text('تحديد الكل'),
                  Checkbox(
                    value: _selectAll,
                    onChanged: (v) {
                      setState(() {
                        _selectAll = v ?? false;
                        if (_selectAll) {
                          final products = productsAsync.valueOrNull ?? [];
                          for (final p in products) {
                            if (p.product.barcode != null &&
                                p.product.barcode!.isNotEmpty) {
                              _selectedQuantities[p.product.id] =
                                  _selectedQuantities[p.product.id] ?? 1;
                            }
                          }
                        } else {
                          _selectedQuantities.clear();
                        }
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(width: AppDimensions.spacingM),
            ],
          ),
          body: Column(
            children: [
              // Options Bar
              Container(
                padding: const EdgeInsets.all(AppDimensions.paddingM),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  border: Border(bottom: BorderSide(color: theme.dividerColor)),
                ),
                child: Row(
                  children: [
                    // Show price checkbox
                    Row(
                      children: [
                        Checkbox(
                          value: _showPriceOnBarcode,
                          onChanged: (v) =>
                              setState(() => _showPriceOnBarcode = v ?? true),
                        ),
                        const Text('إظهار السعر'),
                      ],
                    ),
                    const Spacer(),
                    // Selected count
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        'محدد: ${_selectedQuantities.length} منتج',
                        style: TextStyle(
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Products List
              Expanded(
                child: productsAsync.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (e, _) => Center(child: Text('خطأ: $e')),
                  data: (products) => _buildProductList(products, theme),
                ),
              ),
            ],
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingM),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(l10n.general_cancel),
                ),
                const SizedBox(width: AppDimensions.spacingM),
                FilledButton.icon(
                  onPressed: _selectedQuantities.isEmpty
                      ? null
                      : _printBarcodes,
                  icon: const Icon(Icons.print, size: 18),
                  label: Text('طباعة (${_getTotalLabels()} ملصق)'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductList(List<ProductWithDetails> products, ThemeData theme) {
    // Filter only products with barcode
    final productsWithBarcode = products
        .where(
          (p) => p.product.barcode != null && p.product.barcode!.isNotEmpty,
        )
        .toList();

    if (productsWithBarcode.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.qr_code_2, size: 64, color: theme.colorScheme.outline),
            const SizedBox(height: AppDimensions.spacingM),
            Text(
              'لا توجد منتجات بباركود',
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'أضف باركود للمنتجات من صفحة تعديل المنتج',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.paddingS),
      itemCount: productsWithBarcode.length,
      itemBuilder: (context, index) {
        final p = productsWithBarcode[index];
        final isSelected = _selectedQuantities.containsKey(p.product.id);
        final quantity = _selectedQuantities[p.product.id] ?? 1;

        return Card(
          margin: const EdgeInsets.only(bottom: AppDimensions.spacingS),
          color: isSelected
              ? theme.colorScheme.primaryContainer.withValues(alpha: 0.3)
              : null,
          child: ListTile(
            leading: Checkbox(
              value: isSelected,
              onChanged: (v) {
                setState(() {
                  if (v == true) {
                    _selectedQuantities[p.product.id] = 1;
                  } else {
                    _selectedQuantities.remove(p.product.id);
                  }
                });
              },
            ),
            title: Text(p.product.name),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'باركود: ${p.product.barcode}',
                  style: TextStyle(
                    fontFamily: 'monospace',
                    color: theme.colorScheme.primary,
                  ),
                ),
                Text('السعر: ${p.product.salePrice.toStringAsFixed(2)} ج.م'),
              ],
            ),
            trailing: isSelected
                ? SizedBox(
                    width: 120,
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline),
                          onPressed: quantity > 1
                              ? () {
                                  setState(() {
                                    _selectedQuantities[p.product.id] =
                                        quantity - 1;
                                  });
                                }
                              : null,
                        ),
                        Text(
                          '$quantity',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add_circle_outline),
                          onPressed: () {
                            setState(() {
                              _selectedQuantities[p.product.id] = quantity + 1;
                            });
                          },
                        ),
                      ],
                    ),
                  )
                : null,
          ),
        );
      },
    );
  }

  int _getTotalLabels() {
    int total = 0;
    for (final qty in _selectedQuantities.values) {
      total += qty;
    }
    return total;
  }

  void _printBarcodes() {
    // TODO: Implement actual barcode printing
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تم تجهيز ${_getTotalLabels()} ملصق للطباعة'),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.pop(context);
  }
}
