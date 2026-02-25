/// Pending Orders Strip - Shows suspended orders.
/// Matches Electron POSv2.tsx pending orders section.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/dimensions.dart';
import '../../../../core/localization/arb/app_localizations.dart';
import '../../domain/entities/pending_order.dart';
import '../providers/cart_state.dart';

/// Pending Orders Strip Widget
class PendingOrdersStrip extends ConsumerWidget {
  const PendingOrdersStrip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final cartState = ref.watch(cartStateProvider);
    final pendingOrders = cartState.pendingOrders;

    if (pendingOrders.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        border: Border(
          bottom: BorderSide(
            color: theme.colorScheme.outline.withValues(alpha: 0.2),
          ),
        ),
      ),
      child: Row(
        children: [
          // Label
          Icon(Icons.pause_circle_outlined, color: theme.colorScheme.primary),
          const SizedBox(width: AppDimensions.spacingS),
          Text(
            l10n.pos_pendingOrders,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: AppDimensions.spacingM),

          // Pending Orders List
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: pendingOrders.length,
              itemBuilder: (context, index) {
                final order = pendingOrders[index];
                return _buildOrderChip(context, ref, order, l10n, theme);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderChip(
    BuildContext context,
    WidgetRef ref,
    PendingOrder order,
    AppLocalizations l10n,
    ThemeData theme,
  ) {
    return Container(
      margin: const EdgeInsets.only(right: AppDimensions.spacingS),
      child: Chip(
        avatar: CircleAvatar(
          backgroundColor: theme.colorScheme.primary,
          child: Text(
            '${order.items.length}',
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ),
        label: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              order.customerName ?? l10n.pos_cashCustomer,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
            Text(
              '${order.subtotal.toStringAsFixed(2)}',
              style: TextStyle(fontSize: 10, color: theme.colorScheme.outline),
            ),
          ],
        ),
        deleteIcon: const Icon(Icons.close, size: 18),
        onDeleted: () => _showDeleteConfirmation(context, ref, order, l10n),
        backgroundColor: theme.colorScheme.surfaceContainerHigh,
      ),
    );
  }

  void _showDeleteConfirmation(
    BuildContext context,
    WidgetRef ref,
    PendingOrder order,
    AppLocalizations l10n,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.pos_deletePendingOrder),
        content: Text(l10n.pos_confirmClear),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.general_cancel),
          ),
          TextButton(
            onPressed: () {
              ref.read(cartStateProvider.notifier).deletePendingOrder(order.id);
              Navigator.pop(ctx);
            },
            child: Text(l10n.general_delete),
          ),
          FilledButton(
            onPressed: () {
              ref.read(cartStateProvider.notifier).resumeOrder(order);
              Navigator.pop(ctx);
            },
            child: Text(l10n.pos_resumePendingOrder),
          ),
        ],
      ),
    );
  }
}
