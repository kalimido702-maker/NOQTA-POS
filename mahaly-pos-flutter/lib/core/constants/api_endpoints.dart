/// ==================== API Endpoints ====================
/// All API endpoint paths. Base URL is configured separately.

class ApiEndpoints {
  ApiEndpoints._();

  // ==================== Base ====================
  static const String baseUrl = 'https://api.example.com/v1'; // TODO: Update

  // ==================== Auth ====================
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';
  static const String validateLicense = '/auth/validate-license';
  static const String activateLicense = '/auth/activate-license';

  // ==================== Sync ====================
  static const String syncPull = '/sync/pull';
  static const String syncPush = '/sync/push';
  static const String syncBatchPush = '/sync/batch-push';
  static const String syncPullChanges = '/sync/pull-changes';
  static const String syncStatus = '/sync/status';

  // ==================== WebSocket ====================
  static const String wsPath = '/ws';

  // ==================== Products ====================
  static const String products = '/products';
  static String product(String id) => '/products/$id';
  static const String productCategories = '/product-categories';
  static const String productUnits = '/product-units';

  // ==================== Invoices ====================
  static const String invoices = '/invoices';
  static String invoice(String id) => '/invoices/$id';
  static const String invoiceItems = '/invoice-items';

  // ==================== Customers ====================
  static const String customers = '/customers';
  static String customer(String id) => '/customers/$id';
  static String customerPayments(String id) => '/customers/$id/payments';

  // ==================== Employees ====================
  static const String employees = '/employees';
  static String employee(String id) => '/employees/$id';

  // ==================== Shifts ====================
  static const String shifts = '/shifts';
  static String shift(String id) => '/shifts/$id';
  static String shiftClose(String id) => '/shifts/$id/close';

  // ==================== Cash Movements ====================
  static const String cashMovements = '/cash-movements';

  // ==================== Expenses ====================
  static const String expenses = '/expenses';
  static const String expenseCategories = '/expense-categories';

  // ==================== Purchases ====================
  static const String purchases = '/purchases';
  static const String suppliers = '/suppliers';

  // ==================== Reports ====================
  static const String reportSales = '/reports/sales';
  static const String reportInventory = '/reports/inventory';
  static const String reportCustomers = '/reports/customers';
  static const String reportZReport = '/reports/z-report';
}
