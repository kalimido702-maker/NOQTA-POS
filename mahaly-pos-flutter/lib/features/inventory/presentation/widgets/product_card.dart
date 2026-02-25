/// ==================== Product Card Widget ====================
/// Display product in grid view.

import 'package:flutter/material.dart';

import '../../../../core/core.dart';
import '../../../../core/localization/arb/app_localizations.dart';
import '../../domain/entities/product.dart';

class ProductCard extends StatelessWidget {
  final ProductWithDetails productWithDetails;
  final VoidCallback? onTap;

  const ProductCard({super.key, required this.productWithDetails, this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final product = productWithDetails.product;
    final stock = productWithDetails.currentStock;
    final isLowStock = product.trackStock && stock <= product.minStock;
    final isOutOfStock = product.trackStock && stock <= 0;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Product image
            Expanded(
              flex: 3,
              child: Container(
                color: context.colorScheme.surfaceContainerHighest,
                child: product.image != null && product.image!.isNotEmpty
                    ? Image.network(
                        product.image!,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            _buildPlaceholderIcon(context),
                      )
                    : _buildPlaceholderIcon(context),
              ),
            ),

            // Product info
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.paddingS),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product name
                    Text(
                      product.name,
                      style: context.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),

                    // Price
                    Text(
                      '${product.salePrice.toStringAsFixed(2)} ج.م',
                      style: context.textTheme.bodyLarge?.copyWith(
                        color: context.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    // Stock status
                    if (product.trackStock) ...[
                      const SizedBox(height: AppDimensions.spacingXS),
                      Row(
                        children: [
                          Icon(
                            isOutOfStock
                                ? Icons.warning
                                : isLowStock
                                ? Icons.warning_amber
                                : Icons.inventory_2,
                            size: 14,
                            color: isOutOfStock
                                ? AppColors.error
                                : isLowStock
                                ? AppColors.warning
                                : AppColors.success,
                          ),
                          const SizedBox(width: AppDimensions.spacingXS),
                          Text(
                            isOutOfStock
                                ? l10n.products_outOfStock
                                : isLowStock
                                ? l10n.products_lowStock
                                : '${stock.toStringAsFixed(0)} ${l10n.products_stock}',
                            style: context.textTheme.labelSmall?.copyWith(
                              color: isOutOfStock
                                  ? AppColors.error
                                  : isLowStock
                                  ? AppColors.warning
                                  : context.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholderIcon(BuildContext context) {
    return Center(
      child: Icon(
        Icons.inventory_2_outlined,
        size: 48,
        color: context.colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
      ),
    );
  }
}
