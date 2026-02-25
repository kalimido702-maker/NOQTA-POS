/// ==================== Shifts DAO ====================

import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/shifts_table.dart';

part 'shifts_dao.g.dart';

@DriftAccessor(tables: [Shifts, CashMovements])
class ShiftsDao extends DatabaseAccessor<AppDatabase> with _$ShiftsDaoMixin {
  ShiftsDao(super.db);

  // ==================== Shifts ====================

  Future<List<ShiftEntity>> getAllShifts() =>
      (select(shifts)..orderBy([(s) => OrderingTerm.desc(s.startTime)])).get();

  Stream<List<ShiftEntity>> watchAllShifts() => (select(
    shifts,
  )..orderBy([(s) => OrderingTerm.desc(s.startTime)])).watch();

  Future<ShiftEntity?> getShiftById(String id) =>
      (select(shifts)..where((s) => s.id.equals(id))).getSingleOrNull();

  Future<ShiftEntity?> getOpenShift() =>
      (select(shifts)..where((s) => s.status.equals('open'))).getSingleOrNull();

  Stream<ShiftEntity?> watchOpenShift() => (select(
    shifts,
  )..where((s) => s.status.equals('open'))).watchSingleOrNull();

  Future<List<ShiftEntity>> getShiftsByEmployee(String employeeId) =>
      (select(shifts)
            ..where((s) => s.employeeId.equals(employeeId))
            ..orderBy([(s) => OrderingTerm.desc(s.startTime)]))
          .get();

  Future<int> insertShift(ShiftsCompanion shift) => into(shifts).insert(shift);

  Future<bool> updateShift(ShiftsCompanion shift) =>
      update(shifts).replace(shift as Insertable<ShiftEntity>);

  Future<int> deleteShift(String id) =>
      (delete(shifts)..where((s) => s.id.equals(id))).go();

  /// Close a shift and update totals
  Future<void> closeShift({
    required String shiftId,
    required double closingBalance,
    required double expectedBalance,
    required double totalSales,
    required double totalReturns,
    required int invoiceCount,
    String? notes,
  }) async {
    await (update(shifts)..where((s) => s.id.equals(shiftId))).write(
      ShiftsCompanion(
        closingBalance: Value(closingBalance),
        expectedBalance: Value(expectedBalance),
        difference: Value(closingBalance - expectedBalance),
        totalSales: Value(totalSales),
        totalReturns: Value(totalReturns),
        invoiceCount: Value(invoiceCount),
        status: const Value('closed'),
        endTime: Value(DateTime.now()),
        notes: Value(notes),
      ),
    );
  }

  // ==================== Cash Movements ====================

  Future<List<CashMovementEntity>> getCashMovementsForShift(String shiftId) =>
      (select(cashMovements)
            ..where((cm) => cm.shiftId.equals(shiftId))
            ..orderBy([(cm) => OrderingTerm.desc(cm.createdAt)]))
          .get();

  Stream<List<CashMovementEntity>> watchCashMovementsForShift(String shiftId) =>
      (select(cashMovements)
            ..where((cm) => cm.shiftId.equals(shiftId))
            ..orderBy([(cm) => OrderingTerm.desc(cm.createdAt)]))
          .watch();

  Future<int> insertCashMovement(CashMovementsCompanion movement) =>
      into(cashMovements).insert(movement);

  Future<double> getTotalCashIn(String shiftId) async {
    final movements =
        await (select(cashMovements)..where(
              (cm) => cm.shiftId.equals(shiftId) & cm.type.equals('cash_in'),
            ))
            .get();
    return movements.fold<double>(0.0, (sum, m) => sum + m.amount);
  }

  Future<double> getTotalCashOut(String shiftId) async {
    final movements =
        await (select(cashMovements)..where(
              (cm) => cm.shiftId.equals(shiftId) & cm.type.equals('cash_out'),
            ))
            .get();
    return movements.fold<double>(0.0, (sum, m) => sum + m.amount);
  }
}
