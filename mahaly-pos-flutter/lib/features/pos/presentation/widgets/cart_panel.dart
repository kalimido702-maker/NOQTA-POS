/// Cart Panel Widget - Shopping cart sidebar.
/// Matches Electron Cart.tsx.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/dimensions.dart';
import '../../../../core/localization/arb/app_localizations.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/usecases/calculate_totals_usecase.dart';
import '../providers/cart_state.dart';
import 'cart_item_tile.dart';

class CartPanel extends ConsumerWidget {
  final String currency;
  final double taxRate;
  final VoidCallback onCheckout;

  const CartPanel({
    super.key,
    required this.currency,
    required this.taxRate,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartState = ref.watch(cartStateProvider);
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    // Calculate totals
    final calculator = CalculateTotalsUseCase();
    final totals = calculator(
      items: cartState.items,
      taxRate: taxRate,
      discountPercent: cartState.discountPercent,
      discountAmount: cartState.discountAmount,
      includeTax: cartState.includeTax,
    );

    return Card(
      child: Column(
        children: [
          // Header
          _buildHeader(context, l10n, totals.itemCount),

          // Cart Items
          Expanded(
            child: cartState.isEmpty
                ? _buildEmptyState(l10n, theme)
                : _buildItemsList(ref, cartState.items),
          ),

          // Totals & Checkout
          if (!cartState.isEmpty) _buildFooter(context, ref, l10n, totals),
        ],
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    AppLocalizations l10n,
    int itemCount,
  ) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusM),
        ),
      ),
      child: Row(
        children: [
          Icon(Icons.shopping_cart, color: theme.colorScheme.onPrimary),
          const SizedBox(width: AppDimensions.spacingS),
          Text(
            l10n.pos_cart,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingS,
              vertical: AppDimensions.paddingXS,
            ),
            decoration: BoxDecoration(
              color: theme.colorScheme.onPrimary.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(AppDimensions.radiusL),
            ),
            child: Text(
              l10n.pos_itemCount(itemCount),
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(AppLocalizations l10n, ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 64,
            color: theme.colorScheme.outline.withValues(alpha: 0.3),
          ),
          const SizedBox(height: AppDimensions.spacingM),
          Text(
            l10n.pos_emptyCart,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.outline,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingS),
          Text(
            l10n.pos_addProducts,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.outline,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemsList(WidgetRef ref, List<CartItem> items) {
    return ListView.separated(
      padding: const EdgeInsets.all(AppDimensions.paddingS),
      itemCount: items.length,
      separatorBuilder: (_, __) =>
          const SizedBox(height: AppDimensions.spacingS),
      itemBuilder: (context, index) {
        final item = items[index];
        return CartItemTile(
          item: item,
          currency: currency,
          onIncrement: () =>
              ref.read(cartStateProvider.notifier).incrementQuantity(item.id),
          onDecrement: () =>
              ref.read(cartStateProvider.notifier).decrementQuantity(item.id),
          onRemove: () =>
              ref.read(cartStateProvider.notifier).removeItem(item.id),
        );
      },
    );
  }

  Widget _buildFooter(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    CartTotals totals,
  ) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        border: Border(
          top: BorderSide(
            color: theme.colorScheme.outline.withValues(alpha: 0.2),
          ),
        ),
      ),
      child: Column(
        children: [
          // Subtotal
          _buildTotalRow(l10n.pos_subtotal, totals.subtotal, theme),
          const SizedBox(height: AppDimensions.spacingXS),

          // Tax
          _buildTotalRow(
            l10n.pos_tax(taxRate.toStringAsFixed(0)),
            totals.taxAmount,
            theme,
          ),

          // Discount (if any)
          if (totals.discountAmount > 0) ...[
            const SizedBox(height: AppDimensions.spacingXS),
            _buildTotalRow(
              l10n.pos_discount,
              -totals.discountAmount,
              theme,
              isNegative: true,
            ),
          ],

          const Divider(height: AppDimensions.spacingM),

          // Total
          _buildTotalRow(l10n.pos_total, totals.total, theme, isTotal: true),

          const SizedBox(height: AppDimensions.spacingM),

          // Checkout Button
          FilledButton.icon(
            onPressed: onCheckout,
            icon: const Icon(Icons.credit_card),
            label: Text(l10n.pos_checkout),
            style: FilledButton.styleFrom(
              minimumSize: const Size(double.infinity, 48),
            ),
          ),

          const SizedBox(height: AppDimensions.spacingS),

          // Clear Cart Button
          OutlinedButton.icon(
            onPressed: () => _confirmClearCart(context, ref, l10n),
            icon: const Icon(Icons.delete_outline),
            label: Text(l10n.pos_clearCart),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 40),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalRow(
    String label,
    double amount,
    ThemeData theme, {
    bool isTotal = false,
    bool isNegative = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isTotal
              ? theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                )
              : theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.outline,
                ),
        ),
        Text(
          '${isNegative ? '-' : ''}${amount.abs().toStringAsFixed(2)} $currency',
          style: isTotal
              ? theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                )
              : theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: isNegative ? Colors.green : null,
                ),
        ),
      ],
    );
  }

  void _confirmClearCart(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.pos_clearCart),
        content: Text(l10n.pos_confirmClear),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.general_cancel),
          ),
          FilledButton(
            onPressed: () {
              ref.read(cartStateProvider.notifier).clearCart();
              Navigator.pop(context);
            },
            child: Text(l10n.general_confirm),
          ),
        ],
      ),
    );
  }
}
