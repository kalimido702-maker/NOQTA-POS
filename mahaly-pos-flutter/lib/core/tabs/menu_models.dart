/// Menu Models - Menu structure for tabs dropdown.
/// Uses l10n keys for labels instead of hardcoded text.

import 'package:flutter/material.dart';

import '../localization/arb/app_localizations.dart';

/// Menu item key for l10n lookup
enum MenuItemKey {
  // Main pages
  pos,
  customers,
  invoiceHistory,
  reports,

  // Management
  inventory,
  productCategories,
  suppliers,
  purchases,
  employees,
  employeeAdvances,
  promotions,
  installments,
  credit,

  // Finance
  depositSources,
  deposits,
  expenseCategories,
  expenses,

  // Shifts & Returns
  shifts,
  salesReturns,
  purchaseReturns,

  // Restaurant
  restaurant,

  // WhatsApp
  whatsappManagement,
  whatsappCampaigns,

  // Basic Settings
  units,
  priceTypes,
  paymentMethods,

  // System
  settings,
  rolesPermissions,
  printSettings,
}

/// Menu group key for l10n lookup
enum MenuGroupKey {
  mainPages,
  management,
  finance,
  shiftsAndReturns,
  restaurants,
  whatsapp,
  basicSettings,
  system,
}

/// Extension for getting localized names
extension MenuGroupKeyL10n on MenuGroupKey {
  String getName(AppLocalizations l10n) {
    switch (this) {
      case MenuGroupKey.mainPages:
        return l10n.menu_mainPages;
      case MenuGroupKey.management:
        return l10n.menu_management;
      case MenuGroupKey.finance:
        return l10n.menu_finance;
      case MenuGroupKey.shiftsAndReturns:
        return l10n.menu_shiftsAndReturns;
      case MenuGroupKey.restaurants:
        return l10n.menu_restaurants;
      case MenuGroupKey.whatsapp:
        return l10n.menu_whatsapp;
      case MenuGroupKey.basicSettings:
        return l10n.menu_basicSettings;
      case MenuGroupKey.system:
        return l10n.menu_system;
    }
  }
}

/// Extension for getting localized page names
extension MenuItemKeyL10n on MenuItemKey {
  String getName(AppLocalizations l10n) {
    switch (this) {
      case MenuItemKey.pos:
        return l10n.page_pos;
      case MenuItemKey.customers:
        return l10n.page_customers;
      case MenuItemKey.invoiceHistory:
        return l10n.page_invoiceHistory;
      case MenuItemKey.reports:
        return l10n.page_reports;
      case MenuItemKey.inventory:
        return l10n.page_inventory;
      case MenuItemKey.productCategories:
        return l10n.page_productCategories;
      case MenuItemKey.suppliers:
        return l10n.page_suppliers;
      case MenuItemKey.purchases:
        return l10n.page_purchases;
      case MenuItemKey.employees:
        return l10n.page_employees;
      case MenuItemKey.employeeAdvances:
        return l10n.page_employeeAdvances;
      case MenuItemKey.promotions:
        return l10n.page_promotions;
      case MenuItemKey.installments:
        return l10n.page_installments;
      case MenuItemKey.credit:
        return l10n.page_credit;
      case MenuItemKey.depositSources:
        return l10n.page_depositSources;
      case MenuItemKey.deposits:
        return l10n.page_deposits;
      case MenuItemKey.expenseCategories:
        return l10n.page_expenseCategories;
      case MenuItemKey.expenses:
        return l10n.page_expenses;
      case MenuItemKey.shifts:
        return l10n.page_shifts;
      case MenuItemKey.salesReturns:
        return l10n.page_salesReturns;
      case MenuItemKey.purchaseReturns:
        return l10n.page_purchaseReturns;
      case MenuItemKey.restaurant:
        return l10n.page_restaurant;
      case MenuItemKey.whatsappManagement:
        return l10n.page_whatsappManagement;
      case MenuItemKey.whatsappCampaigns:
        return l10n.page_whatsappCampaigns;
      case MenuItemKey.units:
        return l10n.page_units;
      case MenuItemKey.priceTypes:
        return l10n.page_priceTypes;
      case MenuItemKey.paymentMethods:
        return l10n.page_paymentMethods;
      case MenuItemKey.settings:
        return l10n.page_settings;
      case MenuItemKey.rolesPermissions:
        return l10n.page_rolesPermissions;
      case MenuItemKey.printSettings:
        return l10n.page_printSettings;
    }
  }
}

/// Single menu item
class MenuItem {
  final String path;
  final String permission;
  final MenuItemKey nameKey;
  final IconData icon;
  final String? licenseFeature;

  const MenuItem({
    required this.path,
    required this.permission,
    required this.nameKey,
    required this.icon,
    this.licenseFeature,
  });
}

/// Menu group containing multiple items
class MenuGroup {
  final MenuGroupKey labelKey;
  final List<MenuItem> items;

  const MenuGroup({required this.labelKey, required this.items});
}

/// All menu groups - matching Electron TabBar menuGroups
class MenuGroups {
  MenuGroups._();

  static const List<MenuGroup> all = [
    // ==================== الصفحات الرئيسية ====================
    MenuGroup(
      labelKey: MenuGroupKey.mainPages,
      items: [
        MenuItem(
          path: '/',
          permission: 'invoices',
          nameKey: MenuItemKey.pos,
          icon: Icons.shopping_cart_rounded,
        ),
        MenuItem(
          path: '/customers',
          permission: 'customers',
          nameKey: MenuItemKey.customers,
          icon: Icons.people_rounded,
        ),
        MenuItem(
          path: '/invoices',
          permission: 'invoices',
          nameKey: MenuItemKey.invoiceHistory,
          icon: Icons.receipt_long_rounded,
        ),
        MenuItem(
          path: '/reports',
          permission: 'reports',
          nameKey: MenuItemKey.reports,
          icon: Icons.bar_chart_rounded,
        ),
      ],
    ),

    // ==================== الإدارة ====================
    MenuGroup(
      labelKey: MenuGroupKey.management,
      items: [
        MenuItem(
          path: '/inventory',
          permission: 'products',
          nameKey: MenuItemKey.inventory,
          icon: Icons.inventory_2_rounded,
        ),
        MenuItem(
          path: '/product-categories',
          permission: 'products',
          nameKey: MenuItemKey.productCategories,
          icon: Icons.folder_rounded,
        ),
        MenuItem(
          path: '/suppliers',
          permission: 'suppliers',
          nameKey: MenuItemKey.suppliers,
          icon: Icons.local_shipping_rounded,
        ),
        MenuItem(
          path: '/purchases',
          permission: 'purchases',
          nameKey: MenuItemKey.purchases,
          icon: Icons.shopping_bag_rounded,
        ),
        MenuItem(
          path: '/employees',
          permission: 'employees',
          nameKey: MenuItemKey.employees,
          icon: Icons.badge_rounded,
        ),
        MenuItem(
          path: '/employee-advances',
          permission: 'employeeAdvances',
          nameKey: MenuItemKey.employeeAdvances,
          icon: Icons.attach_money_rounded,
        ),
        MenuItem(
          path: '/promotions',
          permission: 'promotions',
          nameKey: MenuItemKey.promotions,
          icon: Icons.local_offer_rounded,
        ),
        MenuItem(
          path: '/installments',
          permission: 'installments',
          nameKey: MenuItemKey.installments,
          icon: Icons.calendar_month_rounded,
        ),
        MenuItem(
          path: '/credit',
          permission: 'credit',
          nameKey: MenuItemKey.credit,
          icon: Icons.credit_card_rounded,
        ),
      ],
    ),

    // ==================== المالية ====================
    MenuGroup(
      labelKey: MenuGroupKey.finance,
      items: [
        MenuItem(
          path: '/deposit-sources',
          permission: 'depositSources',
          nameKey: MenuItemKey.depositSources,
          icon: Icons.account_balance_rounded,
        ),
        MenuItem(
          path: '/deposits',
          permission: 'deposits',
          nameKey: MenuItemKey.deposits,
          icon: Icons.savings_rounded,
        ),
        MenuItem(
          path: '/expense-categories',
          permission: 'expenseCategories',
          nameKey: MenuItemKey.expenseCategories,
          icon: Icons.category_rounded,
        ),
        MenuItem(
          path: '/expenses',
          permission: 'expenses',
          nameKey: MenuItemKey.expenses,
          icon: Icons.money_off_rounded,
        ),
      ],
    ),

    // ==================== الورديات والمرتجعات ====================
    MenuGroup(
      labelKey: MenuGroupKey.shiftsAndReturns,
      items: [
        MenuItem(
          path: '/shifts',
          permission: 'shifts',
          nameKey: MenuItemKey.shifts,
          icon: Icons.access_time_rounded,
        ),
        MenuItem(
          path: '/sales-returns',
          permission: 'returns',
          nameKey: MenuItemKey.salesReturns,
          icon: Icons.assignment_return_rounded,
        ),
        MenuItem(
          path: '/purchase-returns',
          permission: 'returns',
          nameKey: MenuItemKey.purchaseReturns,
          icon: Icons.assignment_return_rounded,
        ),
      ],
    ),

    // ==================== المطاعم ====================
    MenuGroup(
      labelKey: MenuGroupKey.restaurants,
      items: [
        MenuItem(
          path: '/restaurant',
          permission: 'restaurant',
          nameKey: MenuItemKey.restaurant,
          icon: Icons.restaurant_rounded,
          licenseFeature: 'restaurant',
        ),
      ],
    ),

    // ==================== الواتساب ====================
    MenuGroup(
      labelKey: MenuGroupKey.whatsapp,
      items: [
        MenuItem(
          path: '/whatsapp-management',
          permission: 'settings',
          nameKey: MenuItemKey.whatsappManagement,
          icon: Icons.message_rounded,
          licenseFeature: 'whatsapp',
        ),
        MenuItem(
          path: '/whatsapp-campaigns',
          permission: 'settings',
          nameKey: MenuItemKey.whatsappCampaigns,
          icon: Icons.campaign_rounded,
          licenseFeature: 'whatsapp',
        ),
      ],
    ),

    // ==================== الإعدادات الأساسية ====================
    MenuGroup(
      labelKey: MenuGroupKey.basicSettings,
      items: [
        MenuItem(
          path: '/units',
          permission: 'settings',
          nameKey: MenuItemKey.units,
          icon: Icons.straighten_rounded,
        ),
        MenuItem(
          path: '/price-types',
          permission: 'settings',
          nameKey: MenuItemKey.priceTypes,
          icon: Icons.price_change_rounded,
        ),
        MenuItem(
          path: '/payment-methods',
          permission: 'settings',
          nameKey: MenuItemKey.paymentMethods,
          icon: Icons.payment_rounded,
        ),
      ],
    ),

    // ==================== النظام ====================
    MenuGroup(
      labelKey: MenuGroupKey.system,
      items: [
        MenuItem(
          path: '/settings',
          permission: 'settings',
          nameKey: MenuItemKey.settings,
          icon: Icons.settings_rounded,
        ),
        MenuItem(
          path: '/roles-permissions',
          permission: 'settings',
          nameKey: MenuItemKey.rolesPermissions,
          icon: Icons.admin_panel_settings_rounded,
        ),
        MenuItem(
          path: '/print-settings',
          permission: 'settings',
          nameKey: MenuItemKey.printSettings,
          icon: Icons.print_rounded,
        ),
      ],
    ),
  ];
}
