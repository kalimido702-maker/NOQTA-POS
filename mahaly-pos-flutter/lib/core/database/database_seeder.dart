/// ==================== Database Seeder ====================
/// Seeds default data into the database (users, roles, etc.)
/// Matches Electron UserSeeder and RoleSeeder.

import 'package:drift/drift.dart';

import 'app_database.dart';
import '../logging/logger_service.dart';

/// Seeds default data into the database
class DatabaseSeeder {
  final AppDatabase _db;

  DatabaseSeeder(this._db);

  /// Run all seeders
  Future<void> seed() async {
    AppLogger.info('🌱 Running database seeders...');

    await _seedRoles();
    await _seedDefaultUser();

    AppLogger.info('✅ Database seeding completed');
  }

  /// Seed default roles
  Future<void> _seedRoles() async {
    final count = await _db.roles.count().getSingle();
    if (count > 0) {
      AppLogger.debug('Roles already exist, skipping seeder');
      return;
    }

    AppLogger.info('Seeding default roles...');

    // Admin role - full permissions
    await _db
        .into(_db.roles)
        .insert(
          RolesCompanion.insert(
            id: 'admin',
            name: 'مدير النظام',
            nameEn: 'admin',
            permissions:
                '{"invoices":["view","create","edit","delete","refund"],"products":["view","create","edit","delete","adjustStock"],"customers":["view","create","edit","delete"],"suppliers":["view","create","edit","delete"],"purchases":["view","create","edit","delete"],"employees":["view","create","edit","delete"],"reports":["view","export"],"settings":["view","edit"],"shifts":["view","create","close"]}',
            isDefault: const Value(true),
          ),
        );

    // Manager role
    await _db
        .into(_db.roles)
        .insert(
          RolesCompanion.insert(
            id: 'manager',
            name: 'مدير',
            nameEn: 'manager',
            permissions:
                '{"invoices":["view","create","edit","refund"],"products":["view","create","edit","adjustStock"],"customers":["view","create","edit"],"suppliers":["view","create","edit"],"purchases":["view","create","edit"],"employees":["view","edit"],"reports":["view","export"],"settings":["view"],"shifts":["view","create","close"]}',
            isDefault: const Value(true),
          ),
        );

    // Cashier role
    await _db
        .into(_db.roles)
        .insert(
          RolesCompanion.insert(
            id: 'cashier',
            name: 'كاشير',
            nameEn: 'cashier',
            permissions:
                '{"invoices":["view","create"],"products":["view"],"customers":["view","create"],"shifts":["view","create"]}',
            isDefault: const Value(true),
          ),
        );

    // Accountant role
    await _db
        .into(_db.roles)
        .insert(
          RolesCompanion.insert(
            id: 'accountant',
            name: 'محاسب',
            nameEn: 'accountant',
            permissions:
                '{"invoices":["view"],"products":["view"],"customers":["view"],"suppliers":["view"],"purchases":["view"],"reports":["view","export"],"shifts":["view"]}',
            isDefault: const Value(true),
          ),
        );

    AppLogger.info('✅ Created 4 default roles');
  }

  /// Seed default admin user
  Future<void> _seedDefaultUser() async {
    final count = await _db.users.count().getSingle();
    if (count > 0) {
      AppLogger.debug('Users already exist, skipping seeder');
      return;
    }

    AppLogger.info('Seeding default admin user...');

    await _db
        .into(_db.users)
        .insert(
          UsersCompanion.insert(
            id: '1',
            username: 'admin',
            password: 'admin123', // TODO: Hash password in production
            name: const Value('المدير العام'),
            roleId: const Value('admin'),
            isActive: const Value(true),
          ),
        );

    AppLogger.info(
      '✅ Admin user created (username: admin, password: admin123)',
    );
  }
}
