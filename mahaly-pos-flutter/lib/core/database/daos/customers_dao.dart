/// ==================== Customers DAO ====================

import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/customers_table.dart';

part 'customers_dao.g.dart';

@DriftAccessor(tables: [Customers])
class CustomersDao extends DatabaseAccessor<AppDatabase>
    with _$CustomersDaoMixin {
  CustomersDao(super.db);

  Future<List<CustomerEntity>> getAllCustomers() => select(customers).get();

  Stream<List<CustomerEntity>> watchAllCustomers() => select(customers).watch();

  Stream<List<CustomerEntity>> watchActiveCustomers() =>
      (select(customers)..where((c) => c.isActive.equals(true))).watch();

  Future<CustomerEntity?> getCustomerById(String id) =>
      (select(customers)..where((c) => c.id.equals(id))).getSingleOrNull();

  Future<CustomerEntity?> getCustomerByPhone(String phone) => (select(
    customers,
  )..where((c) => c.phone.equals(phone))).getSingleOrNull();

  Future<List<CustomerEntity>> searchCustomers(String query) {
    return (select(customers)..where(
          (c) =>
              c.name.contains(query) |
              c.phone.contains(query) |
              c.email.contains(query),
        ))
        .get();
  }

  Future<List<CustomerEntity>> getCustomersWithBalance() {
    return (select(customers)
          ..where((c) => c.balance.isBiggerThanValue(0))
          ..orderBy([(c) => OrderingTerm.desc(c.balance)]))
        .get();
  }

  Future<int> insertCustomer(CustomersCompanion customer) =>
      into(customers).insert(customer);

  Future<bool> updateCustomer(CustomersCompanion customer) =>
      update(customers).replace(customer as Insertable<CustomerEntity>);

  Future<int> deleteCustomer(String id) =>
      (delete(customers)..where((c) => c.id.equals(id))).go();

  /// Update customer balance
  Future<void> updateBalance(String customerId, double newBalance) {
    return (update(customers)..where((c) => c.id.equals(customerId))).write(
      CustomersCompanion(balance: Value(newBalance)),
    );
  }
}
