/// ==================== Permission Constants ====================
/// All permission definitions for the application.
/// EVERY UI element must reference a permission from here.

import 'package:mahaly_pos/shared/domain/entities/permission.dart';

class Permissions {
  Permissions._();

  // ==================== System ====================

  static const systemLogin = Permission(
    code: 'system.login',
    nameAr: 'تسجيل الدخول',
    category: 'System',
    autoGrant: true,
    isCore: true,
  );

  static const systemViewDashboard = Permission(
    code: 'system.view_dashboard',
    nameAr: 'عرض لوحة التحكم',
    category: 'System',
    autoGrant: true,
    isCore: true,
  );

  static const systemManageSettings = Permission(
    code: 'system.manage_settings',
    nameAr: 'إدارة الإعدادات',
    category: 'System',
    autoGrant: false,
  );

  static const systemManageUsers = Permission(
    code: 'system.manage_users',
    nameAr: 'إدارة المستخدمين',
    category: 'System',
    autoGrant: false,
  );

  // ==================== POS ====================

  static const posView = Permission(
    code: 'pos.view',
    nameAr: 'عرض نقطة البيع',
    category: 'POS',
    autoGrant: true,
    isCore: true,
  );

  static const posCreateInvoice = Permission(
    code: 'pos.create_invoice',
    nameAr: 'إنشاء فاتورة',
    category: 'POS',
    autoGrant: false,
  );

  static const posEditInvoice = Permission(
    code: 'pos.edit_invoice',
    nameAr: 'تعديل فاتورة',
    category: 'POS',
    autoGrant: false,
  );

  static const posDeleteInvoice = Permission(
    code: 'pos.delete_invoice',
    nameAr: 'حذف فاتورة',
    category: 'POS',
    autoGrant: false,
  );

  static const posApplyDiscount = Permission(
    code: 'pos.apply_discount',
    nameAr: 'تطبيق خصم',
    category: 'POS',
    autoGrant: false,
  );

  static const posModifyPrice = Permission(
    code: 'pos.modify_price',
    nameAr: 'تعديل السعر',
    category: 'POS',
    autoGrant: false,
  );

  static const posViewHistory = Permission(
    code: 'pos.view_history',
    nameAr: 'عرض سجل الفواتير',
    category: 'POS',
    autoGrant: true,
  );

  // ==================== Inventory ====================

  static const inventoryView = Permission(
    code: 'inventory.view',
    nameAr: 'عرض المخزون',
    category: 'Inventory',
    autoGrant: true,
  );

  static const inventoryCreateProduct = Permission(
    code: 'inventory.create_product',
    nameAr: 'إضافة منتج',
    category: 'Inventory',
    autoGrant: false,
  );

  static const inventoryEditProduct = Permission(
    code: 'inventory.edit_product',
    nameAr: 'تعديل منتج',
    category: 'Inventory',
    autoGrant: false,
  );

  static const inventoryDeleteProduct = Permission(
    code: 'inventory.delete_product',
    nameAr: 'حذف منتج',
    category: 'Inventory',
    autoGrant: false,
  );

  static const inventoryManageCategories = Permission(
    code: 'inventory.manage_categories',
    nameAr: 'إدارة الأصناف',
    category: 'Inventory',
    autoGrant: false,
  );

  static const inventoryAdjustStock = Permission(
    code: 'inventory.adjust_stock',
    nameAr: 'تعديل الكمية',
    category: 'Inventory',
    autoGrant: false,
  );

  // ==================== Sales ====================

  static const salesViewInvoices = Permission(
    code: 'sales.view_invoices',
    nameAr: 'عرض الفواتير',
    category: 'Sales',
    autoGrant: true,
  );

  static const salesCreateReturn = Permission(
    code: 'sales.create_return',
    nameAr: 'إنشاء مرتجع',
    category: 'Sales',
    autoGrant: false,
  );

  static const salesPrintInvoice = Permission(
    code: 'sales.print_invoice',
    nameAr: 'طباعة فاتورة',
    category: 'Sales',
    autoGrant: true,
  );

  // ==================== Customers ====================

  static const customersView = Permission(
    code: 'customers.view',
    nameAr: 'عرض العملاء',
    category: 'Customers',
    autoGrant: true,
  );

  static const customersCreate = Permission(
    code: 'customers.create',
    nameAr: 'إضافة عميل',
    category: 'Customers',
    autoGrant: false,
  );

  static const customersEdit = Permission(
    code: 'customers.edit',
    nameAr: 'تعديل عميل',
    category: 'Customers',
    autoGrant: false,
  );

  static const customersDelete = Permission(
    code: 'customers.delete',
    nameAr: 'حذف عميل',
    category: 'Customers',
    autoGrant: false,
  );

  static const customersViewBalance = Permission(
    code: 'customers.view_balance',
    nameAr: 'عرض الأرصدة',
    category: 'Customers',
    autoGrant: true,
  );

  static const customersManagePayments = Permission(
    code: 'customers.manage_payments',
    nameAr: 'إدارة المدفوعات',
    category: 'Customers',
    autoGrant: false,
  );

  // ==================== Employees ====================

  static const employeesView = Permission(
    code: 'employees.view',
    nameAr: 'عرض الموظفين',
    category: 'Employees',
    autoGrant: true,
  );

  static const employeesCreate = Permission(
    code: 'employees.create',
    nameAr: 'إضافة موظف',
    category: 'Employees',
    autoGrant: false,
  );

  static const employeesEdit = Permission(
    code: 'employees.edit',
    nameAr: 'تعديل موظف',
    category: 'Employees',
    autoGrant: false,
  );

  static const employeesDelete = Permission(
    code: 'employees.delete',
    nameAr: 'حذف موظف',
    category: 'Employees',
    autoGrant: false,
  );

  static const employeesManageRoles = Permission(
    code: 'employees.manage_roles',
    nameAr: 'إدارة الصلاحيات',
    category: 'Employees',
    autoGrant: false,
  );

  // ==================== Finance ====================

  static const financeViewReports = Permission(
    code: 'finance.view_reports',
    nameAr: 'عرض التقارير المالية',
    category: 'Finance',
    autoGrant: false, // Sensitive data
  );

  static const financeManageExpenses = Permission(
    code: 'finance.manage_expenses',
    nameAr: 'إدارة المصروفات',
    category: 'Finance',
    autoGrant: false,
  );

  static const financeManageCash = Permission(
    code: 'finance.manage_cash',
    nameAr: 'إدارة الخزنة',
    category: 'Finance',
    autoGrant: false,
  );

  static const financeOpenShift = Permission(
    code: 'finance.open_shift',
    nameAr: 'فتح وردية',
    category: 'Finance',
    autoGrant: false,
  );

  static const financeCloseShift = Permission(
    code: 'finance.close_shift',
    nameAr: 'إغلاق وردية',
    category: 'Finance',
    autoGrant: false,
  );

  // ==================== Purchases ====================

  static const purchasesView = Permission(
    code: 'purchases.view',
    nameAr: 'عرض المشتريات',
    category: 'Purchases',
    autoGrant: true,
  );

  static const purchasesCreate = Permission(
    code: 'purchases.create',
    nameAr: 'إنشاء مشتريات',
    category: 'Purchases',
    autoGrant: false,
  );

  static const purchasesEdit = Permission(
    code: 'purchases.edit',
    nameAr: 'تعديل مشتريات',
    category: 'Purchases',
    autoGrant: false,
  );

  static const purchasesDelete = Permission(
    code: 'purchases.delete',
    nameAr: 'حذف مشتريات',
    category: 'Purchases',
    autoGrant: false,
  );

  static const purchasesManageSuppliers = Permission(
    code: 'purchases.manage_suppliers',
    nameAr: 'إدارة الموردين',
    category: 'Purchases',
    autoGrant: false,
  );

  // ==================== Reports ====================

  static const reportsViewBasic = Permission(
    code: 'reports.view_basic',
    nameAr: 'عرض التقارير الأساسية',
    category: 'Reports',
    autoGrant: true,
  );

  static const reportsViewAdvanced = Permission(
    code: 'reports.view_advanced',
    nameAr: 'عرض التقارير المتقدمة',
    category: 'Reports',
    autoGrant: false,
  );

  static const reportsExport = Permission(
    code: 'reports.export',
    nameAr: 'تصدير التقارير',
    category: 'Reports',
    autoGrant: false,
  );

  static const reportsViewZReport = Permission(
    code: 'reports.view_z_report',
    nameAr: 'عرض تقرير Z',
    category: 'Reports',
    autoGrant: false,
  );

  // ==================== All Permissions List ====================

  static const List<Permission> all = [
    // System
    systemLogin,
    systemViewDashboard,
    systemManageSettings,
    systemManageUsers,

    // POS
    posView,
    posCreateInvoice,
    posEditInvoice,
    posDeleteInvoice,
    posApplyDiscount,
    posModifyPrice,
    posViewHistory,

    // Inventory
    inventoryView,
    inventoryCreateProduct,
    inventoryEditProduct,
    inventoryDeleteProduct,
    inventoryManageCategories,
    inventoryAdjustStock,

    // Sales
    salesViewInvoices,
    salesCreateReturn,
    salesPrintInvoice,

    // Customers
    customersView,
    customersCreate,
    customersEdit,
    customersDelete,
    customersViewBalance,
    customersManagePayments,

    // Employees
    employeesView,
    employeesCreate,
    employeesEdit,
    employeesDelete,
    employeesManageRoles,

    // Finance
    financeViewReports,
    financeManageExpenses,
    financeManageCash,
    financeOpenShift,
    financeCloseShift,

    // Purchases
    purchasesView,
    purchasesCreate,
    purchasesEdit,
    purchasesDelete,
    purchasesManageSuppliers,

    // Reports
    reportsViewBasic,
    reportsViewAdvanced,
    reportsExport,
    reportsViewZReport,
  ];

  /// Get permissions by category
  static List<Permission> byCategory(String category) {
    return all.where((p) => p.category == category).toList();
  }

  /// Get all auto-granted permissions
  static List<Permission> get autoGranted {
    return all.where((p) => p.autoGrant).toList();
  }

  /// Get all non-auto-granted permissions
  static List<Permission> get requiresGrant {
    return all.where((p) => !p.autoGrant).toList();
  }
}
