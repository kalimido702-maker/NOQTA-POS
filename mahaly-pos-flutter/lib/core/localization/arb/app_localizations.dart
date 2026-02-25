import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'arb/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('ar')];

  /// No description provided for @usernameLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم المستخدم'**
  String get usernameLabel;

  /// No description provided for @usernameHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل اسم المستخدم'**
  String get usernameHint;

  /// No description provided for @usernameRequired.
  ///
  /// In ar, this message translates to:
  /// **'اسم المستخدم مطلوب'**
  String get usernameRequired;

  /// No description provided for @passwordLabel.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get passwordLabel;

  /// No description provided for @passwordHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل كلمة المرور'**
  String get passwordHint;

  /// No description provided for @passwordRequired.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور مطلوبة'**
  String get passwordRequired;

  /// No description provided for @loginButton.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get loginButton;

  /// No description provided for @activateLicense.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل ترخيص'**
  String get activateLicense;

  /// No description provided for @licenseKeyLabel.
  ///
  /// In ar, this message translates to:
  /// **'مفتاح الترخيص'**
  String get licenseKeyLabel;

  /// No description provided for @licenseKeyHint.
  ///
  /// In ar, this message translates to:
  /// **'XXXX-XXXX-XXXX-XXXX'**
  String get licenseKeyHint;

  /// No description provided for @licenseKeyRequired.
  ///
  /// In ar, this message translates to:
  /// **'مفتاح الترخيص مطلوب'**
  String get licenseKeyRequired;

  /// No description provided for @licenseDescription.
  ///
  /// In ar, this message translates to:
  /// **'أدخل مفتاح الترخيص لتفعيل التطبيق'**
  String get licenseDescription;

  /// No description provided for @activateButton.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل'**
  String get activateButton;

  /// No description provided for @navPos.
  ///
  /// In ar, this message translates to:
  /// **'نقطة البيع'**
  String get navPos;

  /// No description provided for @navProducts.
  ///
  /// In ar, this message translates to:
  /// **'المنتجات'**
  String get navProducts;

  /// No description provided for @navCustomers.
  ///
  /// In ar, this message translates to:
  /// **'العملاء'**
  String get navCustomers;

  /// No description provided for @navInvoices.
  ///
  /// In ar, this message translates to:
  /// **'الفواتير'**
  String get navInvoices;

  /// No description provided for @navReports.
  ///
  /// In ar, this message translates to:
  /// **'التقارير'**
  String get navReports;

  /// No description provided for @navSettings.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get navSettings;

  /// No description provided for @appName.
  ///
  /// In ar, this message translates to:
  /// **'محلي'**
  String get appName;

  /// No description provided for @appDescription.
  ///
  /// In ar, this message translates to:
  /// **'نظام نقاط البيع المتكامل'**
  String get appDescription;

  /// No description provided for @general_yes.
  ///
  /// In ar, this message translates to:
  /// **'نعم'**
  String get general_yes;

  /// No description provided for @general_no.
  ///
  /// In ar, this message translates to:
  /// **'لا'**
  String get general_no;

  /// No description provided for @general_ok.
  ///
  /// In ar, this message translates to:
  /// **'موافق'**
  String get general_ok;

  /// No description provided for @general_cancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get general_cancel;

  /// No description provided for @general_save.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get general_save;

  /// No description provided for @general_delete.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get general_delete;

  /// No description provided for @general_edit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get general_edit;

  /// No description provided for @general_add.
  ///
  /// In ar, this message translates to:
  /// **'إضافة'**
  String get general_add;

  /// No description provided for @general_search.
  ///
  /// In ar, this message translates to:
  /// **'بحث'**
  String get general_search;

  /// No description provided for @general_filter.
  ///
  /// In ar, this message translates to:
  /// **'تصفية'**
  String get general_filter;

  /// No description provided for @general_refresh.
  ///
  /// In ar, this message translates to:
  /// **'تحديث'**
  String get general_refresh;

  /// No description provided for @general_loading.
  ///
  /// In ar, this message translates to:
  /// **'جاري التحميل...'**
  String get general_loading;

  /// No description provided for @general_error.
  ///
  /// In ar, this message translates to:
  /// **'خطأ'**
  String get general_error;

  /// No description provided for @general_success.
  ///
  /// In ar, this message translates to:
  /// **'تم بنجاح'**
  String get general_success;

  /// No description provided for @general_warning.
  ///
  /// In ar, this message translates to:
  /// **'تحذير'**
  String get general_warning;

  /// No description provided for @general_info.
  ///
  /// In ar, this message translates to:
  /// **'معلومات'**
  String get general_info;

  /// No description provided for @general_close.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get general_close;

  /// No description provided for @general_back.
  ///
  /// In ar, this message translates to:
  /// **'رجوع'**
  String get general_back;

  /// No description provided for @general_next.
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get general_next;

  /// No description provided for @general_previous.
  ///
  /// In ar, this message translates to:
  /// **'السابق'**
  String get general_previous;

  /// No description provided for @general_done.
  ///
  /// In ar, this message translates to:
  /// **'تم'**
  String get general_done;

  /// No description provided for @general_confirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد'**
  String get general_confirm;

  /// No description provided for @general_retry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get general_retry;

  /// No description provided for @general_all.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get general_all;

  /// No description provided for @general_none.
  ///
  /// In ar, this message translates to:
  /// **'لا شيء'**
  String get general_none;

  /// No description provided for @general_select.
  ///
  /// In ar, this message translates to:
  /// **'اختر'**
  String get general_select;

  /// No description provided for @general_required.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحقل مطلوب'**
  String get general_required;

  /// No description provided for @general_optional.
  ///
  /// In ar, this message translates to:
  /// **'اختياري'**
  String get general_optional;

  /// No description provided for @general_noData.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد بيانات'**
  String get general_noData;

  /// No description provided for @general_noResults.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج'**
  String get general_noResults;

  /// No description provided for @auth_login.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get auth_login;

  /// No description provided for @auth_logout.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get auth_logout;

  /// No description provided for @auth_username.
  ///
  /// In ar, this message translates to:
  /// **'اسم المستخدم'**
  String get auth_username;

  /// No description provided for @auth_password.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get auth_password;

  /// No description provided for @auth_rememberMe.
  ///
  /// In ar, this message translates to:
  /// **'تذكرني'**
  String get auth_rememberMe;

  /// No description provided for @auth_forgotPassword.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة المرور؟'**
  String get auth_forgotPassword;

  /// No description provided for @auth_invalidCredentials.
  ///
  /// In ar, this message translates to:
  /// **'اسم المستخدم أو كلمة المرور غير صحيحة'**
  String get auth_invalidCredentials;

  /// No description provided for @auth_sessionExpired.
  ///
  /// In ar, this message translates to:
  /// **'انتهت صلاحية الجلسة'**
  String get auth_sessionExpired;

  /// No description provided for @auth_licenseKey.
  ///
  /// In ar, this message translates to:
  /// **'مفتاح الترخيص'**
  String get auth_licenseKey;

  /// No description provided for @auth_activateLicense.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل الترخيص'**
  String get auth_activateLicense;

  /// No description provided for @auth_invalidLicense.
  ///
  /// In ar, this message translates to:
  /// **'مفتاح الترخيص غير صالح'**
  String get auth_invalidLicense;

  /// No description provided for @auth_licenseExpired.
  ///
  /// In ar, this message translates to:
  /// **'انتهت صلاحية الترخيص'**
  String get auth_licenseExpired;

  /// No description provided for @nav_pos.
  ///
  /// In ar, this message translates to:
  /// **'نقطة البيع'**
  String get nav_pos;

  /// No description provided for @nav_products.
  ///
  /// In ar, this message translates to:
  /// **'المنتجات'**
  String get nav_products;

  /// No description provided for @nav_categories.
  ///
  /// In ar, this message translates to:
  /// **'الأصناف'**
  String get nav_categories;

  /// No description provided for @nav_invoices.
  ///
  /// In ar, this message translates to:
  /// **'الفواتير'**
  String get nav_invoices;

  /// No description provided for @nav_customers.
  ///
  /// In ar, this message translates to:
  /// **'العملاء'**
  String get nav_customers;

  /// No description provided for @nav_employees.
  ///
  /// In ar, this message translates to:
  /// **'الموظفين'**
  String get nav_employees;

  /// No description provided for @nav_expenses.
  ///
  /// In ar, this message translates to:
  /// **'المصروفات'**
  String get nav_expenses;

  /// No description provided for @nav_purchases.
  ///
  /// In ar, this message translates to:
  /// **'المشتريات'**
  String get nav_purchases;

  /// No description provided for @nav_suppliers.
  ///
  /// In ar, this message translates to:
  /// **'الموردين'**
  String get nav_suppliers;

  /// No description provided for @nav_reports.
  ///
  /// In ar, this message translates to:
  /// **'التقارير'**
  String get nav_reports;

  /// No description provided for @nav_settings.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get nav_settings;

  /// No description provided for @pos_cart.
  ///
  /// In ar, this message translates to:
  /// **'عربة التسوق'**
  String get pos_cart;

  /// No description provided for @pos_emptyCart.
  ///
  /// In ar, this message translates to:
  /// **'العربة فارغة'**
  String get pos_emptyCart;

  /// No description provided for @pos_addToCart.
  ///
  /// In ar, this message translates to:
  /// **'إضافة للسلة'**
  String get pos_addToCart;

  /// No description provided for @pos_removeFromCart.
  ///
  /// In ar, this message translates to:
  /// **'إزالة من السلة'**
  String get pos_removeFromCart;

  /// No description provided for @pos_quantity.
  ///
  /// In ar, this message translates to:
  /// **'الكمية'**
  String get pos_quantity;

  /// No description provided for @pos_price.
  ///
  /// In ar, this message translates to:
  /// **'السعر'**
  String get pos_price;

  /// No description provided for @pos_total.
  ///
  /// In ar, this message translates to:
  /// **'الإجمالي'**
  String get pos_total;

  /// No description provided for @pos_subtotal.
  ///
  /// In ar, this message translates to:
  /// **'المجموع الفرعي'**
  String get pos_subtotal;

  /// No description provided for @pos_discount.
  ///
  /// In ar, this message translates to:
  /// **'الخصم'**
  String get pos_discount;

  /// No description provided for @pos_tax.
  ///
  /// In ar, this message translates to:
  /// **'ضريبة القيمة المضافة ({rate}%)'**
  String pos_tax(String rate);

  /// No description provided for @pos_grandTotal.
  ///
  /// In ar, this message translates to:
  /// **'الإجمالي النهائي'**
  String get pos_grandTotal;

  /// No description provided for @pos_checkout.
  ///
  /// In ar, this message translates to:
  /// **'إتمام عملية الشراء'**
  String get pos_checkout;

  /// No description provided for @pos_pay.
  ///
  /// In ar, this message translates to:
  /// **'دفع'**
  String get pos_pay;

  /// No description provided for @pos_cash.
  ///
  /// In ar, this message translates to:
  /// **'نقدي'**
  String get pos_cash;

  /// No description provided for @pos_card.
  ///
  /// In ar, this message translates to:
  /// **'بطاقة'**
  String get pos_card;

  /// No description provided for @pos_credit.
  ///
  /// In ar, this message translates to:
  /// **'آجل'**
  String get pos_credit;

  /// No description provided for @pos_paidAmount.
  ///
  /// In ar, this message translates to:
  /// **'المبلغ المدفوع'**
  String get pos_paidAmount;

  /// No description provided for @pos_change.
  ///
  /// In ar, this message translates to:
  /// **'الباقي'**
  String get pos_change;

  /// No description provided for @pos_remaining.
  ///
  /// In ar, this message translates to:
  /// **'المتبقي'**
  String get pos_remaining;

  /// No description provided for @pos_printReceipt.
  ///
  /// In ar, this message translates to:
  /// **'طباعة الإيصال'**
  String get pos_printReceipt;

  /// No description provided for @pos_newSale.
  ///
  /// In ar, this message translates to:
  /// **'بيع جديد'**
  String get pos_newSale;

  /// No description provided for @pos_holdOrder.
  ///
  /// In ar, this message translates to:
  /// **'تعليق الطلب'**
  String get pos_holdOrder;

  /// No description provided for @pos_heldOrders.
  ///
  /// In ar, this message translates to:
  /// **'الطلبات المعلقة'**
  String get pos_heldOrders;

  /// No description provided for @shift_openShift.
  ///
  /// In ar, this message translates to:
  /// **'فتح الوردية'**
  String get shift_openShift;

  /// No description provided for @shift_closeShift.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق الوردية'**
  String get shift_closeShift;

  /// No description provided for @shift_currentShift.
  ///
  /// In ar, this message translates to:
  /// **'الوردية الحالية'**
  String get shift_currentShift;

  /// No description provided for @shift_noActiveShift.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد وردية مفتوحة'**
  String get shift_noActiveShift;

  /// No description provided for @shift_openingBalance.
  ///
  /// In ar, this message translates to:
  /// **'الرصيد الافتتاحي'**
  String get shift_openingBalance;

  /// No description provided for @shift_closingBalance.
  ///
  /// In ar, this message translates to:
  /// **'الرصيد الختامي'**
  String get shift_closingBalance;

  /// No description provided for @shift_totalSales.
  ///
  /// In ar, this message translates to:
  /// **'إجمالي المبيعات'**
  String get shift_totalSales;

  /// No description provided for @shift_totalReturns.
  ///
  /// In ar, this message translates to:
  /// **'إجمالي المرتجعات'**
  String get shift_totalReturns;

  /// No description provided for @shift_zReport.
  ///
  /// In ar, this message translates to:
  /// **'تقرير Z'**
  String get shift_zReport;

  /// No description provided for @products_name.
  ///
  /// In ar, this message translates to:
  /// **'اسم المنتج'**
  String get products_name;

  /// No description provided for @products_barcode.
  ///
  /// In ar, this message translates to:
  /// **'الباركود'**
  String get products_barcode;

  /// No description provided for @products_sku.
  ///
  /// In ar, this message translates to:
  /// **'رمز المنتج'**
  String get products_sku;

  /// No description provided for @products_category.
  ///
  /// In ar, this message translates to:
  /// **'الصنف'**
  String get products_category;

  /// No description provided for @products_unit.
  ///
  /// In ar, this message translates to:
  /// **'وحدة القياس'**
  String get products_unit;

  /// No description provided for @products_costPrice.
  ///
  /// In ar, this message translates to:
  /// **'سعر التكلفة'**
  String get products_costPrice;

  /// No description provided for @products_salePrice.
  ///
  /// In ar, this message translates to:
  /// **'سعر البيع'**
  String get products_salePrice;

  /// No description provided for @products_stock.
  ///
  /// In ar, this message translates to:
  /// **'المخزون'**
  String get products_stock;

  /// No description provided for @products_lowStock.
  ///
  /// In ar, this message translates to:
  /// **'مخزون منخفض'**
  String get products_lowStock;

  /// No description provided for @products_outOfStock.
  ///
  /// In ar, this message translates to:
  /// **'نفذ المخزون'**
  String get products_outOfStock;

  /// No description provided for @products_addProduct.
  ///
  /// In ar, this message translates to:
  /// **'إضافة منتج'**
  String get products_addProduct;

  /// No description provided for @products_editProduct.
  ///
  /// In ar, this message translates to:
  /// **'تعديل منتج'**
  String get products_editProduct;

  /// No description provided for @products_deleteProduct.
  ///
  /// In ar, this message translates to:
  /// **'حذف منتج'**
  String get products_deleteProduct;

  /// No description provided for @customers_name.
  ///
  /// In ar, this message translates to:
  /// **'اسم العميل'**
  String get customers_name;

  /// No description provided for @customers_phone.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get customers_phone;

  /// No description provided for @customers_address.
  ///
  /// In ar, this message translates to:
  /// **'العنوان'**
  String get customers_address;

  /// No description provided for @customers_balance.
  ///
  /// In ar, this message translates to:
  /// **'الرصيد'**
  String get customers_balance;

  /// No description provided for @customers_creditLimit.
  ///
  /// In ar, this message translates to:
  /// **'حد الائتمان'**
  String get customers_creditLimit;

  /// No description provided for @customers_addCustomer.
  ///
  /// In ar, this message translates to:
  /// **'إضافة عميل'**
  String get customers_addCustomer;

  /// No description provided for @customers_editCustomer.
  ///
  /// In ar, this message translates to:
  /// **'تعديل عميل'**
  String get customers_editCustomer;

  /// No description provided for @customers_noDebt.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مديونية'**
  String get customers_noDebt;

  /// No description provided for @invoices_invoiceNumber.
  ///
  /// In ar, this message translates to:
  /// **'فاتورة رقم'**
  String get invoices_invoiceNumber;

  /// No description provided for @invoices_date.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ'**
  String get invoices_date;

  /// No description provided for @invoices_customer.
  ///
  /// In ar, this message translates to:
  /// **'العميل'**
  String get invoices_customer;

  /// No description provided for @invoices_status.
  ///
  /// In ar, this message translates to:
  /// **'الحالة'**
  String get invoices_status;

  /// No description provided for @invoices_paid.
  ///
  /// In ar, this message translates to:
  /// **'مدفوعة'**
  String get invoices_paid;

  /// No description provided for @invoices_unpaid.
  ///
  /// In ar, this message translates to:
  /// **'غير مدفوعة'**
  String get invoices_unpaid;

  /// No description provided for @invoices_partial.
  ///
  /// In ar, this message translates to:
  /// **'مدفوعة جزئياً'**
  String get invoices_partial;

  /// No description provided for @invoices_viewDetails.
  ///
  /// In ar, this message translates to:
  /// **'عرض التفاصيل'**
  String get invoices_viewDetails;

  /// No description provided for @invoices_print.
  ///
  /// In ar, this message translates to:
  /// **'طباعة'**
  String get invoices_print;

  /// No description provided for @invoices_return.
  ///
  /// In ar, this message translates to:
  /// **'مرتجع'**
  String get invoices_return;

  /// No description provided for @expenses_addExpense.
  ///
  /// In ar, this message translates to:
  /// **'إضافة مصروف'**
  String get expenses_addExpense;

  /// No description provided for @expenses_category.
  ///
  /// In ar, this message translates to:
  /// **'التصنيف'**
  String get expenses_category;

  /// No description provided for @expenses_amount.
  ///
  /// In ar, this message translates to:
  /// **'المبلغ'**
  String get expenses_amount;

  /// No description provided for @expenses_description.
  ///
  /// In ar, this message translates to:
  /// **'الوصف'**
  String get expenses_description;

  /// No description provided for @expenses_date.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ'**
  String get expenses_date;

  /// No description provided for @reports_salesReport.
  ///
  /// In ar, this message translates to:
  /// **'تقرير المبيعات'**
  String get reports_salesReport;

  /// No description provided for @reports_inventoryReport.
  ///
  /// In ar, this message translates to:
  /// **'تقرير المخزون'**
  String get reports_inventoryReport;

  /// No description provided for @reports_customerReport.
  ///
  /// In ar, this message translates to:
  /// **'تقرير العملاء'**
  String get reports_customerReport;

  /// No description provided for @reports_expenseReport.
  ///
  /// In ar, this message translates to:
  /// **'تقرير المصروفات'**
  String get reports_expenseReport;

  /// No description provided for @reports_profitReport.
  ///
  /// In ar, this message translates to:
  /// **'تقرير الأرباح'**
  String get reports_profitReport;

  /// No description provided for @reports_dateFrom.
  ///
  /// In ar, this message translates to:
  /// **'من تاريخ'**
  String get reports_dateFrom;

  /// No description provided for @reports_dateTo.
  ///
  /// In ar, this message translates to:
  /// **'إلى تاريخ'**
  String get reports_dateTo;

  /// No description provided for @reports_export.
  ///
  /// In ar, this message translates to:
  /// **'تصدير'**
  String get reports_export;

  /// No description provided for @reports_exportPdf.
  ///
  /// In ar, this message translates to:
  /// **'تصدير PDF'**
  String get reports_exportPdf;

  /// No description provided for @reports_exportExcel.
  ///
  /// In ar, this message translates to:
  /// **'تصدير Excel'**
  String get reports_exportExcel;

  /// No description provided for @settings_general.
  ///
  /// In ar, this message translates to:
  /// **'عام'**
  String get settings_general;

  /// No description provided for @settings_appearance.
  ///
  /// In ar, this message translates to:
  /// **'المظهر'**
  String get settings_appearance;

  /// No description provided for @settings_theme.
  ///
  /// In ar, this message translates to:
  /// **'السمة'**
  String get settings_theme;

  /// No description provided for @settings_language.
  ///
  /// In ar, this message translates to:
  /// **'اللغة'**
  String get settings_language;

  /// No description provided for @settings_print.
  ///
  /// In ar, this message translates to:
  /// **'إعدادات الطباعة'**
  String get settings_print;

  /// No description provided for @settings_printer.
  ///
  /// In ar, this message translates to:
  /// **'الطابعة'**
  String get settings_printer;

  /// No description provided for @settings_paperSize.
  ///
  /// In ar, this message translates to:
  /// **'حجم الورق'**
  String get settings_paperSize;

  /// No description provided for @settings_backup.
  ///
  /// In ar, this message translates to:
  /// **'النسخ الاحتياطي'**
  String get settings_backup;

  /// No description provided for @settings_restore.
  ///
  /// In ar, this message translates to:
  /// **'استعادة'**
  String get settings_restore;

  /// No description provided for @settings_sync.
  ///
  /// In ar, this message translates to:
  /// **'المزامنة'**
  String get settings_sync;

  /// No description provided for @settings_about.
  ///
  /// In ar, this message translates to:
  /// **'عن التطبيق'**
  String get settings_about;

  /// No description provided for @settings_version.
  ///
  /// In ar, this message translates to:
  /// **'الإصدار 1.0.0'**
  String get settings_version;

  /// No description provided for @print_testPrint.
  ///
  /// In ar, this message translates to:
  /// **'طباعة تجريبية'**
  String get print_testPrint;

  /// No description provided for @print_noPrinter.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم العثور على طابعة'**
  String get print_noPrinter;

  /// No description provided for @print_connecting.
  ///
  /// In ar, this message translates to:
  /// **'جاري الاتصال بالطابعة...'**
  String get print_connecting;

  /// No description provided for @print_success.
  ///
  /// In ar, this message translates to:
  /// **'تمت الطباعة بنجاح'**
  String get print_success;

  /// No description provided for @print_failed.
  ///
  /// In ar, this message translates to:
  /// **'فشلت الطباعة'**
  String get print_failed;

  /// No description provided for @receipt_invoiceNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم الفاتورة'**
  String get receipt_invoiceNumber;

  /// No description provided for @receipt_date.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ'**
  String get receipt_date;

  /// No description provided for @receipt_time.
  ///
  /// In ar, this message translates to:
  /// **'الوقت'**
  String get receipt_time;

  /// No description provided for @receipt_customer.
  ///
  /// In ar, this message translates to:
  /// **'العميل'**
  String get receipt_customer;

  /// No description provided for @receipt_seller.
  ///
  /// In ar, this message translates to:
  /// **'البائع'**
  String get receipt_seller;

  /// No description provided for @receipt_phone.
  ///
  /// In ar, this message translates to:
  /// **'هاتف'**
  String get receipt_phone;

  /// No description provided for @receipt_taxNumber.
  ///
  /// In ar, this message translates to:
  /// **'الرقم الضريبي'**
  String get receipt_taxNumber;

  /// No description provided for @receipt_item.
  ///
  /// In ar, this message translates to:
  /// **'الصنف'**
  String get receipt_item;

  /// No description provided for @receipt_quantity.
  ///
  /// In ar, this message translates to:
  /// **'الكمية'**
  String get receipt_quantity;

  /// No description provided for @receipt_price.
  ///
  /// In ar, this message translates to:
  /// **'السعر'**
  String get receipt_price;

  /// No description provided for @receipt_total.
  ///
  /// In ar, this message translates to:
  /// **'الإجمالي'**
  String get receipt_total;

  /// No description provided for @receipt_subtotal.
  ///
  /// In ar, this message translates to:
  /// **'المجموع الفرعي'**
  String get receipt_subtotal;

  /// No description provided for @receipt_discount.
  ///
  /// In ar, this message translates to:
  /// **'الخصم'**
  String get receipt_discount;

  /// No description provided for @receipt_tax.
  ///
  /// In ar, this message translates to:
  /// **'ضريبة القيمة المضافة'**
  String get receipt_tax;

  /// No description provided for @receipt_grandTotal.
  ///
  /// In ar, this message translates to:
  /// **'الإجمالي'**
  String get receipt_grandTotal;

  /// No description provided for @receipt_paidAmount.
  ///
  /// In ar, this message translates to:
  /// **'المدفوع'**
  String get receipt_paidAmount;

  /// No description provided for @receipt_remainingAmount.
  ///
  /// In ar, this message translates to:
  /// **'المتبقي'**
  String get receipt_remainingAmount;

  /// No description provided for @receipt_changeAmount.
  ///
  /// In ar, this message translates to:
  /// **'الباقي للعميل'**
  String get receipt_changeAmount;

  /// No description provided for @receipt_invoiceCash.
  ///
  /// In ar, this message translates to:
  /// **'فاتورة نقدية'**
  String get receipt_invoiceCash;

  /// No description provided for @receipt_invoiceCredit.
  ///
  /// In ar, this message translates to:
  /// **'فاتورة آجلة'**
  String get receipt_invoiceCredit;

  /// No description provided for @receipt_invoiceInstallment.
  ///
  /// In ar, this message translates to:
  /// **'فاتورة تقسيط'**
  String get receipt_invoiceInstallment;

  /// No description provided for @receipt_paidFull.
  ///
  /// In ar, this message translates to:
  /// **'مدفوعة بالكامل'**
  String get receipt_paidFull;

  /// No description provided for @receipt_paidPartial.
  ///
  /// In ar, this message translates to:
  /// **'مدفوعة جزئياً'**
  String get receipt_paidPartial;

  /// No description provided for @receipt_unpaid.
  ///
  /// In ar, this message translates to:
  /// **'غير مدفوعة'**
  String get receipt_unpaid;

  /// No description provided for @receipt_thankYou.
  ///
  /// In ar, this message translates to:
  /// **'شكراً لتعاملكم معنا'**
  String get receipt_thankYou;

  /// No description provided for @receipt_visitAgain.
  ///
  /// In ar, this message translates to:
  /// **'نتمنى أن نكون عند حسن ظنكم دائماً'**
  String get receipt_visitAgain;

  /// No description provided for @receipt_currency.
  ///
  /// In ar, this message translates to:
  /// **'جنيه'**
  String get receipt_currency;

  /// No description provided for @receipt_priceType.
  ///
  /// In ar, this message translates to:
  /// **'نوع السعر'**
  String get receipt_priceType;

  /// No description provided for @sync_syncing.
  ///
  /// In ar, this message translates to:
  /// **'جاري المزامنة...'**
  String get sync_syncing;

  /// No description provided for @sync_lastSync.
  ///
  /// In ar, this message translates to:
  /// **'آخر مزامنة'**
  String get sync_lastSync;

  /// No description provided for @sync_syncNow.
  ///
  /// In ar, this message translates to:
  /// **'مزامنة الآن'**
  String get sync_syncNow;

  /// No description provided for @sync_offline.
  ///
  /// In ar, this message translates to:
  /// **'غير متصل'**
  String get sync_offline;

  /// No description provided for @sync_online.
  ///
  /// In ar, this message translates to:
  /// **'متصل'**
  String get sync_online;

  /// No description provided for @sync_pendingChanges.
  ///
  /// In ar, this message translates to:
  /// **'تغييرات معلقة'**
  String get sync_pendingChanges;

  /// No description provided for @sync_conflict.
  ///
  /// In ar, this message translates to:
  /// **'تعارض في البيانات'**
  String get sync_conflict;

  /// No description provided for @validation_required.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحقل مطلوب'**
  String get validation_required;

  /// No description provided for @validation_invalidEmail.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني غير صالح'**
  String get validation_invalidEmail;

  /// No description provided for @validation_invalidPhone.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف غير صالح'**
  String get validation_invalidPhone;

  /// No description provided for @validation_minLength.
  ///
  /// In ar, this message translates to:
  /// **'الحد الأدنى {min} حرف'**
  String validation_minLength(int min);

  /// No description provided for @validation_maxLength.
  ///
  /// In ar, this message translates to:
  /// **'الحد الأقصى {max} حرف'**
  String validation_maxLength(int max);

  /// No description provided for @validation_invalidNumber.
  ///
  /// In ar, this message translates to:
  /// **'الرقم غير صالح'**
  String get validation_invalidNumber;

  /// No description provided for @validation_positiveNumber.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن يكون رقم موجب'**
  String get validation_positiveNumber;

  /// No description provided for @error_networkError.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال بالإنترنت'**
  String get error_networkError;

  /// No description provided for @error_serverError.
  ///
  /// In ar, this message translates to:
  /// **'خطأ في الخادم'**
  String get error_serverError;

  /// No description provided for @error_unknownError.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ غير متوقع'**
  String get error_unknownError;

  /// No description provided for @error_timeoutError.
  ///
  /// In ar, this message translates to:
  /// **'انتهت مهلة الاتصال'**
  String get error_timeoutError;

  /// No description provided for @error_unauthorized.
  ///
  /// In ar, this message translates to:
  /// **'غير مصرح لك بالوصول'**
  String get error_unauthorized;

  /// No description provided for @license_title.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل التطبيق'**
  String get license_title;

  /// No description provided for @license_subtitle.
  ///
  /// In ar, this message translates to:
  /// **'قم بتفعيل نسختك للاستمتاع بجميع المميزات'**
  String get license_subtitle;

  /// No description provided for @license_status.
  ///
  /// In ar, this message translates to:
  /// **'حالة الترخيص'**
  String get license_status;

  /// No description provided for @license_activated.
  ///
  /// In ar, this message translates to:
  /// **'مُفعّل ✓'**
  String get license_activated;

  /// No description provided for @license_notActivated.
  ///
  /// In ar, this message translates to:
  /// **'غير مُفعّل'**
  String get license_notActivated;

  /// No description provided for @license_valid.
  ///
  /// In ar, this message translates to:
  /// **'الترخيص صالح'**
  String get license_valid;

  /// No description provided for @license_key.
  ///
  /// In ar, this message translates to:
  /// **'مفتاح الترخيص'**
  String get license_key;

  /// No description provided for @license_keyHint.
  ///
  /// In ar, this message translates to:
  /// **'XXXX-XXXX-XXXX-XXXX'**
  String get license_keyHint;

  /// No description provided for @license_keyRequired.
  ///
  /// In ar, this message translates to:
  /// **'مفتاح الترخيص مطلوب'**
  String get license_keyRequired;

  /// No description provided for @license_keyInvalid.
  ///
  /// In ar, this message translates to:
  /// **'مفتاح الترخيص غير صالح. يجب أن يكون 16 حرف'**
  String get license_keyInvalid;

  /// No description provided for @license_enterKey.
  ///
  /// In ar, this message translates to:
  /// **'أدخل مفتاح الترخيص لتفعيل التطبيق'**
  String get license_enterKey;

  /// No description provided for @license_customerName.
  ///
  /// In ar, this message translates to:
  /// **'اسم العميل (اختياري)'**
  String get license_customerName;

  /// No description provided for @license_customerNameHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل اسمك أو اسم الشركة'**
  String get license_customerNameHint;

  /// No description provided for @license_activate.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل الترخيص'**
  String get license_activate;

  /// No description provided for @license_activating.
  ///
  /// In ar, this message translates to:
  /// **'جاري التفعيل...'**
  String get license_activating;

  /// No description provided for @license_activatedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم تفعيل الترخيص بنجاح! 🎉'**
  String get license_activatedSuccess;

  /// No description provided for @license_activationFailed.
  ///
  /// In ar, this message translates to:
  /// **'فشل التفعيل'**
  String get license_activationFailed;

  /// No description provided for @license_deviceId.
  ///
  /// In ar, this message translates to:
  /// **'معرّف الجهاز الخاص بك'**
  String get license_deviceId;

  /// No description provided for @license_verifying.
  ///
  /// In ar, this message translates to:
  /// **'جاري التحقق من الترخيص...'**
  String get license_verifying;

  /// No description provided for @license_noLicense.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم العثور على ترخيص. يرجى تفعيل التطبيق.'**
  String get license_noLicense;

  /// No description provided for @license_deviceMismatch.
  ///
  /// In ar, this message translates to:
  /// **'هذا الترخيص مسجل على جهاز آخر. يرجى التواصل مع الدعم الفني.'**
  String get license_deviceMismatch;

  /// No description provided for @license_expired.
  ///
  /// In ar, this message translates to:
  /// **'انتهت صلاحية الترخيص. يرجى تجديد الاشتراك.'**
  String get license_expired;

  /// No description provided for @license_alreadyActivated.
  ///
  /// In ar, this message translates to:
  /// **'التطبيق مفعّل بالفعل على هذا الجهاز.'**
  String get license_alreadyActivated;

  /// No description provided for @license_alreadyOnOther.
  ///
  /// In ar, this message translates to:
  /// **'هذا المفتاح مُفعّل بالفعل على جهاز آخر! للنقل إلى هذا الجهاز، تواصل مع الدعم الفني.'**
  String get license_alreadyOnOther;

  /// No description provided for @license_networkError.
  ///
  /// In ar, this message translates to:
  /// **'فشل الاتصال بالسيرفر. تأكد من اتصال الإنترنت.'**
  String get license_networkError;

  /// No description provided for @license_transferTitle.
  ///
  /// In ar, this message translates to:
  /// **'نقل الترخيص لجهاز آخر'**
  String get license_transferTitle;

  /// No description provided for @license_transferWarning.
  ///
  /// In ar, this message translates to:
  /// **'هذه العملية ستلغي تفعيل التطبيق على هذا الجهاز.'**
  String get license_transferWarning;

  /// No description provided for @license_transferCode.
  ///
  /// In ar, this message translates to:
  /// **'كود التأكيد'**
  String get license_transferCode;

  /// No description provided for @license_transferCodeHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل كود التأكيد من الدعم الفني'**
  String get license_transferCodeHint;

  /// No description provided for @license_deactivated.
  ///
  /// In ar, this message translates to:
  /// **'تم إلغاء تفعيل الترخيص. يمكنك الآن تفعيله على جهاز آخر.'**
  String get license_deactivated;

  /// No description provided for @license_notes_deviceBound.
  ///
  /// In ar, this message translates to:
  /// **'الترخيص مرتبط بجهاز واحد فقط ولا يمكن استخدامه على أجهزة متعددة'**
  String get license_notes_deviceBound;

  /// No description provided for @license_notes_transfer.
  ///
  /// In ar, this message translates to:
  /// **'في حالة تغيير الجهاز، تواصل معنا للحصول على كود نقل الترخيص'**
  String get license_notes_transfer;

  /// No description provided for @license_notes_keepSafe.
  ///
  /// In ar, this message translates to:
  /// **'احتفظ بمفتاح الترخيص في مكان آمن'**
  String get license_notes_keepSafe;

  /// No description provided for @license_notes_support.
  ///
  /// In ar, this message translates to:
  /// **'للدعم الفني: تواصل معنا عبر الواتساب أو البريد الإلكتروني'**
  String get license_notes_support;

  /// No description provided for @license_importantNotes.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات هامة'**
  String get license_importantNotes;

  /// No description provided for @license_enterApp.
  ///
  /// In ar, this message translates to:
  /// **'الدخول للتطبيق'**
  String get license_enterApp;

  /// No description provided for @tab_refreshPage.
  ///
  /// In ar, this message translates to:
  /// **'تحديث الصفحة'**
  String get tab_refreshPage;

  /// No description provided for @tab_openNewPage.
  ///
  /// In ar, this message translates to:
  /// **'فتح صفحة جديدة'**
  String get tab_openNewPage;

  /// No description provided for @tab_pageUnderDevelopment.
  ///
  /// In ar, this message translates to:
  /// **'صفحة قيد التطوير'**
  String get tab_pageUnderDevelopment;

  /// No description provided for @menu_mainPages.
  ///
  /// In ar, this message translates to:
  /// **'الصفحات الرئيسية'**
  String get menu_mainPages;

  /// No description provided for @menu_management.
  ///
  /// In ar, this message translates to:
  /// **'الإدارة'**
  String get menu_management;

  /// No description provided for @menu_finance.
  ///
  /// In ar, this message translates to:
  /// **'المالية'**
  String get menu_finance;

  /// No description provided for @menu_shiftsAndReturns.
  ///
  /// In ar, this message translates to:
  /// **'الورديات والمرتجعات'**
  String get menu_shiftsAndReturns;

  /// No description provided for @menu_restaurants.
  ///
  /// In ar, this message translates to:
  /// **'المطاعم'**
  String get menu_restaurants;

  /// No description provided for @menu_whatsapp.
  ///
  /// In ar, this message translates to:
  /// **'الواتساب'**
  String get menu_whatsapp;

  /// No description provided for @menu_basicSettings.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات الأساسية'**
  String get menu_basicSettings;

  /// No description provided for @menu_system.
  ///
  /// In ar, this message translates to:
  /// **'النظام'**
  String get menu_system;

  /// No description provided for @page_pos.
  ///
  /// In ar, this message translates to:
  /// **'نقطة البيع'**
  String get page_pos;

  /// No description provided for @page_customers.
  ///
  /// In ar, this message translates to:
  /// **'العملاء'**
  String get page_customers;

  /// No description provided for @page_invoiceHistory.
  ///
  /// In ar, this message translates to:
  /// **'سجل الفواتير'**
  String get page_invoiceHistory;

  /// No description provided for @page_reports.
  ///
  /// In ar, this message translates to:
  /// **'التقارير'**
  String get page_reports;

  /// No description provided for @page_inventory.
  ///
  /// In ar, this message translates to:
  /// **'المخزون'**
  String get page_inventory;

  /// No description provided for @page_productCategories.
  ///
  /// In ar, this message translates to:
  /// **'أقسام المنتجات'**
  String get page_productCategories;

  /// No description provided for @page_suppliers.
  ///
  /// In ar, this message translates to:
  /// **'الموردين'**
  String get page_suppliers;

  /// No description provided for @page_purchases.
  ///
  /// In ar, this message translates to:
  /// **'المشتريات'**
  String get page_purchases;

  /// No description provided for @page_employees.
  ///
  /// In ar, this message translates to:
  /// **'الموظفين'**
  String get page_employees;

  /// No description provided for @page_employeeAdvances.
  ///
  /// In ar, this message translates to:
  /// **'سُلف الموظفين'**
  String get page_employeeAdvances;

  /// No description provided for @page_promotions.
  ///
  /// In ar, this message translates to:
  /// **'العروض والخصومات'**
  String get page_promotions;

  /// No description provided for @page_installments.
  ///
  /// In ar, this message translates to:
  /// **'إدارة التقسيط'**
  String get page_installments;

  /// No description provided for @page_credit.
  ///
  /// In ar, this message translates to:
  /// **'إدارة الآجل'**
  String get page_credit;

  /// No description provided for @page_depositSources.
  ///
  /// In ar, this message translates to:
  /// **'مصادر الإيداعات'**
  String get page_depositSources;

  /// No description provided for @page_deposits.
  ///
  /// In ar, this message translates to:
  /// **'الإيداعات'**
  String get page_deposits;

  /// No description provided for @page_expenseCategories.
  ///
  /// In ar, this message translates to:
  /// **'فئات المصروفات'**
  String get page_expenseCategories;

  /// No description provided for @page_expenses.
  ///
  /// In ar, this message translates to:
  /// **'المصروفات'**
  String get page_expenses;

  /// No description provided for @page_shifts.
  ///
  /// In ar, this message translates to:
  /// **'إدارة الورديات'**
  String get page_shifts;

  /// No description provided for @page_salesReturns.
  ///
  /// In ar, this message translates to:
  /// **'مرتجع المبيعات'**
  String get page_salesReturns;

  /// No description provided for @page_purchaseReturns.
  ///
  /// In ar, this message translates to:
  /// **'مرتجع المشتريات'**
  String get page_purchaseReturns;

  /// No description provided for @page_restaurant.
  ///
  /// In ar, this message translates to:
  /// **'الصالات والطاولات'**
  String get page_restaurant;

  /// No description provided for @page_whatsappManagement.
  ///
  /// In ar, this message translates to:
  /// **'إدارة الحسابات'**
  String get page_whatsappManagement;

  /// No description provided for @page_whatsappCampaigns.
  ///
  /// In ar, this message translates to:
  /// **'الحملات التسويقية'**
  String get page_whatsappCampaigns;

  /// No description provided for @page_units.
  ///
  /// In ar, this message translates to:
  /// **'وحدات القياس'**
  String get page_units;

  /// No description provided for @page_priceTypes.
  ///
  /// In ar, this message translates to:
  /// **'أنواع التسعير'**
  String get page_priceTypes;

  /// No description provided for @page_paymentMethods.
  ///
  /// In ar, this message translates to:
  /// **'طرق الدفع'**
  String get page_paymentMethods;

  /// No description provided for @page_settings.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get page_settings;

  /// No description provided for @page_rolesPermissions.
  ///
  /// In ar, this message translates to:
  /// **'الأدوار والصلاحيات'**
  String get page_rolesPermissions;

  /// No description provided for @page_printSettings.
  ///
  /// In ar, this message translates to:
  /// **'إعدادات الطباعة'**
  String get page_printSettings;

  /// No description provided for @pos_addProducts.
  ///
  /// In ar, this message translates to:
  /// **'أضف منتجات للبدء'**
  String get pos_addProducts;

  /// No description provided for @pos_itemCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} منتج'**
  String pos_itemCount(int count);

  /// No description provided for @pos_clearCart.
  ///
  /// In ar, this message translates to:
  /// **'مسح العربة'**
  String get pos_clearCart;

  /// No description provided for @pos_searchProducts.
  ///
  /// In ar, this message translates to:
  /// **'البحث عن منتج...'**
  String get pos_searchProducts;

  /// No description provided for @pos_allCategories.
  ///
  /// In ar, this message translates to:
  /// **'جميع الأقسام'**
  String get pos_allCategories;

  /// No description provided for @pos_noCategory.
  ///
  /// In ar, this message translates to:
  /// **'بدون قسم'**
  String get pos_noCategory;

  /// No description provided for @pos_add.
  ///
  /// In ar, this message translates to:
  /// **'إضافة'**
  String get pos_add;

  /// No description provided for @pos_outOfStock.
  ///
  /// In ar, this message translates to:
  /// **'نفذت الكمية'**
  String get pos_outOfStock;

  /// No description provided for @pos_stockRemaining.
  ///
  /// In ar, this message translates to:
  /// **'متبقي {count}'**
  String pos_stockRemaining(int count);

  /// No description provided for @pos_priceType.
  ///
  /// In ar, this message translates to:
  /// **'نوع السعر'**
  String get pos_priceType;

  /// No description provided for @pos_selectPriceType.
  ///
  /// In ar, this message translates to:
  /// **'اختر نوع السعر'**
  String get pos_selectPriceType;

  /// No description provided for @pos_suspendOrder.
  ///
  /// In ar, this message translates to:
  /// **'تعليق الطلب'**
  String get pos_suspendOrder;

  /// No description provided for @pos_resumeOrder.
  ///
  /// In ar, this message translates to:
  /// **'استئناف طلب'**
  String get pos_resumeOrder;

  /// No description provided for @pos_pendingOrders.
  ///
  /// In ar, this message translates to:
  /// **'الطلبات المعلقة'**
  String get pos_pendingOrders;

  /// No description provided for @pos_addCustomer.
  ///
  /// In ar, this message translates to:
  /// **'إضافة عميل'**
  String get pos_addCustomer;

  /// No description provided for @pos_selectCustomer.
  ///
  /// In ar, this message translates to:
  /// **'اختر عميل'**
  String get pos_selectCustomer;

  /// No description provided for @pos_cashCustomer.
  ///
  /// In ar, this message translates to:
  /// **'عميل نقدي'**
  String get pos_cashCustomer;

  /// No description provided for @pos_paymentMethod.
  ///
  /// In ar, this message translates to:
  /// **'طريقة الدفع'**
  String get pos_paymentMethod;

  /// No description provided for @pos_installment.
  ///
  /// In ar, this message translates to:
  /// **'تقسيط'**
  String get pos_installment;

  /// No description provided for @pos_splitPayment.
  ///
  /// In ar, this message translates to:
  /// **'دفع مقسم'**
  String get pos_splitPayment;

  /// No description provided for @pos_saveInvoice.
  ///
  /// In ar, this message translates to:
  /// **'حفظ الفاتورة'**
  String get pos_saveInvoice;

  /// No description provided for @pos_saveAndPrint.
  ///
  /// In ar, this message translates to:
  /// **'حفظ وطباعة'**
  String get pos_saveAndPrint;

  /// No description provided for @pos_quote.
  ///
  /// In ar, this message translates to:
  /// **'عرض سعر'**
  String get pos_quote;

  /// No description provided for @pos_discountPercent.
  ///
  /// In ar, this message translates to:
  /// **'نسبة الخصم'**
  String get pos_discountPercent;

  /// No description provided for @pos_discountAmount.
  ///
  /// In ar, this message translates to:
  /// **'قيمة الخصم'**
  String get pos_discountAmount;

  /// No description provided for @pos_includeTax.
  ///
  /// In ar, this message translates to:
  /// **'شامل الضريبة ({rate}%)'**
  String pos_includeTax(String rate);

  /// No description provided for @pos_products.
  ///
  /// In ar, this message translates to:
  /// **'المنتجات'**
  String get pos_products;

  /// No description provided for @pos_noProducts.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد منتجات'**
  String get pos_noProducts;

  /// No description provided for @pos_confirmClear.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد مسح العربة؟'**
  String get pos_confirmClear;

  /// No description provided for @pos_orderSuspended.
  ///
  /// In ar, this message translates to:
  /// **'تم تعليق الطلب'**
  String get pos_orderSuspended;

  /// No description provided for @pos_orderResumed.
  ///
  /// In ar, this message translates to:
  /// **'تم استئناف الطلب'**
  String get pos_orderResumed;

  /// No description provided for @pos_invoiceSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ الفاتورة بنجاح'**
  String get pos_invoiceSaved;

  /// No description provided for @pos_save.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get pos_save;

  /// No description provided for @pos_customer.
  ///
  /// In ar, this message translates to:
  /// **'العميل'**
  String get pos_customer;

  /// No description provided for @pos_installmentMonths.
  ///
  /// In ar, this message translates to:
  /// **'عدد الأقساط'**
  String get pos_installmentMonths;

  /// No description provided for @pos_months.
  ///
  /// In ar, this message translates to:
  /// **'شهر'**
  String get pos_months;

  /// No description provided for @pos_downPayment.
  ///
  /// In ar, this message translates to:
  /// **'المقدم'**
  String get pos_downPayment;

  /// No description provided for @pos_monthlyInstallment.
  ///
  /// In ar, this message translates to:
  /// **'القسط الشهري'**
  String get pos_monthlyInstallment;

  /// No description provided for @pos_addPayment.
  ///
  /// In ar, this message translates to:
  /// **'إضافة دفعة'**
  String get pos_addPayment;

  /// No description provided for @pos_fullyPaid.
  ///
  /// In ar, this message translates to:
  /// **'تم الدفع بالكامل'**
  String get pos_fullyPaid;

  /// No description provided for @pos_remainingAmount.
  ///
  /// In ar, this message translates to:
  /// **'المبلغ المتبقي'**
  String get pos_remainingAmount;

  /// No description provided for @pos_selectUnit.
  ///
  /// In ar, this message translates to:
  /// **'اختر الوحدة'**
  String get pos_selectUnit;

  /// No description provided for @pos_unitPrice.
  ///
  /// In ar, this message translates to:
  /// **'سعر الوحدة'**
  String get pos_unitPrice;

  /// No description provided for @pos_conversionRate.
  ///
  /// In ar, this message translates to:
  /// **'معامل التحويل'**
  String get pos_conversionRate;

  /// No description provided for @pos_promotions.
  ///
  /// In ar, this message translates to:
  /// **'العروض'**
  String get pos_promotions;

  /// No description provided for @pos_applyPromotion.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق العرض'**
  String get pos_applyPromotion;

  /// No description provided for @pos_noPromotions.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد عروض متاحة'**
  String get pos_noPromotions;

  /// No description provided for @pos_promotionApplied.
  ///
  /// In ar, this message translates to:
  /// **'تم تطبيق العرض'**
  String get pos_promotionApplied;

  /// No description provided for @pos_deletePendingOrder.
  ///
  /// In ar, this message translates to:
  /// **'حذف الطلب المعلق'**
  String get pos_deletePendingOrder;

  /// No description provided for @pos_resumePendingOrder.
  ///
  /// In ar, this message translates to:
  /// **'استئناف الطلب'**
  String get pos_resumePendingOrder;

  /// No description provided for @customer_name.
  ///
  /// In ar, this message translates to:
  /// **'اسم العميل'**
  String get customer_name;

  /// No description provided for @customer_phone.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get customer_phone;

  /// No description provided for @customer_address.
  ///
  /// In ar, this message translates to:
  /// **'العنوان'**
  String get customer_address;

  /// No description provided for @customer_initialBalance.
  ///
  /// In ar, this message translates to:
  /// **'الرصيد الافتتاحي'**
  String get customer_initialBalance;

  /// No description provided for @customer_initialBalanceHint.
  ///
  /// In ar, this message translates to:
  /// **'رصيد مستحق على العميل'**
  String get customer_initialBalanceHint;

  /// No description provided for @products_noCategory.
  ///
  /// In ar, this message translates to:
  /// **'بدون صنف'**
  String get products_noCategory;

  /// No description provided for @products_description.
  ///
  /// In ar, this message translates to:
  /// **'الوصف'**
  String get products_description;

  /// No description provided for @products_minStock.
  ///
  /// In ar, this message translates to:
  /// **'الحد الأدنى للمخزون'**
  String get products_minStock;

  /// No description provided for @products_trackStock.
  ///
  /// In ar, this message translates to:
  /// **'تتبع المخزون'**
  String get products_trackStock;

  /// No description provided for @products_isActive.
  ///
  /// In ar, this message translates to:
  /// **'منتج نشط'**
  String get products_isActive;

  /// No description provided for @products_invalidPrice.
  ///
  /// In ar, this message translates to:
  /// **'سعر غير صالح'**
  String get products_invalidPrice;

  /// No description provided for @invoices_noInvoices.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد فواتير'**
  String get invoices_noInvoices;

  /// No description provided for @customers_noCustomers.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد عملاء'**
  String get customers_noCustomers;

  /// No description provided for @customers_noPhone.
  ///
  /// In ar, this message translates to:
  /// **'بدون رقم'**
  String get customers_noPhone;

  /// No description provided for @customers_debit.
  ///
  /// In ar, this message translates to:
  /// **'مدين'**
  String get customers_debit;

  /// No description provided for @categories_title.
  ///
  /// In ar, this message translates to:
  /// **'الأقسام'**
  String get categories_title;

  /// No description provided for @categories_noCategories.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد أقسام'**
  String get categories_noCategories;

  /// No description provided for @categories_addCategory.
  ///
  /// In ar, this message translates to:
  /// **'إضافة قسم'**
  String get categories_addCategory;

  /// No description provided for @categories_editCategory.
  ///
  /// In ar, this message translates to:
  /// **'تعديل قسم'**
  String get categories_editCategory;

  /// No description provided for @categories_deleteCategory.
  ///
  /// In ar, this message translates to:
  /// **'حذف قسم'**
  String get categories_deleteCategory;

  /// No description provided for @categories_name.
  ///
  /// In ar, this message translates to:
  /// **'اسم القسم (EN)'**
  String get categories_name;

  /// No description provided for @categories_nameAr.
  ///
  /// In ar, this message translates to:
  /// **'اسم القسم (AR)'**
  String get categories_nameAr;

  /// No description provided for @shifts_title.
  ///
  /// In ar, this message translates to:
  /// **'الورديات'**
  String get shifts_title;

  /// No description provided for @shifts_manage.
  ///
  /// In ar, this message translates to:
  /// **'إدارة الورديات وفتح/إغلاق'**
  String get shifts_manage;

  /// No description provided for @shifts_noShifts.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد ورديات'**
  String get shifts_noShifts;

  /// No description provided for @shifts_noActiveShift.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد وردية مفتوحة'**
  String get shifts_noActiveShift;

  /// No description provided for @shifts_openShift.
  ///
  /// In ar, this message translates to:
  /// **'فتح وردية'**
  String get shifts_openShift;

  /// No description provided for @shifts_closeShift.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق الوردية'**
  String get shifts_closeShift;

  /// No description provided for @shifts_active.
  ///
  /// In ar, this message translates to:
  /// **'نشطة'**
  String get shifts_active;

  /// No description provided for @shifts_startTime.
  ///
  /// In ar, this message translates to:
  /// **'وقت البداية'**
  String get shifts_startTime;

  /// No description provided for @shifts_totalSales.
  ///
  /// In ar, this message translates to:
  /// **'إجمالي المبيعات'**
  String get shifts_totalSales;

  /// No description provided for @shifts_invoiceCount.
  ///
  /// In ar, this message translates to:
  /// **'عدد الفواتير'**
  String get shifts_invoiceCount;

  /// No description provided for @shifts_invoices.
  ///
  /// In ar, this message translates to:
  /// **'فاتورة'**
  String get shifts_invoices;

  /// No description provided for @shifts_openingBalance.
  ///
  /// In ar, this message translates to:
  /// **'الرصيد الافتتاحي'**
  String get shifts_openingBalance;

  /// No description provided for @shifts_closingBalance.
  ///
  /// In ar, this message translates to:
  /// **'الرصيد الختامي'**
  String get shifts_closingBalance;

  /// No description provided for @settings_printDesc.
  ///
  /// In ar, this message translates to:
  /// **'الطابعة وحجم الورق'**
  String get settings_printDesc;

  /// No description provided for @settings_tax.
  ///
  /// In ar, this message translates to:
  /// **'إعدادات الضريبة'**
  String get settings_tax;

  /// No description provided for @settings_taxDesc.
  ///
  /// In ar, this message translates to:
  /// **'نسبة الضريبة وإعداداتها'**
  String get settings_taxDesc;

  /// No description provided for @settings_storeInfo.
  ///
  /// In ar, this message translates to:
  /// **'بيانات المتجر'**
  String get settings_storeInfo;

  /// No description provided for @settings_storeInfoDesc.
  ///
  /// In ar, this message translates to:
  /// **'اسم المحل والعنوان والهاتف'**
  String get settings_storeInfoDesc;

  /// No description provided for @reports_dailySummary.
  ///
  /// In ar, this message translates to:
  /// **'ملخص اليوم'**
  String get reports_dailySummary;

  /// No description provided for @reports_dailySummaryDesc.
  ///
  /// In ar, this message translates to:
  /// **'مبيعات اليوم والإحصائيات'**
  String get reports_dailySummaryDesc;

  /// No description provided for @reports_salesReportDesc.
  ///
  /// In ar, this message translates to:
  /// **'تحليل المبيعات حسب الفترة'**
  String get reports_salesReportDesc;

  /// No description provided for @reports_productsReport.
  ///
  /// In ar, this message translates to:
  /// **'تقرير المنتجات'**
  String get reports_productsReport;

  /// No description provided for @reports_productsReportDesc.
  ///
  /// In ar, this message translates to:
  /// **'الأكثر مبيعاً والمخزون'**
  String get reports_productsReportDesc;

  /// No description provided for @reports_customersReport.
  ///
  /// In ar, this message translates to:
  /// **'تقرير العملاء'**
  String get reports_customersReport;

  /// No description provided for @reports_customersReportDesc.
  ///
  /// In ar, this message translates to:
  /// **'أرصدة العملاء والمديونيات'**
  String get reports_customersReportDesc;

  /// No description provided for @reports_totalSales.
  ///
  /// In ar, this message translates to:
  /// **'إجمالي المبيعات'**
  String get reports_totalSales;

  /// No description provided for @reports_invoiceCount.
  ///
  /// In ar, this message translates to:
  /// **'عدد الفواتير'**
  String get reports_invoiceCount;

  /// No description provided for @reports_cashSales.
  ///
  /// In ar, this message translates to:
  /// **'مبيعات نقدية'**
  String get reports_cashSales;

  /// No description provided for @reports_creditSales.
  ///
  /// In ar, this message translates to:
  /// **'مبيعات آجلة'**
  String get reports_creditSales;

  /// No description provided for @reports_paymentBreakdown.
  ///
  /// In ar, this message translates to:
  /// **'توزيع المدفوعات'**
  String get reports_paymentBreakdown;

  /// No description provided for @reports_cashInvoices.
  ///
  /// In ar, this message translates to:
  /// **'فواتير نقدية'**
  String get reports_cashInvoices;

  /// No description provided for @reports_creditInvoices.
  ///
  /// In ar, this message translates to:
  /// **'فواتير آجلة'**
  String get reports_creditInvoices;

  /// No description provided for @reports_recentInvoices.
  ///
  /// In ar, this message translates to:
  /// **'آخر الفواتير'**
  String get reports_recentInvoices;

  /// No description provided for @reports_averageSale.
  ///
  /// In ar, this message translates to:
  /// **'متوسط البيع'**
  String get reports_averageSale;

  /// No description provided for @reports_invoicesList.
  ///
  /// In ar, this message translates to:
  /// **'قائمة الفواتير'**
  String get reports_invoicesList;

  /// No description provided for @reports_date.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ'**
  String get reports_date;

  /// No description provided for @reports_total.
  ///
  /// In ar, this message translates to:
  /// **'الإجمالي'**
  String get reports_total;

  /// No description provided for @reports_status.
  ///
  /// In ar, this message translates to:
  /// **'الحالة'**
  String get reports_status;

  /// No description provided for @general_confirmDelete.
  ///
  /// In ar, this message translates to:
  /// **'هل أنت متأكد من الحذف؟'**
  String get general_confirmDelete;

  /// No description provided for @general_comingSoon.
  ///
  /// In ar, this message translates to:
  /// **'قريباً'**
  String get general_comingSoon;

  /// No description provided for @inventory_title.
  ///
  /// In ar, this message translates to:
  /// **'إدارة المخزون'**
  String get inventory_title;

  /// No description provided for @inventory_stockReport.
  ///
  /// In ar, this message translates to:
  /// **'جرد المخزون'**
  String get inventory_stockReport;

  /// No description provided for @inventory_printBarcode.
  ///
  /// In ar, this message translates to:
  /// **'طباعة الباركود'**
  String get inventory_printBarcode;

  /// No description provided for @inventory_export.
  ///
  /// In ar, this message translates to:
  /// **'تصدير'**
  String get inventory_export;

  /// No description provided for @inventory_import.
  ///
  /// In ar, this message translates to:
  /// **'استيراد'**
  String get inventory_import;

  /// No description provided for @inventory_totalProducts.
  ///
  /// In ar, this message translates to:
  /// **'إجمالي المنتجات'**
  String get inventory_totalProducts;

  /// No description provided for @inventory_stockValue.
  ///
  /// In ar, this message translates to:
  /// **'قيمة المخزون'**
  String get inventory_stockValue;

  /// No description provided for @inventory_outOfStock.
  ///
  /// In ar, this message translates to:
  /// **'منتجات نفذت'**
  String get inventory_outOfStock;

  /// No description provided for @inventory_lowStock.
  ///
  /// In ar, this message translates to:
  /// **'مخزون قليل'**
  String get inventory_lowStock;

  /// No description provided for @inventory_available.
  ///
  /// In ar, this message translates to:
  /// **'متوفر'**
  String get inventory_available;

  /// No description provided for @inventory_searchProduct.
  ///
  /// In ar, this message translates to:
  /// **'البحث عن منتج...'**
  String get inventory_searchProduct;

  /// No description provided for @inventory_allCategories.
  ///
  /// In ar, this message translates to:
  /// **'كل الأقسام'**
  String get inventory_allCategories;

  /// No description provided for @inventory_noProducts.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد منتجات'**
  String get inventory_noProducts;

  /// No description provided for @inventory_generateBarcode.
  ///
  /// In ar, this message translates to:
  /// **'توليد'**
  String get inventory_generateBarcode;

  /// No description provided for @inventory_multipleUnits.
  ///
  /// In ar, this message translates to:
  /// **'وحدات متعددة'**
  String get inventory_multipleUnits;

  /// No description provided for @inventory_basePrices.
  ///
  /// In ar, this message translates to:
  /// **'الأسعار الأساسية'**
  String get inventory_basePrices;

  /// No description provided for @inventory_productImage.
  ///
  /// In ar, this message translates to:
  /// **'صورة المنتج'**
  String get inventory_productImage;

  /// No description provided for @products_basicInfo.
  ///
  /// In ar, this message translates to:
  /// **'المعلومات الأساسية'**
  String get products_basicInfo;

  /// No description provided for @products_pricingTab.
  ///
  /// In ar, this message translates to:
  /// **'الأسعار والصورة'**
  String get products_pricingTab;

  /// No description provided for @products_unitsTab.
  ///
  /// In ar, this message translates to:
  /// **'الوحدات المتعددة'**
  String get products_unitsTab;

  /// No description provided for @products_nameAr.
  ///
  /// In ar, this message translates to:
  /// **'الاسم بالعربي'**
  String get products_nameAr;

  /// No description provided for @products_nameEn.
  ///
  /// In ar, this message translates to:
  /// **'الاسم بالإنجليزي'**
  String get products_nameEn;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
