/// Split Payment Section - Multiple payment methods.
/// Matches Electron POSv2.tsx split payment section.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/dimensions.dart';
import '../../../../core/localization/arb/app_localizations.dart';
import '../../domain/repositories/pos_repository.dart';

/// Payment split item
class PaymentSplit {
  final String id;
  final String methodId;
  final String methodName;
  final double amount;

  PaymentSplit({
    required this.id,
    required this.methodId,
    required this.methodName,
    required this.amount,
  });

  PaymentSplit copyWith({
    String? id,
    String? methodId,
    String? methodName,
    double? amount,
  }) {
    return PaymentSplit(
      id: id ?? this.id,
      methodId: methodId ?? this.methodId,
      methodName: methodName ?? this.methodName,
      amount: amount ?? this.amount,
    );
  }
}

/// Split Payment Section Widget
class SplitPaymentSection extends ConsumerStatefulWidget {
  final List<PaymentMethod> paymentMethods;
  final double totalAmount;
  final String currency;
  final ValueChanged<List<PaymentSplit>> onSplitsChanged;

  const SplitPaymentSection({
    super.key,
    required this.paymentMethods,
    required this.totalAmount,
    required this.currency,
    required this.onSplitsChanged,
  });

  @override
  ConsumerState<SplitPaymentSection> createState() =>
      _SplitPaymentSectionState();
}

class _SplitPaymentSectionState extends ConsumerState<SplitPaymentSection> {
  final List<PaymentSplit> _splits = [];
  int _splitCounter = 0;

  double get _totalPaid =>
      _splits.fold(0.0, (sum, split) => sum + split.amount);
  double get _remaining => widget.totalAmount - _totalPaid;

  @override
  void initState() {
    super.initState();
    // Add initial split with full amount
    if (widget.paymentMethods.isNotEmpty) {
      _addSplit();
    }
  }

  void _addSplit() {
    if (widget.paymentMethods.isEmpty) return;

    final defaultMethod = widget.paymentMethods.firstWhere(
      (m) => m.isDefault,
      orElse: () => widget.paymentMethods.first,
    );

    setState(() {
      _splits.add(
        PaymentSplit(
          id: 'split_${_splitCounter++}',
          methodId: defaultMethod.id,
          methodName: defaultMethod.name,
          amount: _remaining > 0 ? _remaining : 0,
        ),
      );
    });
    _notifyChanges();
  }

  void _removeSplit(String id) {
    setState(() {
      _splits.removeWhere((s) => s.id == id);
    });
    _notifyChanges();
  }

  void _updateSplitMethod(String id, PaymentMethod method) {
    setState(() {
      final index = _splits.indexWhere((s) => s.id == id);
      if (index != -1) {
        _splits[index] = _splits[index].copyWith(
          methodId: method.id,
          methodName: method.name,
        );
      }
    });
    _notifyChanges();
  }

  void _updateSplitAmount(String id, double amount) {
    setState(() {
      final index = _splits.indexWhere((s) => s.id == id);
      if (index != -1) {
        _splits[index] = _splits[index].copyWith(amount: amount);
      }
    });
    _notifyChanges();
  }

  void _notifyChanges() {
    widget.onSplitsChanged(_splits);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.pos_splitPayment,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton.icon(
              onPressed: _remaining > 0 ? _addSplit : null,
              icon: const Icon(Icons.add, size: 18),
              label: Text(l10n.pos_addPayment),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacingS),

        // Split Items
        ..._splits.map((split) => _buildSplitItem(split, l10n, theme)),

        // Total Summary
        const SizedBox(height: AppDimensions.spacingM),
        Container(
          padding: const EdgeInsets.all(AppDimensions.paddingS),
          decoration: BoxDecoration(
            color: _remaining <= 0
                ? Colors.green.withValues(alpha: 0.1)
                : Colors.orange.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(AppDimensions.radiusS),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _remaining <= 0 ? l10n.pos_fullyPaid : l10n.pos_remainingAmount,
                style: theme.textTheme.bodyMedium,
              ),
              Text(
                '${_remaining.abs().toStringAsFixed(2)} ${widget.currency}',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: _remaining <= 0 ? Colors.green : Colors.orange,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSplitItem(
    PaymentSplit split,
    AppLocalizations l10n,
    ThemeData theme,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.spacingS),
      padding: const EdgeInsets.all(AppDimensions.paddingS),
      decoration: BoxDecoration(
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.3),
        ),
        borderRadius: BorderRadius.circular(AppDimensions.radiusS),
      ),
      child: Row(
        children: [
          // Payment Method Dropdown
          Expanded(
            flex: 2,
            child: DropdownButtonFormField<String>(
              value: split.methodId,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                isDense: true,
              ),
              items: widget.paymentMethods.map((m) {
                IconData icon = Icons.money;
                if (m.type == 'visa') icon = Icons.credit_card;
                if (m.type == 'wallet') icon = Icons.account_balance_wallet;
                if (m.type == 'bank_transfer') icon = Icons.account_balance;

                return DropdownMenuItem(
                  value: m.id,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(icon, size: 16),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(m.name, overflow: TextOverflow.ellipsis),
                      ),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  final method = widget.paymentMethods.firstWhere(
                    (m) => m.id == value,
                  );
                  _updateSplitMethod(split.id, method);
                }
              },
            ),
          ),
          const SizedBox(width: AppDimensions.spacingS),

          // Amount Input
          Expanded(
            flex: 1,
            child: TextFormField(
              initialValue: split.amount.toStringAsFixed(2),
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                isDense: true,
                suffixText: widget.currency,
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                final amount = double.tryParse(value) ?? 0;
                _updateSplitAmount(split.id, amount);
              },
            ),
          ),

          // Remove Button
          if (_splits.length > 1)
            IconButton(
              icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
              onPressed: () => _removeSplit(split.id),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
        ],
      ),
    );
  }
}
