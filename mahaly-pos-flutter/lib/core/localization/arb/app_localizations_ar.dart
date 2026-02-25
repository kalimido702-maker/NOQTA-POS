// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get usernameLabel => 'اسم المستخدم';

  @override
  String get usernameHint => 'أدخل اسم المستخدم';

  @override
  String get usernameRequired => 'اسم المستخدم مطلوب';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get passwordHint => 'أدخل كلمة المرور';

  @override
  String get passwordRequired => 'كلمة المرور مطلوبة';

  @override
  String get loginButton => 'تسجيل الدخول';

  @override
  String get activateLicense => 'تفعيل ترخيص';

  @override
  String get licenseKeyLabel => 'مفتاح الترخيص';

  @override
  String get licenseKeyHint => 'XXXX-XXXX-XXXX-XXXX';

  @override
  String get licenseKeyRequired => 'مفتاح الترخيص مطلوب';

  @override
  String get licenseDescription => 'أدخل مفتاح الترخيص لتفعيل التطبيق';

  @override
  String get activateButton => 'تفعيل';

  @override
  String get navPos => 'نقطة البيع';

  @override
  String get navProducts => 'المنتجات';

  @override
  String get navCustomers => 'العملاء';

  @override
  String get navInvoices => 'الفواتير';

  @override
  String get navReports => 'التقارير';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get appName => 'محلي';

  @override
  String get appDescription => 'نظام نقاط البيع المتكامل';

  @override
  String get general_yes => 'نعم';

  @override
  String get general_no => 'لا';

  @override
  String get general_ok => 'موافق';

  @override
  String get general_cancel => 'إلغاء';

  @override
  String get general_save => 'حفظ';

  @override
  String get general_delete => 'حذف';

  @override
  String get general_edit => 'تعديل';

  @override
  String get general_add => 'إضافة';

  @override
  String get general_search => 'بحث';

  @override
  String get general_filter => 'تصفية';

  @override
  String get general_refresh => 'تحديث';

  @override
  String get general_loading => 'جاري التحميل...';

  @override
  String get general_error => 'خطأ';

  @override
  String get general_success => 'تم بنجاح';

  @override
  String get general_warning => 'تحذير';

  @override
  String get general_info => 'معلومات';

  @override
  String get general_close => 'إغلاق';

  @override
  String get general_back => 'رجوع';

  @override
  String get general_next => 'التالي';

  @override
  String get general_previous => 'السابق';

  @override
  String get general_done => 'تم';

  @override
  String get general_confirm => 'تأكيد';

  @override
  String get general_retry => 'إعادة المحاولة';

  @override
  String get general_all => 'الكل';

  @override
  String get general_none => 'لا شيء';

  @override
  String get general_select => 'اختر';

  @override
  String get general_required => 'هذا الحقل مطلوب';

  @override
  String get general_optional => 'اختياري';

  @override
  String get general_noData => 'لا توجد بيانات';

  @override
  String get general_noResults => 'لا توجد نتائج';

  @override
  String get auth_login => 'تسجيل الدخول';

  @override
  String get auth_logout => 'تسجيل الخروج';

  @override
  String get auth_username => 'اسم المستخدم';

  @override
  String get auth_password => 'كلمة المرور';

  @override
  String get auth_rememberMe => 'تذكرني';

  @override
  String get auth_forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get auth_invalidCredentials => 'اسم المستخدم أو كلمة المرور غير صحيحة';

  @override
  String get auth_sessionExpired => 'انتهت صلاحية الجلسة';

  @override
  String get auth_licenseKey => 'مفتاح الترخيص';

  @override
  String get auth_activateLicense => 'تفعيل الترخيص';

  @override
  String get auth_invalidLicense => 'مفتاح الترخيص غير صالح';

  @override
  String get auth_licenseExpired => 'انتهت صلاحية الترخيص';

  @override
  String get nav_pos => 'نقطة البيع';

  @override
  String get nav_products => 'المنتجات';

  @override
  String get nav_categories => 'الأصناف';

  @override
  String get nav_invoices => 'الفواتير';

  @override
  String get nav_customers => 'العملاء';

  @override
  String get nav_employees => 'الموظفين';

  @override
  String get nav_expenses => 'المصروفات';

  @override
  String get nav_purchases => 'المشتريات';

  @override
  String get nav_suppliers => 'الموردين';

  @override
  String get nav_reports => 'التقارير';

  @override
  String get nav_settings => 'الإعدادات';

  @override
  String get pos_cart => 'عربة التسوق';

  @override
  String get pos_emptyCart => 'العربة فارغة';

  @override
  String get pos_addToCart => 'إضافة للسلة';

  @override
  String get pos_removeFromCart => 'إزالة من السلة';

  @override
  String get pos_quantity => 'الكمية';

  @override
  String get pos_price => 'السعر';

  @override
  String get pos_total => 'الإجمالي';

  @override
  String get pos_subtotal => 'المجموع الفرعي';

  @override
  String get pos_discount => 'الخصم';

  @override
  String pos_tax(String rate) {
    return 'ضريبة القيمة المضافة ($rate%)';
  }

  @override
  String get pos_grandTotal => 'الإجمالي النهائي';

  @override
  String get pos_checkout => 'إتمام عملية الشراء';

  @override
  String get pos_pay => 'دفع';

  @override
  String get pos_cash => 'نقدي';

  @override
  String get pos_card => 'بطاقة';

  @override
  String get pos_credit => 'آجل';

  @override
  String get pos_paidAmount => 'المبلغ المدفوع';

  @override
  String get pos_change => 'الباقي';

  @override
  String get pos_remaining => 'المتبقي';

  @override
  String get pos_printReceipt => 'طباعة الإيصال';

  @override
  String get pos_newSale => 'بيع جديد';

  @override
  String get pos_holdOrder => 'تعليق الطلب';

  @override
  String get pos_heldOrders => 'الطلبات المعلقة';

  @override
  String get shift_openShift => 'فتح الوردية';

  @override
  String get shift_closeShift => 'إغلاق الوردية';

  @override
  String get shift_currentShift => 'الوردية الحالية';

  @override
  String get shift_noActiveShift => 'لا توجد وردية مفتوحة';

  @override
  String get shift_openingBalance => 'الرصيد الافتتاحي';

  @override
  String get shift_closingBalance => 'الرصيد الختامي';

  @override
  String get shift_totalSales => 'إجمالي المبيعات';

  @override
  String get shift_totalReturns => 'إجمالي المرتجعات';

  @override
  String get shift_zReport => 'تقرير Z';

  @override
  String get products_name => 'اسم المنتج';

  @override
  String get products_barcode => 'الباركود';

  @override
  String get products_sku => 'رمز المنتج';

  @override
  String get products_category => 'الصنف';

  @override
  String get products_unit => 'وحدة القياس';

  @override
  String get products_costPrice => 'سعر التكلفة';

  @override
  String get products_salePrice => 'سعر البيع';

  @override
  String get products_stock => 'المخزون';

  @override
  String get products_lowStock => 'مخزون منخفض';

  @override
  String get products_outOfStock => 'نفذ المخزون';

  @override
  String get products_addProduct => 'إضافة منتج';

  @override
  String get products_editProduct => 'تعديل منتج';

  @override
  String get products_deleteProduct => 'حذف منتج';

  @override
  String get customers_name => 'اسم العميل';

  @override
  String get customers_phone => 'رقم الهاتف';

  @override
  String get customers_address => 'العنوان';

  @override
  String get customers_balance => 'الرصيد';

  @override
  String get customers_creditLimit => 'حد الائتمان';

  @override
  String get customers_addCustomer => 'إضافة عميل';

  @override
  String get customers_editCustomer => 'تعديل عميل';

  @override
  String get customers_noDebt => 'لا توجد مديونية';

  @override
  String get invoices_invoiceNumber => 'فاتورة رقم';

  @override
  String get invoices_date => 'التاريخ';

  @override
  String get invoices_customer => 'العميل';

  @override
  String get invoices_status => 'الحالة';

  @override
  String get invoices_paid => 'مدفوعة';

  @override
  String get invoices_unpaid => 'غير مدفوعة';

  @override
  String get invoices_partial => 'مدفوعة جزئياً';

  @override
  String get invoices_viewDetails => 'عرض التفاصيل';

  @override
  String get invoices_print => 'طباعة';

  @override
  String get invoices_return => 'مرتجع';

  @override
  String get expenses_addExpense => 'إضافة مصروف';

  @override
  String get expenses_category => 'التصنيف';

  @override
  String get expenses_amount => 'المبلغ';

  @override
  String get expenses_description => 'الوصف';

  @override
  String get expenses_date => 'التاريخ';

  @override
  String get reports_salesReport => 'تقرير المبيعات';

  @override
  String get reports_inventoryReport => 'تقرير المخزون';

  @override
  String get reports_customerReport => 'تقرير العملاء';

  @override
  String get reports_expenseReport => 'تقرير المصروفات';

  @override
  String get reports_profitReport => 'تقرير الأرباح';

  @override
  String get reports_dateFrom => 'من تاريخ';

  @override
  String get reports_dateTo => 'إلى تاريخ';

  @override
  String get reports_export => 'تصدير';

  @override
  String get reports_exportPdf => 'تصدير PDF';

  @override
  String get reports_exportExcel => 'تصدير Excel';

  @override
  String get settings_general => 'عام';

  @override
  String get settings_appearance => 'المظهر';

  @override
  String get settings_theme => 'السمة';

  @override
  String get settings_language => 'اللغة';

  @override
  String get settings_print => 'إعدادات الطباعة';

  @override
  String get settings_printer => 'الطابعة';

  @override
  String get settings_paperSize => 'حجم الورق';

  @override
  String get settings_backup => 'النسخ الاحتياطي';

  @override
  String get settings_restore => 'استعادة';

  @override
  String get settings_sync => 'المزامنة';

  @override
  String get settings_about => 'عن التطبيق';

  @override
  String get settings_version => 'الإصدار 1.0.0';

  @override
  String get print_testPrint => 'طباعة تجريبية';

  @override
  String get print_noPrinter => 'لم يتم العثور على طابعة';

  @override
  String get print_connecting => 'جاري الاتصال بالطابعة...';

  @override
  String get print_success => 'تمت الطباعة بنجاح';

  @override
  String get print_failed => 'فشلت الطباعة';

  @override
  String get receipt_invoiceNumber => 'رقم الفاتورة';

  @override
  String get receipt_date => 'التاريخ';

  @override
  String get receipt_time => 'الوقت';

  @override
  String get receipt_customer => 'العميل';

  @override
  String get receipt_seller => 'البائع';

  @override
  String get receipt_phone => 'هاتف';

  @override
  String get receipt_taxNumber => 'الرقم الضريبي';

  @override
  String get receipt_item => 'الصنف';

  @override
  String get receipt_quantity => 'الكمية';

  @override
  String get receipt_price => 'السعر';

  @override
  String get receipt_total => 'الإجمالي';

  @override
  String get receipt_subtotal => 'المجموع الفرعي';

  @override
  String get receipt_discount => 'الخصم';

  @override
  String get receipt_tax => 'ضريبة القيمة المضافة';

  @override
  String get receipt_grandTotal => 'الإجمالي';

  @override
  String get receipt_paidAmount => 'المدفوع';

  @override
  String get receipt_remainingAmount => 'المتبقي';

  @override
  String get receipt_changeAmount => 'الباقي للعميل';

  @override
  String get receipt_invoiceCash => 'فاتورة نقدية';

  @override
  String get receipt_invoiceCredit => 'فاتورة آجلة';

  @override
  String get receipt_invoiceInstallment => 'فاتورة تقسيط';

  @override
  String get receipt_paidFull => 'مدفوعة بالكامل';

  @override
  String get receipt_paidPartial => 'مدفوعة جزئياً';

  @override
  String get receipt_unpaid => 'غير مدفوعة';

  @override
  String get receipt_thankYou => 'شكراً لتعاملكم معنا';

  @override
  String get receipt_visitAgain => 'نتمنى أن نكون عند حسن ظنكم دائماً';

  @override
  String get receipt_currency => 'جنيه';

  @override
  String get receipt_priceType => 'نوع السعر';

  @override
  String get sync_syncing => 'جاري المزامنة...';

  @override
  String get sync_lastSync => 'آخر مزامنة';

  @override
  String get sync_syncNow => 'مزامنة الآن';

  @override
  String get sync_offline => 'غير متصل';

  @override
  String get sync_online => 'متصل';

  @override
  String get sync_pendingChanges => 'تغييرات معلقة';

  @override
  String get sync_conflict => 'تعارض في البيانات';

  @override
  String get validation_required => 'هذا الحقل مطلوب';

  @override
  String get validation_invalidEmail => 'البريد الإلكتروني غير صالح';

  @override
  String get validation_invalidPhone => 'رقم الهاتف غير صالح';

  @override
  String validation_minLength(int min) {
    return 'الحد الأدنى $min حرف';
  }

  @override
  String validation_maxLength(int max) {
    return 'الحد الأقصى $max حرف';
  }

  @override
  String get validation_invalidNumber => 'الرقم غير صالح';

  @override
  String get validation_positiveNumber => 'يجب أن يكون رقم موجب';

  @override
  String get error_networkError => 'لا يوجد اتصال بالإنترنت';

  @override
  String get error_serverError => 'خطأ في الخادم';

  @override
  String get error_unknownError => 'حدث خطأ غير متوقع';

  @override
  String get error_timeoutError => 'انتهت مهلة الاتصال';

  @override
  String get error_unauthorized => 'غير مصرح لك بالوصول';

  @override
  String get license_title => 'تفعيل التطبيق';

  @override
  String get license_subtitle => 'قم بتفعيل نسختك للاستمتاع بجميع المميزات';

  @override
  String get license_status => 'حالة الترخيص';

  @override
  String get license_activated => 'مُفعّل ✓';

  @override
  String get license_notActivated => 'غير مُفعّل';

  @override
  String get license_valid => 'الترخيص صالح';

  @override
  String get license_key => 'مفتاح الترخيص';

  @override
  String get license_keyHint => 'XXXX-XXXX-XXXX-XXXX';

  @override
  String get license_keyRequired => 'مفتاح الترخيص مطلوب';

  @override
  String get license_keyInvalid => 'مفتاح الترخيص غير صالح. يجب أن يكون 16 حرف';

  @override
  String get license_enterKey => 'أدخل مفتاح الترخيص لتفعيل التطبيق';

  @override
  String get license_customerName => 'اسم العميل (اختياري)';

  @override
  String get license_customerNameHint => 'أدخل اسمك أو اسم الشركة';

  @override
  String get license_activate => 'تفعيل الترخيص';

  @override
  String get license_activating => 'جاري التفعيل...';

  @override
  String get license_activatedSuccess => 'تم تفعيل الترخيص بنجاح! 🎉';

  @override
  String get license_activationFailed => 'فشل التفعيل';

  @override
  String get license_deviceId => 'معرّف الجهاز الخاص بك';

  @override
  String get license_verifying => 'جاري التحقق من الترخيص...';

  @override
  String get license_noLicense =>
      'لم يتم العثور على ترخيص. يرجى تفعيل التطبيق.';

  @override
  String get license_deviceMismatch =>
      'هذا الترخيص مسجل على جهاز آخر. يرجى التواصل مع الدعم الفني.';

  @override
  String get license_expired => 'انتهت صلاحية الترخيص. يرجى تجديد الاشتراك.';

  @override
  String get license_alreadyActivated => 'التطبيق مفعّل بالفعل على هذا الجهاز.';

  @override
  String get license_alreadyOnOther =>
      'هذا المفتاح مُفعّل بالفعل على جهاز آخر! للنقل إلى هذا الجهاز، تواصل مع الدعم الفني.';

  @override
  String get license_networkError =>
      'فشل الاتصال بالسيرفر. تأكد من اتصال الإنترنت.';

  @override
  String get license_transferTitle => 'نقل الترخيص لجهاز آخر';

  @override
  String get license_transferWarning =>
      'هذه العملية ستلغي تفعيل التطبيق على هذا الجهاز.';

  @override
  String get license_transferCode => 'كود التأكيد';

  @override
  String get license_transferCodeHint => 'أدخل كود التأكيد من الدعم الفني';

  @override
  String get license_deactivated =>
      'تم إلغاء تفعيل الترخيص. يمكنك الآن تفعيله على جهاز آخر.';

  @override
  String get license_notes_deviceBound =>
      'الترخيص مرتبط بجهاز واحد فقط ولا يمكن استخدامه على أجهزة متعددة';

  @override
  String get license_notes_transfer =>
      'في حالة تغيير الجهاز، تواصل معنا للحصول على كود نقل الترخيص';

  @override
  String get license_notes_keepSafe => 'احتفظ بمفتاح الترخيص في مكان آمن';

  @override
  String get license_notes_support =>
      'للدعم الفني: تواصل معنا عبر الواتساب أو البريد الإلكتروني';

  @override
  String get license_importantNotes => 'ملاحظات هامة';

  @override
  String get license_enterApp => 'الدخول للتطبيق';

  @override
  String get tab_refreshPage => 'تحديث الصفحة';

  @override
  String get tab_openNewPage => 'فتح صفحة جديدة';

  @override
  String get tab_pageUnderDevelopment => 'صفحة قيد التطوير';

  @override
  String get menu_mainPages => 'الصفحات الرئيسية';

  @override
  String get menu_management => 'الإدارة';

  @override
  String get menu_finance => 'المالية';

  @override
  String get menu_shiftsAndReturns => 'الورديات والمرتجعات';

  @override
  String get menu_restaurants => 'المطاعم';

  @override
  String get menu_whatsapp => 'الواتساب';

  @override
  String get menu_basicSettings => 'الإعدادات الأساسية';

  @override
  String get menu_system => 'النظام';

  @override
  String get page_pos => 'نقطة البيع';

  @override
  String get page_customers => 'العملاء';

  @override
  String get page_invoiceHistory => 'سجل الفواتير';

  @override
  String get page_reports => 'التقارير';

  @override
  String get page_inventory => 'المخزون';

  @override
  String get page_productCategories => 'أقسام المنتجات';

  @override
  String get page_suppliers => 'الموردين';

  @override
  String get page_purchases => 'المشتريات';

  @override
  String get page_employees => 'الموظفين';

  @override
  String get page_employeeAdvances => 'سُلف الموظفين';

  @override
  String get page_promotions => 'العروض والخصومات';

  @override
  String get page_installments => 'إدارة التقسيط';

  @override
  String get page_credit => 'إدارة الآجل';

  @override
  String get page_depositSources => 'مصادر الإيداعات';

  @override
  String get page_deposits => 'الإيداعات';

  @override
  String get page_expenseCategories => 'فئات المصروفات';

  @override
  String get page_expenses => 'المصروفات';

  @override
  String get page_shifts => 'إدارة الورديات';

  @override
  String get page_salesReturns => 'مرتجع المبيعات';

  @override
  String get page_purchaseReturns => 'مرتجع المشتريات';

  @override
  String get page_restaurant => 'الصالات والطاولات';

  @override
  String get page_whatsappManagement => 'إدارة الحسابات';

  @override
  String get page_whatsappCampaigns => 'الحملات التسويقية';

  @override
  String get page_units => 'وحدات القياس';

  @override
  String get page_priceTypes => 'أنواع التسعير';

  @override
  String get page_paymentMethods => 'طرق الدفع';

  @override
  String get page_settings => 'الإعدادات';

  @override
  String get page_rolesPermissions => 'الأدوار والصلاحيات';

  @override
  String get page_printSettings => 'إعدادات الطباعة';

  @override
  String get pos_addProducts => 'أضف منتجات للبدء';

  @override
  String pos_itemCount(int count) {
    return '$count منتج';
  }

  @override
  String get pos_clearCart => 'مسح العربة';

  @override
  String get pos_searchProducts => 'البحث عن منتج...';

  @override
  String get pos_allCategories => 'جميع الأقسام';

  @override
  String get pos_noCategory => 'بدون قسم';

  @override
  String get pos_add => 'إضافة';

  @override
  String get pos_outOfStock => 'نفذت الكمية';

  @override
  String pos_stockRemaining(int count) {
    return 'متبقي $count';
  }

  @override
  String get pos_priceType => 'نوع السعر';

  @override
  String get pos_selectPriceType => 'اختر نوع السعر';

  @override
  String get pos_suspendOrder => 'تعليق الطلب';

  @override
  String get pos_resumeOrder => 'استئناف طلب';

  @override
  String get pos_pendingOrders => 'الطلبات المعلقة';

  @override
  String get pos_addCustomer => 'إضافة عميل';

  @override
  String get pos_selectCustomer => 'اختر عميل';

  @override
  String get pos_cashCustomer => 'عميل نقدي';

  @override
  String get pos_paymentMethod => 'طريقة الدفع';

  @override
  String get pos_installment => 'تقسيط';

  @override
  String get pos_splitPayment => 'دفع مقسم';

  @override
  String get pos_saveInvoice => 'حفظ الفاتورة';

  @override
  String get pos_saveAndPrint => 'حفظ وطباعة';

  @override
  String get pos_quote => 'عرض سعر';

  @override
  String get pos_discountPercent => 'نسبة الخصم';

  @override
  String get pos_discountAmount => 'قيمة الخصم';

  @override
  String pos_includeTax(String rate) {
    return 'شامل الضريبة ($rate%)';
  }

  @override
  String get pos_products => 'المنتجات';

  @override
  String get pos_noProducts => 'لا توجد منتجات';

  @override
  String get pos_confirmClear => 'هل تريد مسح العربة؟';

  @override
  String get pos_orderSuspended => 'تم تعليق الطلب';

  @override
  String get pos_orderResumed => 'تم استئناف الطلب';

  @override
  String get pos_invoiceSaved => 'تم حفظ الفاتورة بنجاح';

  @override
  String get pos_save => 'حفظ';

  @override
  String get pos_customer => 'العميل';

  @override
  String get pos_installmentMonths => 'عدد الأقساط';

  @override
  String get pos_months => 'شهر';

  @override
  String get pos_downPayment => 'المقدم';

  @override
  String get pos_monthlyInstallment => 'القسط الشهري';

  @override
  String get pos_addPayment => 'إضافة دفعة';

  @override
  String get pos_fullyPaid => 'تم الدفع بالكامل';

  @override
  String get pos_remainingAmount => 'المبلغ المتبقي';

  @override
  String get pos_selectUnit => 'اختر الوحدة';

  @override
  String get pos_unitPrice => 'سعر الوحدة';

  @override
  String get pos_conversionRate => 'معامل التحويل';

  @override
  String get pos_promotions => 'العروض';

  @override
  String get pos_applyPromotion => 'تطبيق العرض';

  @override
  String get pos_noPromotions => 'لا توجد عروض متاحة';

  @override
  String get pos_promotionApplied => 'تم تطبيق العرض';

  @override
  String get pos_deletePendingOrder => 'حذف الطلب المعلق';

  @override
  String get pos_resumePendingOrder => 'استئناف الطلب';

  @override
  String get customer_name => 'اسم العميل';

  @override
  String get customer_phone => 'رقم الهاتف';

  @override
  String get customer_address => 'العنوان';

  @override
  String get customer_initialBalance => 'الرصيد الافتتاحي';

  @override
  String get customer_initialBalanceHint => 'رصيد مستحق على العميل';

  @override
  String get products_noCategory => 'بدون صنف';

  @override
  String get products_description => 'الوصف';

  @override
  String get products_minStock => 'الحد الأدنى للمخزون';

  @override
  String get products_trackStock => 'تتبع المخزون';

  @override
  String get products_isActive => 'منتج نشط';

  @override
  String get products_invalidPrice => 'سعر غير صالح';

  @override
  String get invoices_noInvoices => 'لا توجد فواتير';

  @override
  String get customers_noCustomers => 'لا يوجد عملاء';

  @override
  String get customers_noPhone => 'بدون رقم';

  @override
  String get customers_debit => 'مدين';

  @override
  String get categories_title => 'الأقسام';

  @override
  String get categories_noCategories => 'لا توجد أقسام';

  @override
  String get categories_addCategory => 'إضافة قسم';

  @override
  String get categories_editCategory => 'تعديل قسم';

  @override
  String get categories_deleteCategory => 'حذف قسم';

  @override
  String get categories_name => 'اسم القسم (EN)';

  @override
  String get categories_nameAr => 'اسم القسم (AR)';

  @override
  String get shifts_title => 'الورديات';

  @override
  String get shifts_manage => 'إدارة الورديات وفتح/إغلاق';

  @override
  String get shifts_noShifts => 'لا توجد ورديات';

  @override
  String get shifts_noActiveShift => 'لا توجد وردية مفتوحة';

  @override
  String get shifts_openShift => 'فتح وردية';

  @override
  String get shifts_closeShift => 'إغلاق الوردية';

  @override
  String get shifts_active => 'نشطة';

  @override
  String get shifts_startTime => 'وقت البداية';

  @override
  String get shifts_totalSales => 'إجمالي المبيعات';

  @override
  String get shifts_invoiceCount => 'عدد الفواتير';

  @override
  String get shifts_invoices => 'فاتورة';

  @override
  String get shifts_openingBalance => 'الرصيد الافتتاحي';

  @override
  String get shifts_closingBalance => 'الرصيد الختامي';

  @override
  String get settings_printDesc => 'الطابعة وحجم الورق';

  @override
  String get settings_tax => 'إعدادات الضريبة';

  @override
  String get settings_taxDesc => 'نسبة الضريبة وإعداداتها';

  @override
  String get settings_storeInfo => 'بيانات المتجر';

  @override
  String get settings_storeInfoDesc => 'اسم المحل والعنوان والهاتف';

  @override
  String get reports_dailySummary => 'ملخص اليوم';

  @override
  String get reports_dailySummaryDesc => 'مبيعات اليوم والإحصائيات';

  @override
  String get reports_salesReportDesc => 'تحليل المبيعات حسب الفترة';

  @override
  String get reports_productsReport => 'تقرير المنتجات';

  @override
  String get reports_productsReportDesc => 'الأكثر مبيعاً والمخزون';

  @override
  String get reports_customersReport => 'تقرير العملاء';

  @override
  String get reports_customersReportDesc => 'أرصدة العملاء والمديونيات';

  @override
  String get reports_totalSales => 'إجمالي المبيعات';

  @override
  String get reports_invoiceCount => 'عدد الفواتير';

  @override
  String get reports_cashSales => 'مبيعات نقدية';

  @override
  String get reports_creditSales => 'مبيعات آجلة';

  @override
  String get reports_paymentBreakdown => 'توزيع المدفوعات';

  @override
  String get reports_cashInvoices => 'فواتير نقدية';

  @override
  String get reports_creditInvoices => 'فواتير آجلة';

  @override
  String get reports_recentInvoices => 'آخر الفواتير';

  @override
  String get reports_averageSale => 'متوسط البيع';

  @override
  String get reports_invoicesList => 'قائمة الفواتير';

  @override
  String get reports_date => 'التاريخ';

  @override
  String get reports_total => 'الإجمالي';

  @override
  String get reports_status => 'الحالة';

  @override
  String get general_confirmDelete => 'هل أنت متأكد من الحذف؟';

  @override
  String get general_comingSoon => 'قريباً';

  @override
  String get inventory_title => 'إدارة المخزون';

  @override
  String get inventory_stockReport => 'جرد المخزون';

  @override
  String get inventory_printBarcode => 'طباعة الباركود';

  @override
  String get inventory_export => 'تصدير';

  @override
  String get inventory_import => 'استيراد';

  @override
  String get inventory_totalProducts => 'إجمالي المنتجات';

  @override
  String get inventory_stockValue => 'قيمة المخزون';

  @override
  String get inventory_outOfStock => 'منتجات نفذت';

  @override
  String get inventory_lowStock => 'مخزون قليل';

  @override
  String get inventory_available => 'متوفر';

  @override
  String get inventory_searchProduct => 'البحث عن منتج...';

  @override
  String get inventory_allCategories => 'كل الأقسام';

  @override
  String get inventory_noProducts => 'لا توجد منتجات';

  @override
  String get inventory_generateBarcode => 'توليد';

  @override
  String get inventory_multipleUnits => 'وحدات متعددة';

  @override
  String get inventory_basePrices => 'الأسعار الأساسية';

  @override
  String get inventory_productImage => 'صورة المنتج';

  @override
  String get products_basicInfo => 'المعلومات الأساسية';

  @override
  String get products_pricingTab => 'الأسعار والصورة';

  @override
  String get products_unitsTab => 'الوحدات المتعددة';

  @override
  String get products_nameAr => 'الاسم بالعربي';

  @override
  String get products_nameEn => 'الاسم بالإنجليزي';
}
