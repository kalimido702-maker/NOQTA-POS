/// ==================== Invoices Tables ====================

import 'package:drift/drift.dart';

@DataClassName('InvoiceEntity')
class Invoices extends Table {
  TextColumn get id => text()();
  TextColumn get invoiceNumber => text().nullable()();
  TextColumn get customerId => text().nullable()();
  TextColumn get userId => text()();
  TextColumn get shiftId => text().nullable()();
  RealColumn get subtotal => real().withDefault(const Constant(0))();
  RealColumn get discountAmount => real().withDefault(const Constant(0))();
  RealColumn get discountPercentage => real().withDefault(const Constant(0))();
  RealColumn get taxAmount => real().withDefault(const Constant(0))();
  RealColumn get total => real().withDefault(const Constant(0))();
  RealColumn get paidAmount => real().withDefault(const Constant(0))();
  RealColumn get changeAmount => real().withDefault(const Constant(0))();
  TextColumn get status => text().withDefault(const Constant('completed'))();
  TextColumn get paymentStatus => text().withDefault(const Constant('paid'))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().nullable()();

  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('InvoiceItemEntity')
class InvoiceItems extends Table {
  TextColumn get id => text()();
  TextColumn get invoiceId => text()();
  TextColumn get productId => text()();
  TextColumn get productName => text()();
  TextColumn get unitId => text().nullable()();
  TextColumn get unitName => text().nullable()();
  RealColumn get quantity => real().withDefault(const Constant(1))();
  RealColumn get price => real().withDefault(const Constant(0))();
  RealColumn get costPrice => real().withDefault(const Constant(0))();
  RealColumn get discountAmount => real().withDefault(const Constant(0))();
  RealColumn get discountPercentage => real().withDefault(const Constant(0))();
  RealColumn get taxRate => real().withDefault(const Constant(0))();
  RealColumn get total => real().withDefault(const Constant(0))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('SalesReturnEntity')
class SalesReturns extends Table {
  TextColumn get id => text()();
  TextColumn get returnNumber => text().nullable()();
  TextColumn get originalInvoiceId => text()();
  TextColumn get customerId => text().nullable()();
  TextColumn get userId => text()();
  TextColumn get shiftId => text().nullable()();
  RealColumn get total => real().withDefault(const Constant(0))();
  TextColumn get reason => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('completed'))();
  TextColumn get items => text()(); // JSON string of return items
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();

  @override
  Set<Column> get primaryKey => {id};
}
