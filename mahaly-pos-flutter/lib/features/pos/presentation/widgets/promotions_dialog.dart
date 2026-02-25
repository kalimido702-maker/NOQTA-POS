/// Promotions Dialog - View and apply promotions.
/// Matches Electron POSv2.tsx promotions section.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/dimensions.dart';
import '../../../../core/localization/arb/app_localizations.dart';

/// Promotion model
class Promotion {
  final String id;
  final String name;
  final String? description;
  final String type; // percentage, fixed
  final double value;
  final DateTime? startDate;
  final DateTime? endDate;
  final bool isActive;

  const Promotion({
    required this.id,
    required this.name,
    this.description,
    required this.type,
    required this.value,
    this.startDate,
    this.endDate,
    this.isActive = true,
  });
}

/// Promotions Dialog
class PromotionsDialog extends ConsumerWidget {
  final List<Promotion> promotions;
  final String currency;

  const PromotionsDialog({
    super.key,
    required this.promotions,
    required this.currency,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Dialog(
      child: Container(
        width: 450,
        constraints: const BoxConstraints(maxHeight: 500),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(AppDimensions.paddingM),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppDimensions.radiusM),
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.local_offer, color: theme.colorScheme.onPrimary),
                  const SizedBox(width: AppDimensions.spacingS),
                  Text(
                    l10n.pos_promotions,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: theme.colorScheme.onPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: Icon(Icons.close, color: theme.colorScheme.onPrimary),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),

            // Promotions List
            Flexible(
              child: promotions.isEmpty
                  ? _buildEmptyState(l10n, theme)
                  : ListView.builder(
                      shrinkWrap: true,
                      padding: const EdgeInsets.all(AppDimensions.paddingM),
                      itemCount: promotions.length,
                      itemBuilder: (context, index) {
                        return _buildPromotionCard(
                          context,
                          promotions[index],
                          l10n,
                          theme,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(AppLocalizations l10n, ThemeData theme) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingXL),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.local_offer_outlined,
              size: 64,
              color: theme.colorScheme.outline.withValues(alpha: 0.5),
            ),
            const SizedBox(height: AppDimensions.spacingM),
            Text(
              l10n.pos_noPromotions,
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPromotionCard(
    BuildContext context,
    Promotion promo,
    AppLocalizations l10n,
    ThemeData theme,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppDimensions.spacingS),
      child: InkWell(
        onTap: () => Navigator.pop(context, promo),
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingM),
          child: Row(
            children: [
              // Promotion Icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                ),
                child: const Center(
                  child: Icon(Icons.local_offer, color: Colors.green),
                ),
              ),
              const SizedBox(width: AppDimensions.spacingM),

              // Promotion Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      promo.name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (promo.description != null)
                      Text(
                        promo.description!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.outline,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),

              // Discount Value
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingS,
                  vertical: AppDimensions.paddingXS,
                ),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                ),
                child: Text(
                  promo.type == 'percentage'
                      ? '${promo.value.toStringAsFixed(0)}%'
                      : '${promo.value.toStringAsFixed(0)} $currency',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
