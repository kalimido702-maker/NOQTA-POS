/// ==================== License Guard ====================
/// Wraps the app and checks license before allowing access.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../../../core/localization/arb/app_localizations.dart';
import '../pages/license_activation_page.dart';
import '../providers/license_provider.dart';

class LicenseGuard extends ConsumerWidget {
  final Widget child;

  const LicenseGuard({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final licenseStatus = ref.watch(licenseStatusProvider);

    return licenseStatus.when(
      loading: () => const _LicenseLoadingScreen(),
      error: (error, _) =>
          LicenseActivationPage(errorMessage: error.toString()),
      data: (result) {
        return result.fold(
          (failure) => LicenseActivationPage(errorMessage: failure.message),
          (license) => child,
        );
      },
    );
  }
}

/// Loading screen while checking license
class _LicenseLoadingScreen extends StatelessWidget {
  const _LicenseLoadingScreen();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: context.colorScheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.shield_outlined,
                size: 40,
                color: context.colorScheme.primary,
              ),
            ),
            const SizedBox(height: AppDimensions.spacingL),
            const CircularProgressIndicator(),
            const SizedBox(height: AppDimensions.spacingM),
            Text(
              l10n.license_verifying,
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
