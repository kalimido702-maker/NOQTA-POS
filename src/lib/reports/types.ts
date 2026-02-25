/**
 * Report Types - أنواع التقارير
 */

// أنواع التقارير المتاحة
export type ReportType =
    | 'sales'
    | 'purchases'
    | 'salesReturns'
    | 'purchaseReturns'
    | 'groupSales'
    | 'productSales'
    | 'inventory'
    | 'attendance'
    | 'salesTypes'
    | 'userDiscounts'
    | 'netProfit'
    | 'tax';

// نوع التقرير (مفصل أو مجمع)
export type ReportDetailLevel = 'detailed' | 'summary';

// فلاتر التقرير
export interface ReportFilters {
    startDate: string;
    endDate: string;
    detailLevel: ReportDetailLevel;
    employeeId?: string;
    departmentId?: string;
    customerId?: string;
    productId?: string;
    categoryId?: string;
    paymentMethodId?: string;
}

// معلومات التقرير
export interface ReportInfo {
    id: ReportType;
    name: string;
    icon: string;
    description: string;
}

// قائمة التقارير المتاحة
export const AVAILABLE_REPORTS: ReportInfo[] = [
    {
        id: 'sales',
        name: 'تقرير المبيعات',
        icon: 'BarChart3',
        description: 'عرض جميع فواتير المبيعات',
    },
    {
        id: 'purchases',
        name: 'تقرير المشتريات',
        icon: 'ShoppingCart',
        description: 'عرض جميع فواتير المشتريات',
    },
    {
        id: 'salesReturns',
        name: 'تقرير مرتجع المبيعات',
        icon: 'Undo2',
        description: 'عرض مرتجعات المبيعات',
    },
    {
        id: 'purchaseReturns',
        name: 'تقرير مرتجع المشتريات',
        icon: 'Redo2',
        description: 'عرض مرتجعات المشتريات',
    },
    {
        id: 'groupSales',
        name: 'تقرير مبيعات المجموعات',
        icon: 'FolderOpen',
        description: 'المبيعات حسب الفئات',
    },
    {
        id: 'productSales',
        name: 'تقرير مبيعات الأصناف',
        icon: 'Package',
        description: 'المبيعات حسب المنتجات',
    },
    {
        id: 'inventory',
        name: 'تقرير الجرد',
        icon: 'ClipboardList',
        description: 'جرد المخزون والكميات المتوفرة',
    },
    {
        id: 'attendance',
        name: 'تقرير الحضور والانصراف',
        icon: 'Clock',
        description: 'سجل حضور الموظفين',
    },
    {
        id: 'salesTypes',
        name: 'تقرير أنواع البيع',
        icon: 'CreditCard',
        description: 'المبيعات حسب طريقة الدفع',
    },
    {
        id: 'userDiscounts',
        name: 'تقرير خصومات المستخدمين',
        icon: 'Percent',
        description: 'الخصومات المقدمة من الموظفين',
    },
    {
        id: 'netProfit',
        name: 'تقرير صافي الأرباح',
        icon: 'TrendingUp',
        description: 'صافي الأرباح بعد المصاريف',
    },
    {
        id: 'tax',
        name: 'تقرير الإقرار الضريبي',
        icon: 'Receipt',
        description: 'ملخص الضرائب المستحقة',
    },
];

// عمود في جدول التقرير
export interface ReportColumn {
    key: string;
    label: string;
    align?: 'left' | 'center' | 'right';
    format?: 'currency' | 'date' | 'datetime' | 'number' | 'percentage';
    width?: string;
}

// صف في جدول التقرير
export interface ReportRow {
    [key: string]: string | number | boolean | null | undefined;
}

// ملخص التقرير
export interface ReportSummary {
    label: string;
    value: string | number;
    format?: 'currency' | 'number' | 'percentage';
    highlight?: boolean;
}

// بيانات التقرير الكاملة
export interface ReportData {
    title: string;
    subtitle?: string;
    generatedAt: string;
    period: {
        from: string;
        to: string;
    };
    columns: ReportColumn[];
    rows: ReportRow[];
    summaries: ReportSummary[];
    totalRecords: number;
    filters: ReportFilters;
}

// واجهة مولد التقرير
export interface ReportGenerator {
    generate(filters: ReportFilters): Promise<ReportData>;
}

// حالة التقرير
export interface ReportState {
    selectedReport: ReportType | null;
    filters: ReportFilters;
    data: ReportData | null;
    loading: boolean;
    error: string | null;
}

// الإعدادات الافتراضية للفلاتر
export const getDefaultFilters = (): ReportFilters => {
    const today = new Date();
    const firstDayOfMonth = new Date(today.getFullYear(), today.getMonth(), 1);

    return {
        startDate: firstDayOfMonth.toISOString().split('T')[0],
        endDate: today.toISOString().split('T')[0],
        detailLevel: 'detailed',
    };
};
