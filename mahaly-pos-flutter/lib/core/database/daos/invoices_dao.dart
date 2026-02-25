/// ==================== Invoices DAO ====================

import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/invoices_table.dart';
import '../tables/payments_table.dart';

part 'invoices_dao.g.dart';

@DriftAccessor(tables: [Invoices, InvoiceItems, SalesReturns, Payments])
class InvoicesDao extends DatabaseAccessor<AppDatabase>
    with _$InvoicesDaoMixin {
  InvoicesDao(super.db);

  // ==================== Invoices ====================

  Future<List<InvoiceEntity>> getAllInvoices() => select(invoices).get();

  Stream<List<InvoiceEntity>> watchAllInvoices() => select(invoices).watch();

  Stream<List<InvoiceEntity>> watchTodayInvoices() {
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    return (select(invoices)
          ..where(
            (i) =>
                i.createdAt.isBiggerOrEqualValue(startOfDay) &
                i.createdAt.isSmallerThanValue(endOfDay),
          )
          ..orderBy([(i) => OrderingTerm.desc(i.createdAt)]))
        .watch();
  }

  Future<InvoiceEntity?> getInvoiceById(String id) =>
      (select(invoices)..where((i) => i.id.equals(id))).getSingleOrNull();

  Future<List<InvoiceEntity>> getInvoicesByCustomer(String customerId) =>
      (select(invoices)
            ..where((i) => i.customerId.equals(customerId))
            ..orderBy([(i) => OrderingTerm.desc(i.createdAt)]))
          .get();

  Future<List<InvoiceEntity>> getInvoicesByShift(String shiftId) =>
      (select(invoices)
            ..where((i) => i.shiftId.equals(shiftId))
            ..orderBy([(i) => OrderingTerm.desc(i.createdAt)]))
          .get();

  Future<List<InvoiceEntity>> getUnpaidInvoices() =>
      (select(invoices)
            ..where((i) => i.paymentStatus.isIn(['unpaid', 'partial']))
            ..orderBy([(i) => OrderingTerm.desc(i.createdAt)]))
          .get();

  Future<List<InvoiceEntity>> getInvoicesByDateRange(
    DateTime startDate,
    DateTime endDate,
  ) =>
      (select(invoices)
            ..where(
              (i) =>
                  i.createdAt.isBiggerOrEqualValue(startDate) &
                  i.createdAt.isSmallerThanValue(endDate),
            )
            ..orderBy([(i) => OrderingTerm.desc(i.createdAt)]))
          .get();

  Future<int> insertInvoice(InvoicesCompanion invoice) =>
      into(invoices).insert(invoice);

  Future<bool> updateInvoice(InvoicesCompanion invoice) =>
      update(invoices).replace(invoice as Insertable<InvoiceEntity>);

  Future<int> deleteInvoice(String id) =>
      (delete(invoices)..where((i) => i.id.equals(id))).go();

  // ==================== Invoice Items ====================

  Future<List<InvoiceItemEntity>> getInvoiceItems(String invoiceId) => (select(
    invoiceItems,
  )..where((ii) => ii.invoiceId.equals(invoiceId))).get();

  Future<int> insertInvoiceItem(InvoiceItemsCompanion item) =>
      into(invoiceItems).insert(item);

  Future<void> insertInvoiceItems(List<InvoiceItemsCompanion> items) async {
    await batch((batch) {
      batch.insertAll(invoiceItems, items);
    });
  }

  Future<int> deleteInvoiceItems(String invoiceId) => (delete(
    invoiceItems,
  )..where((ii) => ii.invoiceId.equals(invoiceId))).go();

  // ==================== Payments ====================

  Future<List<PaymentEntity>> getInvoicePayments(String invoiceId) =>
      (select(payments)..where((p) => p.invoiceId.equals(invoiceId))).get();

  Future<int> insertPayment(PaymentsCompanion payment) =>
      into(payments).insert(payment);

  Future<double> getTotalPaidForInvoice(String invoiceId) async {
    final paymentsList = await getInvoicePayments(invoiceId);
    return paymentsList.fold<double>(0.0, (sum, p) => sum + p.amount);
  }

  // ==================== Sales Returns ====================

  Future<List<SalesReturnEntity>> getAllReturns() => select(salesReturns).get();

  Future<List<SalesReturnEntity>> getReturnsByInvoice(String invoiceId) =>
      (select(
        salesReturns,
      )..where((r) => r.originalInvoiceId.equals(invoiceId))).get();

  Future<int> insertReturn(SalesReturnsCompanion returnData) =>
      into(salesReturns).insert(returnData);

  // ==================== Aggregations ====================

  Future<double> getTotalSalesForShift(String shiftId) async {
    final result = await customSelect(
      'SELECT SUM(total) as total FROM invoices WHERE shift_id = ?',
      variables: [Variable.withString(shiftId)],
    ).getSingle();
    return result.read<double?>('total') ?? 0;
  }

  Future<int> getInvoiceCountForShift(String shiftId) async {
    final list = await getInvoicesByShift(shiftId);
    return list.length;
  }
}
