/// ==================== License Activation Page ====================
/// Page for activating the application license.
/// All strings use l10n - NO hardcoded text.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

import '../../../../core/core.dart';
import '../../../../core/localization/arb/app_localizations.dart';
import '../providers/license_state.dart';

class LicenseActivationPage extends ConsumerStatefulWidget {
  const LicenseActivationPage({super.key});

  @override
  ConsumerState<LicenseActivationPage> createState() =>
      _LicenseActivationPageState();
}

class _LicenseActivationPageState extends ConsumerState<LicenseActivationPage> {
  final _formKey = GlobalKey<FormState>();
  final _licenseKeyController = TextEditingController();

  @override
  void dispose() {
    _licenseKeyController.dispose();
    super.dispose();
  }

  Future<void> _handleActivate() async {
    if (!_formKey.currentState!.validate()) return;

    final success = await ref
        .read(licenseStateProvider.notifier)
        .activate(_licenseKeyController.text.trim());

    if (success && mounted) {
      // Navigate to home via go_router
    }
  }

  @override
  Widget build(BuildContext context) {
    final licenseState = ref.watch(licenseStateProvider);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.paddingXL),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Icon
                    Icon(
                      Icons.vpn_key_rounded,
                      size: 80,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const Gap(AppDimensions.spacingL),

                    // Title - from l10n
                    Text(
                      l10n.activateLicense,
                      textAlign: TextAlign.center,
                      style: context.textTheme.displaySmall?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Gap(AppDimensions.spacingM),

                    // Description - from l10n
                    Text(
                      l10n.licenseDescription,
                      textAlign: TextAlign.center,
                      style: context.textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const Gap(AppDimensions.spacingXXL),

                    // License Key Field - all from l10n
                    AppTextField(
                      controller: _licenseKeyController,
                      label: l10n.licenseKeyLabel,
                      hint: l10n.licenseKeyHint,
                      prefixIcon: Icons.vpn_key,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _handleActivate(),
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return l10n.licenseKeyRequired;
                        }
                        return null;
                      },
                    ),
                    const Gap(AppDimensions.spacingL),

                    // Error Message
                    if (licenseState.errorMessage != null) ...[
                      Container(
                        padding: const EdgeInsets.all(AppDimensions.paddingM),
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).colorScheme.error.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusM,
                          ),
                          border: Border.all(
                            color: Theme.of(
                              context,
                            ).colorScheme.error.withOpacity(0.3),
                          ),
                        ),
                        child: Text(
                          licenseState.errorMessage!,
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.error,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const Gap(AppDimensions.spacingM),
                    ],

                    // Activate Button - from l10n
                    AppButton(
                      label: l10n.activateButton,
                      onPressed: licenseState.isLoading
                          ? null
                          : _handleActivate,
                      isLoading: licenseState.isLoading,
                    ),
                    const Gap(AppDimensions.spacingL),

                    // Back to Login Link - from l10n
                    TextButton(
                      onPressed: () {
                        // Navigate back via go_router
                      },
                      child: Text(l10n.loginButton),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
