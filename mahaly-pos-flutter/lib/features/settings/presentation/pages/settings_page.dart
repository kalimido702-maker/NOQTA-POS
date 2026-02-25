/// Settings Page - Application settings.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/dimensions.dart';
import '../../../../core/localization/arb/app_localizations.dart';
import 'shifts_page.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.nav_settings)),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.paddingM),
        children: [
          // Shifts
          _buildSettingsTile(
            context,
            icon: Icons.access_time,
            title: l10n.shifts_title,
            subtitle: l10n.shifts_manage,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ShiftsPage()),
            ),
          ),

          // Print Settings
          _buildSettingsTile(
            context,
            icon: Icons.print,
            title: l10n.settings_print,
            subtitle: l10n.settings_printDesc,
            onTap: () {
              // TODO: Print settings
            },
          ),

          // Tax Settings
          _buildSettingsTile(
            context,
            icon: Icons.percent,
            title: l10n.settings_tax,
            subtitle: l10n.settings_taxDesc,
            onTap: () {
              // TODO: Tax settings
            },
          ),

          // Store Info
          _buildSettingsTile(
            context,
            icon: Icons.store,
            title: l10n.settings_storeInfo,
            subtitle: l10n.settings_storeInfoDesc,
            onTap: () {
              // TODO: Store info
            },
          ),

          const Divider(height: 32),

          // About
          _buildSettingsTile(
            context,
            icon: Icons.info_outline,
            title: l10n.settings_about,
            subtitle: l10n.settings_version,
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'محلي POS',
                applicationVersion: '1.0.0',
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: AppDimensions.spacingS),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primaryContainer,
          child: Icon(icon, color: theme.colorScheme.onPrimaryContainer),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
