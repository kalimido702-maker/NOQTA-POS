/// ==================== Path to Tab Info ====================
/// Maps paths to tab information (title, icon).
/// Matches Electron pathToTabInfo.

import 'package:flutter/material.dart';

/// Tab info for a path
class TabInfo {
  final String title;
  final IconData icon;

  const TabInfo({required this.title, required this.icon});
}

/// Mapping of paths to tab info
const Map<String, TabInfo> pathToTabInfo = {
  // Main Pages
  '/': TabInfo(title: 'نقطة البيع', icon: Icons.shopping_cart_rounded),
  '/customers': TabInfo(title: 'العملاء', icon: Icons.people_rounded),
  '/invoices': TabInfo(title: 'الفواتير', icon: Icons.receipt_long_rounded),
  '/reports': TabInfo(title: 'التقارير', icon: Icons.bar_chart_rounded),

  // Management
  '/inventory': TabInfo(title: 'المخزون', icon: Icons.inventory_2_rounded),
  '/products': TabInfo(title: 'المنتجات', icon: Icons.inventory_2_rounded),
  '/product-categories': TabInfo(
    title: 'التصنيفات',
    icon: Icons.folder_rounded,
  ),
  '/suppliers': TabInfo(title: 'الموردين', icon: Icons.local_shipping_rounded),
  '/purchases': TabInfo(title: 'المشتريات', icon: Icons.shopping_bag_rounded),
  '/purchase-returns': TabInfo(
    title: 'مرتجع المشتريات',
    icon: Icons.assignment_return_rounded,
  ),
  '/sales-returns': TabInfo(
    title: 'مرتجع المبيعات',
    icon: Icons.assignment_return_rounded,
  ),
  '/employees': TabInfo(title: 'الموظفين', icon: Icons.badge_rounded),
  '/employee-advances': TabInfo(
    title: 'السلف',
    icon: Icons.attach_money_rounded,
  ),
  '/employee-deductions': TabInfo(
    title: 'الخصومات',
    icon: Icons.money_off_rounded,
  ),

  // Finance
  '/expenses': TabInfo(title: 'المصروفات', icon: Icons.money_off_rounded),
  '/expense-categories': TabInfo(
    title: 'تصنيفات المصروفات',
    icon: Icons.category_rounded,
  ),
  '/deposits': TabInfo(title: 'الإيداعات', icon: Icons.savings_rounded),
  '/deposit-sources': TabInfo(
    title: 'مصادر الإيداع',
    icon: Icons.account_balance_rounded,
  ),
  '/credit': TabInfo(title: 'الآجل', icon: Icons.credit_card_rounded),
  '/installments': TabInfo(
    title: 'التقسيط',
    icon: Icons.calendar_month_rounded,
  ),
  '/payment-methods': TabInfo(title: 'طرق الدفع', icon: Icons.payment_rounded),

  // Shifts & Returns
  '/shifts': TabInfo(title: 'الورديات', icon: Icons.access_time_rounded),
  '/promotions': TabInfo(title: 'العروض', icon: Icons.local_offer_rounded),

  // Settings
  '/units': TabInfo(title: 'الوحدات', icon: Icons.straighten_rounded),
  '/price-types': TabInfo(
    title: 'أنواع الأسعار',
    icon: Icons.price_change_rounded,
  ),
  '/settings': TabInfo(title: 'الإعدادات', icon: Icons.settings_rounded),
  '/roles-permissions': TabInfo(
    title: 'الأدوار والصلاحيات',
    icon: Icons.admin_panel_settings_rounded,
  ),
  '/print-settings': TabInfo(
    title: 'إعدادات الطباعة',
    icon: Icons.print_rounded,
  ),

  // Special
  '/restaurant': TabInfo(title: 'المطعم', icon: Icons.restaurant_rounded),
  '/whatsapp-management': TabInfo(
    title: 'الواتساب',
    icon: Icons.message_rounded,
  ),
  '/whatsapp-campaigns': TabInfo(
    title: 'حملات الواتساب',
    icon: Icons.campaign_rounded,
  ),
  '/pos': TabInfo(title: 'نقطة البيع', icon: Icons.shopping_cart_rounded),
};

/// Get tab info for a path, with fallback
TabInfo getTabInfoForPath(String path) {
  return pathToTabInfo[path] ??
      TabInfo(title: path, icon: Icons.article_rounded);
}
