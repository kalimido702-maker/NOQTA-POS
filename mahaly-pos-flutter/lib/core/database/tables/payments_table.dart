/// ==================== Payments Tables ====================

import 'package:drift/drift.dart';

@DataClassName('PaymentMethodEntity')
class PaymentMethods extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().unique()();
  TextColumn get type => text()(); // cash, card, credit, bank_transfer
  TextColumn get icon => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  IntColumn get displayOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('PaymentEntity')
class Payments extends Table {
  TextColumn get id => text()();
  TextColumn get invoiceId => text().nullable()();
  TextColumn get customerId => text().nullable()();
  TextColumn get paymentMethodId => text()();
  TextColumn get paymentMethodName => text().nullable()();
  RealColumn get amount => real()();
  TextColumn get reference => text().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get userId => text()();
  TextColumn get shiftId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();

  @override
  Set<Column> get primaryKey => {id};
}
