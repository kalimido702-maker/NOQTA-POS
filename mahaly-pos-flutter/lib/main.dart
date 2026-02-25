/// ==================== Main Entry Point ====================
/// Application entry point with Riverpod, License Guard, and routing.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/core.dart';
import 'core/routing/app_router.dart';
import 'core/localization/arb/app_localizations.dart';
import 'core/database/app_database.dart';
import 'core/database/database_seeder.dart';
import 'features/license/presentation/widgets/license_guard.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize database and seed default data
  final db = AppDatabase();
  final seeder = DatabaseSeeder(db);
  await seeder.seed();

  runApp(
    ProviderScope(
      overrides: [appDatabaseProvider.overrideWithValue(db)],
      child: const MahalyPOSApp(),
    ),
  );
}

class MahalyPOSApp extends ConsumerWidget {
  const MahalyPOSApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,

      // Theme
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,

      // Localization
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('ar', '')],
      locale: const Locale('ar', ''),

      // RTL Support
      builder: (context, child) {
        return Directionality(textDirection: TextDirection.rtl, child: child!);
      },

      // License Guard wraps the entire app
      home: LicenseGuard(child: _RouterWrapper()),
    );
  }
}

/// Wrapper that uses GoRouter after license verification
class _RouterWrapper extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return Router(
      routerDelegate: router.routerDelegate,
      routeInformationParser: router.routeInformationParser,
      routeInformationProvider: router.routeInformationProvider,
      backButtonDispatcher: RootBackButtonDispatcher(),
    );
  }
}
