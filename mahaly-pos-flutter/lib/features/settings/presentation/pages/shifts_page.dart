/// Shifts Page - Manage work shifts.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart' as drift;

import '../../../../core/constants/dimensions.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/localization/arb/app_localizations.dart';
import '../../../auth/presentation/providers/auth_providers.dart';

/// Shifts Provider
final shiftsProvider = StreamProvider<List<ShiftEntity>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.shiftsDao.watchAllShifts();
});

/// Open Shift Provider
final currentShiftProvider = StreamProvider<ShiftEntity?>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.shiftsDao.watchOpenShift();
});

class ShiftsPage extends ConsumerWidget {
  const ShiftsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final shiftsAsync = ref.watch(shiftsProvider);
    final currentShiftAsync = ref.watch(currentShiftProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.shifts_title)),
      body: Column(
        children: [
          // Current Shift Card
          _buildCurrentShiftCard(context, ref, currentShiftAsync, l10n, theme),

          // Shifts History
          Expanded(
            child: shiftsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('خطأ: $e')),
              data: (shifts) {
                if (shifts.isEmpty) {
                  return Center(
                    child: Text(
                      l10n.shifts_noShifts,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.outline,
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(AppDimensions.paddingM),
                  itemCount: shifts.length,
                  itemBuilder: (context, index) {
                    final shift = shifts[index];
                    return _buildShiftCard(shift, theme, l10n);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentShiftCard(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<ShiftEntity?> shiftAsync,
    AppLocalizations l10n,
    ThemeData theme,
  ) {
    return Container(
      margin: const EdgeInsets.all(AppDimensions.paddingM),
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primaryContainer,
            theme.colorScheme.primary,
          ],
        ),
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
      ),
      child: shiftAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => const SizedBox.shrink(),
        data: (shift) {
          if (shift == null) {
            // No open shift
            return Column(
              children: [
                Icon(
                  Icons.access_time,
                  size: 48,
                  color: theme.colorScheme.onPrimaryContainer,
                ),
                const SizedBox(height: AppDimensions.spacingM),
                Text(
                  l10n.shifts_noActiveShift,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacingM),
                FilledButton.icon(
                  onPressed: () => _openShift(context, ref, l10n),
                  icon: const Icon(Icons.play_arrow),
                  label: Text(l10n.shifts_openShift),
                ),
              ],
            );
          }

          // Active shift
          final dateFormat = DateFormat('HH:mm');
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.paddingS,
                      vertical: AppDimensions.paddingXS,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusS,
                      ),
                    ),
                    child: Text(
                      l10n.shifts_active,
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${l10n.shifts_startTime}: ${dateFormat.format(shift.startTime)}',
                    style: TextStyle(
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.spacingM),
              Row(
                children: [
                  _buildStatItem(
                    l10n.shifts_totalSales,
                    '${shift.totalSales.toStringAsFixed(2)} ج.م',
                    theme,
                  ),
                  const SizedBox(width: AppDimensions.spacingL),
                  _buildStatItem(
                    l10n.shifts_invoiceCount,
                    '${shift.invoiceCount}',
                    theme,
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.spacingM),
              FilledButton.icon(
                onPressed: () => _closeShift(context, ref, shift, l10n),
                icon: const Icon(Icons.stop),
                label: Text(l10n.shifts_closeShift),
                style: FilledButton.styleFrom(backgroundColor: Colors.red),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStatItem(String label, String value, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: theme.colorScheme.onPrimaryContainer.withValues(alpha: 0.7),
            fontSize: 12,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: theme.colorScheme.onPrimaryContainer,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ],
    );
  }

  Widget _buildShiftCard(
    ShiftEntity shift,
    ThemeData theme,
    AppLocalizations l10n,
  ) {
    final dateFormat = DateFormat('yyyy/MM/dd HH:mm');
    final isOpen = shift.status == 'open';

    return Card(
      margin: const EdgeInsets.only(bottom: AppDimensions.spacingS),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isOpen
              ? Colors.green
              : theme.colorScheme.surfaceContainerHighest,
          child: Icon(
            isOpen ? Icons.play_arrow : Icons.check,
            color: isOpen ? Colors.white : theme.colorScheme.outline,
          ),
        ),
        title: Text(dateFormat.format(shift.startTime)),
        subtitle: Text(
          '${l10n.shifts_totalSales}: ${shift.totalSales.toStringAsFixed(2)} ج.م - ${shift.invoiceCount} ${l10n.shifts_invoices}',
        ),
        trailing: isOpen
            ? const Chip(label: Text('مفتوحة'), backgroundColor: Colors.green)
            : null,
      ),
    );
  }

  void _openShift(BuildContext context, WidgetRef ref, AppLocalizations l10n) {
    final balanceController = TextEditingController(text: '0');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.shifts_openShift),
        content: TextField(
          controller: balanceController,
          decoration: InputDecoration(
            labelText: l10n.shifts_openingBalance,
            prefixIcon: const Icon(Icons.attach_money),
            border: const OutlineInputBorder(),
          ),
          keyboardType: TextInputType.number,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.general_cancel),
          ),
          FilledButton(
            onPressed: () async {
              final db = ref.read(appDatabaseProvider);
              final authState = ref.read(authStateProvider);
              final userId = authState.session?.user.id ?? 'unknown';

              await db.shiftsDao.insertShift(
                ShiftsCompanion.insert(
                  id: const Uuid().v4(),
                  employeeId: userId,
                  startTime: drift.Value(DateTime.now()),
                  openingBalance: drift.Value(
                    double.tryParse(balanceController.text) ?? 0,
                  ),
                  status: const drift.Value('open'),
                ),
              );

              Navigator.pop(ctx);
            },
            child: Text(l10n.shifts_openShift),
          ),
        ],
      ),
    );
  }

  void _closeShift(
    BuildContext context,
    WidgetRef ref,
    ShiftEntity shift,
    AppLocalizations l10n,
  ) {
    final balanceController = TextEditingController(text: '0');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.shifts_closeShift),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${l10n.shifts_totalSales}: ${shift.totalSales.toStringAsFixed(2)} ج.م',
            ),
            const SizedBox(height: AppDimensions.spacingM),
            TextField(
              controller: balanceController,
              decoration: InputDecoration(
                labelText: l10n.shifts_closingBalance,
                prefixIcon: const Icon(Icons.attach_money),
                border: const OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.general_cancel),
          ),
          FilledButton(
            onPressed: () async {
              final db = ref.read(appDatabaseProvider);
              final closingBalance =
                  double.tryParse(balanceController.text) ?? 0;

              await db.shiftsDao.closeShift(
                shiftId: shift.id,
                closingBalance: closingBalance,
                expectedBalance: shift.openingBalance + shift.totalSales,
                totalSales: shift.totalSales,
                totalReturns: 0,
                invoiceCount: shift.invoiceCount,
              );

              Navigator.pop(ctx);
            },
            child: Text(l10n.shifts_closeShift),
          ),
        ],
      ),
    );
  }
}
