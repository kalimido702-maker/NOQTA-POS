/// ==================== Users DAO ====================

import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/users_table.dart';

part 'users_dao.g.dart';

@DriftAccessor(tables: [Users, Roles, Employees])
class UsersDao extends DatabaseAccessor<AppDatabase> with _$UsersDaoMixin {
  UsersDao(super.db);

  // ==================== Users ====================

  Future<List<UserEntity>> getAllUsers() => select(users).get();

  Stream<List<UserEntity>> watchAllUsers() => select(users).watch();

  Future<UserEntity?> getUserById(String id) =>
      (select(users)..where((u) => u.id.equals(id))).getSingleOrNull();

  Future<UserEntity?> getUserByUsername(String username) => (select(
    users,
  )..where((u) => u.username.equals(username))).getSingleOrNull();

  /// Authenticate user locally - for offline login
  /// Returns user if credentials match, null otherwise
  Future<UserEntity?> authenticateLocal({
    required String username,
    required String password,
  }) async {
    final user =
        await (select(users)
              ..where((u) => u.username.equals(username))
              ..where((u) => u.password.equals(password))
              ..where((u) => u.isActive.equals(true)))
            .getSingleOrNull();

    return user;
  }

  /// Save or update user from remote login (cache for offline)
  Future<void> saveUserFromRemote({
    required String id,
    required String username,
    required String password, // Should be hashed
    String? name,
    String? roleId,
  }) async {
    final existing = await getUserByUsername(username);

    if (existing != null) {
      // Update existing user
      await (update(users)..where((u) => u.username.equals(username))).write(
        UsersCompanion(
          password: Value(password),
          name: Value(name),
          roleId: Value(roleId),
          updatedAt: Value(DateTime.now()),
          syncStatus: const Value('synced'),
        ),
      );
    } else {
      // Insert new user
      await into(users).insert(
        UsersCompanion(
          id: Value(id),
          username: Value(username),
          password: Value(password),
          name: Value(name),
          roleId: Value(roleId),
          isActive: const Value(true),
          syncStatus: const Value('synced'),
        ),
      );
    }
  }

  Future<int> insertUser(UsersCompanion user) => into(users).insert(user);

  Future<bool> updateUser(UsersCompanion user) =>
      update(users).replace(user as Insertable<UserEntity>);

  Future<int> deleteUser(String id) =>
      (delete(users)..where((u) => u.id.equals(id))).go();

  // ==================== Roles ====================

  Future<List<RoleEntity>> getAllRoles() => select(roles).get();

  Future<RoleEntity?> getRoleById(String id) =>
      (select(roles)..where((r) => r.id.equals(id))).getSingleOrNull();

  // ==================== Employees ====================

  Future<List<EmployeeEntity>> getAllEmployees() => select(employees).get();

  Stream<List<EmployeeEntity>> watchActiveEmployees() =>
      (select(employees)..where((e) => e.isActive.equals(true))).watch();

  Future<EmployeeEntity?> getEmployeeById(String id) =>
      (select(employees)..where((e) => e.id.equals(id))).getSingleOrNull();

  Future<int> insertEmployee(EmployeesCompanion employee) =>
      into(employees).insert(employee);

  Future<int> deleteEmployee(String id) =>
      (delete(employees)..where((e) => e.id.equals(id))).go();
}
