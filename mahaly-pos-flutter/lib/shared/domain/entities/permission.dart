/// ==================== Permission Model ====================
/// Model for permission definition.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'permission.freezed.dart';
part 'permission.g.dart';

@freezed
class Permission with _$Permission {
  const factory Permission({
    required String code,
    required String nameAr,
    String? nameEn,
    required String category,
    @Default(false) bool autoGrant,
    @Default(false) bool isCore,
    String? description,
  }) = _Permission;

  factory Permission.fromJson(Map<String, dynamic> json) =>
      _$PermissionFromJson(json);
}

/// Permission category for grouping
enum PermissionCategory {
  pos('POS', 'نقطة البيع'),
  inventory('Inventory', 'المخزون'),
  sales('Sales', 'المبيعات'),
  customers('Customers', 'العملاء'),
  employees('Employees', 'الموظفين'),
  finance('Finance', 'المالية'),
  purchases('Purchases', 'المشتريات'),
  reports('Reports', 'التقارير'),
  settings('Settings', 'الإعدادات'),
  system('System', 'النظام');

  final String code;
  final String nameAr;

  const PermissionCategory(this.code, this.nameAr);
}
