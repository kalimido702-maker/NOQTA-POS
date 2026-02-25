/// ==================== License Activation Page ====================
/// Full UI for license activation - all strings from l10n.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../../../core/localization/arb/app_localizations.dart';
import '../providers/license_provider.dart';

class LicenseActivationPage extends ConsumerStatefulWidget {
  final String? errorMessage;

  const LicenseActivationPage({super.key, this.errorMessage});

  @override
  ConsumerState<LicenseActivationPage> createState() =>
      _LicenseActivationPageState();
}

class _LicenseActivationPageState extends ConsumerState<LicenseActivationPage> {
  final _licenseKeyController = TextEditingController();
  final _customerNameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _licenseKeyController.dispose();
    _customerNameController.dispose();
    super.dispose();
  }

  String _formatLicenseKey(String value) {
    final cleaned = value.replaceAll(RegExp(r'[^A-Z0-9]'), '').toUpperCase();
    final formatted = cleaned.replaceAllMapped(
      RegExp(r'.{1,4}'),
      (m) => '${m.group(0)}-',
    );
    return formatted
        .replaceAll(RegExp(r'-$'), '')
        .substring(0, formatted.length > 19 ? 19 : formatted.length);
  }

  Future<void> _activateLicense() async {
    if (!_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context)!;

    final notifier = ref.read(licenseNotifierProvider.notifier);
    final result = await notifier.activate(
      licenseKey: _licenseKeyController.text,
      customerName: _customerNameController.text.isEmpty
          ? null
          : _customerNameController.text,
    );

    if (mounted) {
      result.fold(
        (failure) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(failure.message),
            backgroundColor: AppColors.error,
          ),
        ),
        (license) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.license_activatedSuccess),
            backgroundColor: AppColors.success,
          ),
        ),
      );
    }
  }

  void _copyToClipboard(String text, String label) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('$label ✓')));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final deviceIdAsync = ref.watch(deviceIdProvider);
    final licenseState = ref.watch(licenseNotifierProvider);
    final isLoading = licenseState.isLoading;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.paddingXL),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildHeader(context, l10n),
                  const SizedBox(height: AppDimensions.spacingXL),
                  if (widget.errorMessage != null)
                    _buildErrorAlert(context, widget.errorMessage!),
                  _buildStatusCard(context, l10n),
                  const SizedBox(height: AppDimensions.spacingL),
                  _buildActivationForm(context, l10n, deviceIdAsync, isLoading),
                  const SizedBox(height: AppDimensions.spacingL),
                  _buildHelpNotes(context, l10n),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppLocalizations l10n) {
    return Column(
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: context.colorScheme.primaryContainer,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.shield,
            size: 36,
            color: context.colorScheme.primary,
          ),
        ),
        const SizedBox(height: AppDimensions.spacingM),
        Text(
          l10n.license_title,
          style: context.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppDimensions.spacingS),
        Text(
          l10n.license_subtitle,
          style: context.textTheme.bodyLarge?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildErrorAlert(BuildContext context, String message) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: AppDimensions.spacingM),
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: AppColors.error.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        border: Border.all(color: AppColors.error.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline, color: AppColors.error),
          const SizedBox(width: AppDimensions.spacingS),
          Expanded(
            child: Text(
              message,
              style: context.textTheme.bodyMedium?.copyWith(
                color: AppColors.error,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard(BuildContext context, AppLocalizations l10n) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingM),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppDimensions.paddingS),
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.cancel, color: AppColors.error),
            ),
            const SizedBox(width: AppDimensions.spacingM),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.license_status,
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    l10n.license_notActivated,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingM,
                vertical: AppDimensions.paddingS,
              ),
              decoration: BoxDecoration(
                color: AppColors.error,
                borderRadius: BorderRadius.circular(AppDimensions.radiusL),
              ),
              child: Text(
                l10n.license_notActivated,
                style: context.textTheme.labelMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivationForm(
    BuildContext context,
    AppLocalizations l10n,
    AsyncValue<String> deviceIdAsync,
    bool isLoading,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingL),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.vpn_key),
                  const SizedBox(width: AppDimensions.spacingS),
                  Text(
                    l10n.license_key,
                    style: context.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.spacingS),
              Text(
                l10n.license_enterKey,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppDimensions.spacingL),

              // Device ID Info
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppDimensions.paddingM),
                decoration: BoxDecoration(
                  color: context.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 18,
                          color: context.colorScheme.primary,
                        ),
                        const SizedBox(width: AppDimensions.spacingS),
                        Text(
                          l10n.license_deviceId,
                          style: context.textTheme.titleSmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.spacingS),
                    deviceIdAsync.when(
                      loading: () => const CircularProgressIndicator.adaptive(),
                      error: (e, _) => Text('Error: $e'),
                      data: (deviceId) => Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppDimensions.paddingM,
                                vertical: AppDimensions.paddingS,
                              ),
                              decoration: BoxDecoration(
                                color: context.colorScheme.surface,
                                borderRadius: BorderRadius.circular(
                                  AppDimensions.radiusS,
                                ),
                              ),
                              child: Text(
                                deviceId,
                                style: context.textTheme.bodySmall?.copyWith(
                                  fontFamily: 'monospace',
                                ),
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.copy, size: 20),
                            onPressed: () => _copyToClipboard(
                              deviceId,
                              l10n.license_deviceId,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimensions.spacingL),

              // License Key Input
              AppTextField(
                controller: _licenseKeyController,
                label: l10n.license_key,
                hint: l10n.license_keyHint,
                prefixIcon: Icons.vpn_key,
                textAlign: TextAlign.center,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9-]')),
                  TextInputFormatter.withFunction((oldValue, newValue) {
                    final formatted = _formatLicenseKey(newValue.text);
                    return TextEditingValue(
                      text: formatted,
                      selection: TextSelection.collapsed(
                        offset: formatted.length,
                      ),
                    );
                  }),
                ],
                maxLength: 19,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return l10n.license_keyRequired;
                  }
                  final cleaned = value.replaceAll('-', '');
                  if (cleaned.length != 16) {
                    return l10n.license_keyInvalid;
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppDimensions.spacingM),

              // Customer Name Input
              AppTextField(
                controller: _customerNameController,
                label: l10n.license_customerName,
                hint: l10n.license_customerNameHint,
                prefixIcon: Icons.person,
              ),
              const SizedBox(height: AppDimensions.spacingL),

              // Activate Button
              AppButton(
                label: isLoading
                    ? l10n.license_activating
                    : l10n.license_activate,
                isLoading: isLoading,
                isFullWidth: true,
                onPressed: isLoading ? null : _activateLicense,
                icon: Icons.shield,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHelpNotes(BuildContext context, AppLocalizations l10n) {
    final notes = [
      l10n.license_notes_deviceBound,
      l10n.license_notes_transfer,
      l10n.license_notes_keepSafe,
      l10n.license_notes_support,
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.warning_amber, color: AppColors.warning),
                const SizedBox(width: AppDimensions.spacingS),
                Text(
                  l10n.license_importantNotes,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacingM),
            ...notes.map(
              (note) => Padding(
                padding: const EdgeInsets.only(bottom: AppDimensions.paddingS),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '•',
                      style: TextStyle(color: context.colorScheme.primary),
                    ),
                    const SizedBox(width: AppDimensions.spacingS),
                    Expanded(
                      child: Text(
                        note,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
