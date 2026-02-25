/// Unit Selection Dialog - Select product unit.
/// Matches Electron POSv2.tsx unit selection.

import 'package:flutter/material.dart';

import '../../../../core/constants/dimensions.dart';
import '../../../../core/localization/arb/app_localizations.dart';
import '../../domain/entities/pos_product.dart';

/// Product unit option
class ProductUnit {
  final String id;
  final String name;
  final double price;
  final double conversionFactor;
  final String? barcode;

  const ProductUnit({
    required this.id,
    required this.name,
    required this.price,
    required this.conversionFactor,
    this.barcode,
  });
}

/// Unit Selection Dialog
class UnitSelectionDialog extends StatelessWidget {
  final POSProduct product;
  final List<ProductUnit> units;
  final String currency;

  const UnitSelectionDialog({
    super.key,
    required this.product,
    required this.units,
    required this.currency,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Dialog(
      child: Container(
        width: 400,
        padding: const EdgeInsets.all(AppDimensions.paddingL),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Row(
              children: [
                Icon(Icons.straighten, color: theme.colorScheme.primary),
                const SizedBox(width: AppDimensions.spacingS),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.pos_selectUnit,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        product.nameAr,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.outline,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacingL),

            // Units List
            ...units.map(
              (unit) => _buildUnitOption(context, unit, l10n, theme),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUnitOption(
    BuildContext context,
    ProductUnit unit,
    AppLocalizations l10n,
    ThemeData theme,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppDimensions.spacingS),
      child: InkWell(
        onTap: () => Navigator.pop(context, unit),
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingM),
          child: Row(
            children: [
              // Unit Icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                ),
                child: Center(
                  child: Text(
                    unit.name.isNotEmpty ? unit.name[0] : '?',
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: theme.colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppDimensions.spacingM),

              // Unit Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      unit.name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (unit.conversionFactor > 1)
                      Text(
                        '${l10n.pos_conversionRate}: ${unit.conversionFactor.toStringAsFixed(0)} قطعة',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.outline,
                        ),
                      ),
                  ],
                ),
              ),

              // Price
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${unit.price.toStringAsFixed(2)} $currency',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  Text(
                    l10n.pos_unitPrice,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
