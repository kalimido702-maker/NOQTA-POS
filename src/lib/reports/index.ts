/**
 * Reports Module Index - تصدير جميع مولدات التقارير
 */

export * from './types';

// Report Generators
export { generateSalesReport } from './generators/salesReportGenerator';
export { generatePurchasesReport } from './generators/purchasesReportGenerator';
export { generateSalesReturnsReport } from './generators/salesReturnsReportGenerator';
export { generatePurchaseReturnsReport } from './generators/purchaseReturnsReportGenerator';
export { generateGroupSalesReport } from './generators/groupSalesReportGenerator';
export { generateProductSalesReport } from './generators/productSalesReportGenerator';
export { generateInventoryReport } from './generators/inventoryReportGenerator';
export { generateAttendanceReport } from './generators/attendanceReportGenerator';
export { generateSalesTypesReport } from './generators/salesTypesReportGenerator';
export { generateUserDiscountsReport } from './generators/userDiscountsReportGenerator';
export { generateNetProfitReport } from './generators/netProfitReportGenerator';
export { generateTaxReport } from './generators/taxReportGenerator';

import { ReportType, ReportFilters, ReportData } from './types';
import { generateSalesReport } from './generators/salesReportGenerator';
import { generatePurchasesReport } from './generators/purchasesReportGenerator';
import { generateSalesReturnsReport } from './generators/salesReturnsReportGenerator';
import { generatePurchaseReturnsReport } from './generators/purchaseReturnsReportGenerator';
import { generateGroupSalesReport } from './generators/groupSalesReportGenerator';
import { generateProductSalesReport } from './generators/productSalesReportGenerator';
import { generateInventoryReport } from './generators/inventoryReportGenerator';
import { generateAttendanceReport } from './generators/attendanceReportGenerator';
import { generateSalesTypesReport } from './generators/salesTypesReportGenerator';
import { generateUserDiscountsReport } from './generators/userDiscountsReportGenerator';
import { generateNetProfitReport } from './generators/netProfitReportGenerator';
import { generateTaxReport } from './generators/taxReportGenerator';

/**
 * مولد التقارير الموحد
 * يختار المولد المناسب بناءً على نوع التقرير
 */
export async function generateReport(
    reportType: ReportType,
    filters: ReportFilters,
    currency: string = 'EGP'
): Promise<ReportData> {
    switch (reportType) {
        case 'sales':
            return generateSalesReport(filters, currency);
        case 'purchases':
            return generatePurchasesReport(filters, currency);
        case 'salesReturns':
            return generateSalesReturnsReport(filters, currency);
        case 'purchaseReturns':
            return generatePurchaseReturnsReport(filters, currency);
        case 'groupSales':
            return generateGroupSalesReport(filters, currency);
        case 'productSales':
            return generateProductSalesReport(filters, currency);
        case 'inventory':
            return generateInventoryReport(filters, currency);
        case 'attendance':
            return generateAttendanceReport(filters, currency);
        case 'salesTypes':
            return generateSalesTypesReport(filters, currency);
        case 'userDiscounts':
            return generateUserDiscountsReport(filters, currency);
        case 'netProfit':
            return generateNetProfitReport(filters, currency);
        case 'tax':
            return generateTaxReport(filters, currency);
        default:
            throw new Error(`Unknown report type: ${reportType}`);
    }
}
