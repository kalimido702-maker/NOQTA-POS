/// ==================== Login Page ====================
/// Login screen with username and password.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:mahaly_pos/features/auth/presentation/providers/auth_providers.dart';

import '../../../../core/core.dart';
import '../../../../core/localization/arb/app_localizations.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    final success = await ref
        .read(authStateProvider.notifier)
        .login(_usernameController.text.trim(), _passwordController.text);

    if (success && mounted) {
      // Invalidate the isLoggedIn provider to trigger router refresh
      ref.invalidate(isLoggedInProvider);
      // Navigate to home
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.paddingXL),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Logo
                    Icon(
                      Icons.shopping_cart_rounded,
                      size: 80,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const Gap(AppDimensions.spacingL),

                    // App Name
                    Text(
                      AppConfig.appName,
                      textAlign: TextAlign.center,
                      style: context.textTheme.displayMedium?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Gap(AppDimensions.spacingXS),

                    // Subtitle
                    Text(
                      AppConfig.appNameEn,
                      textAlign: TextAlign.center,
                      style: context.textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const Gap(AppDimensions.spacingXXXL),

                    // Username Field
                    AppTextField(
                      controller: _usernameController,
                      label: l10n.usernameLabel,
                      hint: l10n.usernameHint,
                      prefixIcon: Icons.person_outline,
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return l10n.usernameRequired;
                        }
                        return null;
                      },
                    ),
                    const Gap(AppDimensions.spacingM),

                    // Password Field
                    AppTextField(
                      controller: _passwordController,
                      label: l10n.passwordLabel,
                      hint: l10n.passwordHint,
                      prefixIcon: Icons.lock_outline,
                      obscureText: _obscurePassword,
                      suffix: Icon(
                        _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                      onSuffixTap: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _handleLogin(),
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return l10n.passwordRequired;
                        }
                        return null;
                      },
                    ),
                    const Gap(AppDimensions.spacingL),

                    // Error Message
                    if (authState.errorMessage != null) ...[
                      Container(
                        padding: const EdgeInsets.all(AppDimensions.paddingM),
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).colorScheme.error.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusM,
                          ),
                          border: Border.all(
                            color: Theme.of(
                              context,
                            ).colorScheme.error.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Text(
                          authState.errorMessage!,
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.error,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const Gap(AppDimensions.spacingM),
                    ],

                    // Login Button
                    AppButton(
                      label: l10n.loginButton,
                      onPressed: authState.isLoading ? null : _handleLogin,
                      isLoading: authState.isLoading,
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
