/// Checkout Dialog - Payment and invoice completion.
/// Matches Electron POSv2.tsx checkout section.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/dimensions.dart';
import '../../../../core/localization/arb/app_localizations.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../data/services/pos_service.dart';
import '../../domain/repositories/pos_repository.dart';
import '../../domain/usecases/calculate_totals_usecase.dart';
import '../providers/cart_state.dart';
import '../providers/pos_data_provider.dart';
import 'add_customer_dialog.dart';

/// Checkout Dialog
class CheckoutDialog extends ConsumerStatefulWidget {
  final String currency;
  final double taxRate;

  const CheckoutDialog({
    super.key,
    required this.currency,
    required this.taxRate,
  });

  @override
  ConsumerState<CheckoutDialog> createState() => _CheckoutDialogState();
}

class _CheckoutDialogState extends ConsumerState<CheckoutDialog>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _paidController = TextEditingController();
  final _discountPercentController = TextEditingController();
  final _discountAmountController = TextEditingController();

  String _paymentType = 'cash';
  String? _selectedCustomerId;
  String? _selectedPaymentMethodId;
  bool _includeTax = true;
  int _installmentMonths = 3;
  double _downPayment = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {
          _paymentType = [
            'cash',
            'credit',
            'installment',
          ][_tabController.index];
        });
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _paidController.dispose();
    _discountPercentController.dispose();
    _discountAmountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final cartState = ref.watch(cartStateProvider);
    final posData = ref.watch(posDataProvider);

    // Calculate totals
    final discountPercent =
        double.tryParse(_discountPercentController.text) ?? 0;
    final discountAmount = double.tryParse(_discountAmountController.text) ?? 0;

    final calculator = CalculateTotalsUseCase();
    final totals = calculator(
      items: cartState.items,
      taxRate: widget.taxRate,
      discountPercent: discountPercent,
      discountAmount: discountAmount,
      includeTax: _includeTax,
    );

    final paidAmount = double.tryParse(_paidController.text) ?? 0;
    final change = paidAmount - totals.total;

    return Dialog(
      child: Container(
        width: 500,
        constraints: const BoxConstraints(maxHeight: 700),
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
                  Icon(
                    Icons.shopping_cart_checkout,
                    color: theme.colorScheme.onPrimary,
                  ),
                  const SizedBox(width: AppDimensions.spacingS),
                  Text(
                    l10n.pos_checkout,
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

            // Content
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppDimensions.paddingM),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Payment Type Tabs
                    _buildPaymentTypeTabs(l10n, theme),
                    const SizedBox(height: AppDimensions.spacingM),

                    // Customer Selection (for credit/installment)
                    if (_paymentType != 'cash')
                      _buildCustomerSelection(l10n, posData.customers),

                    // Payment Method Selection
                    _buildPaymentMethodSelection(l10n, posData.paymentMethods),
                    const SizedBox(height: AppDimensions.spacingM),

                    // Discount Section
                    _buildDiscountSection(l10n),
                    const SizedBox(height: AppDimensions.spacingM),

                    // Tax Toggle
                    _buildTaxToggle(l10n, theme),
                    const SizedBox(height: AppDimensions.spacingM),

                    // Installment Options
                    if (_paymentType == 'installment')
                      _buildInstallmentOptions(l10n, totals.total),

                    // Totals Summary
                    _buildTotalsSummary(l10n, theme, totals),
                    const SizedBox(height: AppDimensions.spacingM),

                    // Paid Amount
                    if (_paymentType == 'cash')
                      _buildPaidAmountInput(l10n, totals.total),

                    // Change Display
                    if (_paymentType == 'cash' && paidAmount > 0)
                      _buildChangeDisplay(l10n, theme, change),
                  ],
                ),
              ),
            ),

            // Footer Actions
            Container(
              padding: const EdgeInsets.all(AppDimensions.paddingM),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: theme.colorScheme.outline.withValues(alpha: 0.2),
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                      label: Text(l10n.general_cancel),
                    ),
                  ),
                  const SizedBox(width: AppDimensions.spacingM),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _canCheckout(totals.total, paidAmount)
                          ? () => _handleSaveInvoice(false)
                          : null,
                      icon: const Icon(Icons.save),
                      label: Text(l10n.pos_save),
                    ),
                  ),
                  const SizedBox(width: AppDimensions.spacingM),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _canCheckout(totals.total, paidAmount)
                          ? () => _handleSaveInvoice(true)
                          : null,
                      icon: const Icon(Icons.print),
                      label: Text(l10n.pos_saveAndPrint),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentTypeTabs(AppLocalizations l10n, ThemeData theme) {
    return TabBar(
      controller: _tabController,
      tabs: [
        Tab(text: l10n.pos_cash),
        Tab(text: l10n.pos_credit),
        Tab(text: l10n.pos_installment),
      ],
      labelColor: theme.colorScheme.primary,
      indicatorColor: theme.colorScheme.primary,
    );
  }

  Widget _buildCustomerSelection(
    AppLocalizations l10n,
    List<Customer> customers,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.pos_customer,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextButton.icon(
              onPressed: _showAddCustomerDialog,
              icon: const Icon(Icons.person_add, size: 18),
              label: Text(l10n.pos_addCustomer),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacingXS),
        DropdownButtonFormField<String>(
          value: _selectedCustomerId,
          decoration: InputDecoration(
            hintText: l10n.pos_selectCustomer,
            border: const OutlineInputBorder(),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingM,
              vertical: AppDimensions.paddingS,
            ),
          ),
          items: customers.map((c) {
            return DropdownMenuItem(
              value: c.id,
              child: Text('${c.name} - ${c.phone ?? ""}'),
            );
          }).toList(),
          onChanged: (value) => setState(() => _selectedCustomerId = value),
        ),
        const SizedBox(height: AppDimensions.spacingM),
      ],
    );
  }

  Future<void> _showAddCustomerDialog() async {
    final result = await showDialog<Customer>(
      context: context,
      builder: (context) => const AddCustomerDialog(),
    );
    if (result != null) {
      setState(() => _selectedCustomerId = result.id);
      // Refresh data to show new customer
      ref.invalidate(posDataProvider);
    }
  }

  Widget _buildPaymentMethodSelection(
    AppLocalizations l10n,
    List<PaymentMethod> methods,
  ) {
    final filteredMethods = methods.where((m) {
      if (_paymentType == 'cash') return true;
      return m.type == 'cash' || m.type == 'visa' || m.type == 'bank_transfer';
    }).toList();

    // Auto-select first method if none selected
    if (_selectedPaymentMethodId == null && filteredMethods.isNotEmpty) {
      final defaultMethod = filteredMethods.firstWhere(
        (m) => m.isDefault,
        orElse: () => filteredMethods.first,
      );
      _selectedPaymentMethodId = defaultMethod.id;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.pos_paymentMethod,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: AppDimensions.spacingXS),
        DropdownButtonFormField<String>(
          value: _selectedPaymentMethodId,
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingM,
              vertical: AppDimensions.paddingS,
            ),
          ),
          items: filteredMethods.map((m) {
            IconData icon = Icons.money;
            if (m.type == 'visa') icon = Icons.credit_card;
            if (m.type == 'wallet') icon = Icons.account_balance_wallet;
            if (m.type == 'bank_transfer') icon = Icons.account_balance;

            return DropdownMenuItem(
              value: m.id,
              child: Row(
                children: [
                  Icon(icon, size: 20),
                  const SizedBox(width: 8),
                  Text(m.name),
                ],
              ),
            );
          }).toList(),
          onChanged: (value) =>
              setState(() => _selectedPaymentMethodId = value),
        ),
      ],
    );
  }

  Widget _buildDiscountSection(AppLocalizations l10n) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _discountPercentController,
            decoration: InputDecoration(
              labelText: l10n.pos_discountPercent,
              suffixText: '%',
              border: const OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
            onChanged: (_) {
              _discountAmountController.clear();
              setState(() {});
            },
          ),
        ),
        const SizedBox(width: AppDimensions.spacingM),
        Expanded(
          child: TextField(
            controller: _discountAmountController,
            decoration: InputDecoration(
              labelText: l10n.pos_discountAmount,
              suffixText: widget.currency,
              border: const OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
            onChanged: (_) {
              _discountPercentController.clear();
              setState(() {});
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTaxToggle(AppLocalizations l10n, ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          l10n.pos_includeTax(widget.taxRate.toStringAsFixed(0)),
          style: theme.textTheme.bodyMedium,
        ),
        Switch(
          value: _includeTax,
          onChanged: (value) => setState(() => _includeTax = value),
        ),
      ],
    );
  }

  Widget _buildInstallmentOptions(AppLocalizations l10n, double total) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.pos_installmentMonths),
                  const SizedBox(height: 4),
                  DropdownButtonFormField<int>(
                    value: _installmentMonths,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    items: [3, 6, 12].map((m) {
                      return DropdownMenuItem(
                        value: m,
                        child: Text('$m ${l10n.pos_months}'),
                      );
                    }).toList(),
                    onChanged: (value) =>
                        setState(() => _installmentMonths = value ?? 3),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppDimensions.spacingM),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.pos_downPayment),
                  const SizedBox(height: 4),
                  TextField(
                    decoration: InputDecoration(
                      border: const OutlineInputBorder(),
                      suffixText: widget.currency,
                    ),
                    keyboardType: TextInputType.number,
                    onChanged: (v) =>
                        setState(() => _downPayment = double.tryParse(v) ?? 0),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacingS),
        Container(
          padding: const EdgeInsets.all(AppDimensions.paddingS),
          decoration: BoxDecoration(
            color: Colors.amber.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(AppDimensions.radiusS),
          ),
          child: Row(
            children: [
              const Icon(Icons.info_outline, size: 16, color: Colors.amber),
              const SizedBox(width: 8),
              Text(
                '${l10n.pos_monthlyInstallment}: ${((total - _downPayment) / _installmentMonths).toStringAsFixed(2)} ${widget.currency}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppDimensions.spacingM),
      ],
    );
  }

  Widget _buildTotalsSummary(
    AppLocalizations l10n,
    ThemeData theme,
    CartTotals totals,
  ) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      ),
      child: Column(
        children: [
          _buildTotalRow(l10n.pos_subtotal, totals.subtotal, theme),
          if (totals.discountAmount > 0)
            _buildTotalRow(
              l10n.pos_discount,
              -totals.discountAmount,
              theme,
              isNegative: true,
            ),
          if (_includeTax)
            _buildTotalRow(
              l10n.pos_tax(widget.taxRate.toStringAsFixed(0)),
              totals.taxAmount,
              theme,
            ),
          const Divider(),
          _buildTotalRow(l10n.pos_total, totals.total, theme, isTotal: true),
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
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isTotal
                ? theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  )
                : theme.textTheme.bodyMedium,
          ),
          Text(
            '${isNegative ? '-' : ''}${amount.abs().toStringAsFixed(2)} ${widget.currency}',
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
      ),
    );
  }

  Widget _buildPaidAmountInput(AppLocalizations l10n, double total) {
    // Auto-fill with total if empty
    if (_paidController.text.isEmpty) {
      _paidController.text = total.toStringAsFixed(2);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.pos_paidAmount,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: AppDimensions.spacingXS),
        TextField(
          controller: _paidController,
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
            suffixText: widget.currency,
          ),
          keyboardType: TextInputType.number,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }

  Widget _buildChangeDisplay(
    AppLocalizations l10n,
    ThemeData theme,
    double change,
  ) {
    final isPositive = change >= 0;
    return Container(
      margin: const EdgeInsets.only(top: AppDimensions.spacingM),
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: isPositive
            ? Colors.green.withValues(alpha: 0.1)
            : Colors.red.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            isPositive ? l10n.pos_change : l10n.pos_remaining,
            style: theme.textTheme.titleMedium,
          ),
          Text(
            '${change.abs().toStringAsFixed(2)} ${widget.currency}',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: isPositive ? Colors.green : Colors.red,
            ),
          ),
        ],
      ),
    );
  }

  bool _canCheckout(double total, double paidAmount) {
    if (_paymentType != 'cash') {
      // Credit/Installment requires customer
      return _selectedCustomerId != null && _selectedPaymentMethodId != null;
    }
    // Cash requires full payment
    return _selectedPaymentMethodId != null && paidAmount >= total;
  }

  Future<void> _handleSaveInvoice(bool print) async {
    final cartState = ref.read(cartStateProvider);
    final posService = ref.read(posServiceProvider);
    final authState = ref.read(authStateProvider);
    final openShiftAsync = ref.read(openShiftProvider);

    // Validate shift
    final shift = openShiftAsync.valueOrNull;
    if (shift == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('يجب فتح وردية أولاً'),
            backgroundColor: Colors.red,
          ),
        );
      }
      return;
    }

    // Calculate totals
    final discountPercent =
        double.tryParse(_discountPercentController.text) ?? 0;
    final discountAmount = double.tryParse(_discountAmountController.text) ?? 0;

    final calculator = CalculateTotalsUseCase();
    final totals = calculator(
      items: cartState.items,
      taxRate: widget.taxRate,
      discountPercent: discountPercent,
      discountAmount: discountAmount,
      includeTax: _includeTax,
    );

    final paidAmount = double.tryParse(_paidController.text) ?? 0;

    // Determine payment status
    String paymentStatus;
    if (paidAmount >= totals.total) {
      paymentStatus = 'paid';
    } else if (paidAmount > 0) {
      paymentStatus = 'partial';
    } else {
      paymentStatus = 'unpaid';
    }

    // Create invoice DTO
    final invoiceDTO = InvoiceDTO(
      customerId: _selectedCustomerId,
      userId: authState.session?.user.id ?? 'unknown',
      shiftId: shift.id,
      subtotal: totals.subtotal,
      discountAmount: totals.discountAmount,
      discountPercentage: discountPercent,
      taxAmount: totals.taxAmount,
      total: totals.total,
      paidAmount: _paymentType == 'cash' ? totals.total : paidAmount,
      paymentStatus: _paymentType == 'cash' ? 'paid' : paymentStatus,
      paymentMethodId: _selectedPaymentMethodId ?? '',
      items: cartState.items,
    );

    // Save invoice
    final result = await posService.saveInvoice(invoiceDTO);

    if (result.success) {
      // Clear cart
      ref.read(cartStateProvider.notifier).clearCart();

      // Refresh data
      ref.invalidate(posDataProvider);
      ref.invalidate(openShiftProvider);

      Navigator.pop(context);

      // Show success message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'تم حفظ الفاتورة رقم ${result.invoiceId?.substring(0, 8)}',
            ),
            backgroundColor: Colors.green,
          ),
        );
      }

      // TODO: Handle print if requested
      if (print) {
        // Print invoice logic here
      }
    } else {
      // Show error
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result.error ?? 'حدث خطأ أثناء حفظ الفاتورة'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
