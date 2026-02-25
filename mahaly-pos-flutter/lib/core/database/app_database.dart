/// ==================== Drift Database ====================
/// SQLite database using Drift for Flutter.
/// Matches the Electron IndexedDB schema.

import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import 'tables/tables.dart';
import 'daos/daos.dart';
import '../constants/app_config.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Users,
    Customers,
    Products,
    ProductCategories,
    ProductUnits,
    Units,
    Invoices,
    InvoiceItems,
    Payments,
    PaymentMethods,
    Shifts,
    CashMovements,
    Expenses,
    ExpenseCategories,
    Suppliers,
    Purchases,
    PurchasePayments,
    SalesReturns,
    Warehouses,
    ProductStock,
    PriceTypes,
    Employees,
    Roles,
    Deposits,
    DepositSources,
    Settings,
    PrintSettingsTable,
    AuditLogs,
    SyncQueue,
  ],
  daos: [UsersDao, CustomersDao, ProductsDao, InvoicesDao, ShiftsDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        // Handle migrations here
      },
      beforeOpen: (details) async {
        // Enable foreign keys
        await customStatement('PRAGMA foreign_keys = ON');
      },
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, AppConfig.databaseName));
    return NativeDatabase.createInBackground(file);
  });
}

// ==================== Riverpod Provider ====================

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase();
});
