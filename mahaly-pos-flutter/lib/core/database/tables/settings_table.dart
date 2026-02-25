/// ==================== Settings Tables ====================

import 'package:drift/drift.dart';

@DataClassName('SettingEntity')
class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();
  TextColumn get category => text().nullable()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {key};
}

@DataClassName('PrintSettingEntity')
class PrintSettingsTable extends Table {
  @override
  String get tableName => 'print_settings';

  TextColumn get id => text()();
  TextColumn get printerName => text().nullable()();
  TextColumn get printerType =>
      text().nullable()(); // usb, bluetooth, network, web
  TextColumn get vendorId => text().nullable()();
  TextColumn get productId => text().nullable()();
  TextColumn get ipAddress => text().nullable()();
  IntColumn get port => integer().nullable()();
  TextColumn get paperSize => text().withDefault(const Constant('80mm'))();
  IntColumn get charactersPerLine =>
      integer().withDefault(const Constant(48))();
  BoolColumn get autoPrint => boolean().withDefault(const Constant(false))();
  BoolColumn get printLogo => boolean().withDefault(const Constant(true))();
  BoolColumn get printQrCode => boolean().withDefault(const Constant(true))();
  IntColumn get copies => integer().withDefault(const Constant(1))();
  TextColumn get invoicePrintMode =>
      text().withDefault(const Constant('web'))();
  TextColumn get barcodePrintMode =>
      text().withDefault(const Constant('web'))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AuditLogEntity')
class AuditLogs extends Table {
  TextColumn get id => text()();
  TextColumn get action => text()(); // create, update, delete, login, etc.
  TextColumn get entity => text()(); // table name
  TextColumn get entityId => text().nullable()();
  TextColumn get userId => text().nullable()();
  TextColumn get shiftId => text().nullable()();
  TextColumn get oldData => text().nullable()(); // JSON
  TextColumn get newData => text().nullable()(); // JSON
  TextColumn get ipAddress => text().nullable()();
  TextColumn get userAgent => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();

  @override
  Set<Column> get primaryKey => {id};
}
