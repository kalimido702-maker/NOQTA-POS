/// ==================== Shifts Tables ====================

import 'package:drift/drift.dart';

@DataClassName('ShiftEntity')
class Shifts extends Table {
  TextColumn get id => text()();
  TextColumn get employeeId => text()();
  TextColumn get employeeName => text().nullable()();
  RealColumn get openingBalance => real().withDefault(const Constant(0))();
  RealColumn get closingBalance => real().nullable()();
  RealColumn get expectedBalance => real().nullable()();
  RealColumn get difference => real().nullable()();
  RealColumn get totalSales => real().withDefault(const Constant(0))();
  RealColumn get totalReturns => real().withDefault(const Constant(0))();
  RealColumn get totalCashIn => real().withDefault(const Constant(0))();
  RealColumn get totalCashOut => real().withDefault(const Constant(0))();
  IntColumn get invoiceCount => integer().withDefault(const Constant(0))();
  TextColumn get status => text().withDefault(const Constant('open'))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get startTime => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get endTime => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CashMovementEntity')
class CashMovements extends Table {
  TextColumn get id => text()();
  TextColumn get shiftId => text()();
  TextColumn get type => text()(); // cash_in, cash_out
  RealColumn get amount => real()();
  TextColumn get reason => text().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get userId => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();

  @override
  Set<Column> get primaryKey => {id};
}
