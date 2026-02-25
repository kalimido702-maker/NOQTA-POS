/**
 * Tax Report Generator - مولد تقرير الإقرار الضريبي
 */

import { ReportData, ReportFilters, ReportColumn, ReportRow, ReportSummary } from '../types';
import { db, Invoice, SalesReturn } from '@/shared/lib/indexedDB';

export async function generateTaxReport(
    filters: ReportFilters,
    currency: string = 'EGP'
): Promise<ReportData> {
    // Load data
    const [invoices, salesReturns] = await Promise.all([
        db.getAll<Invoice>('invoices'),
        db.getAll<SalesReturn>('salesReturns'),
    ]);

    // Filter by date range
    const startDate = new Date(filters.startDate);
    const endDate = new Date(filters.endDate);
    endDate.setHours(23, 59, 59, 999);

    const filteredInvoices = invoices.filter((inv) => {
        const invDate = new Date(inv.createdAt);
        return invDate >= startDate && invDate <= endDate;
    });

    const filteredReturns = salesReturns.filter((r) => {
        const rDate = new Date(r.createdAt);
        return rDate >= startDate && rDate <= endDate;
    });

    // Calculate tax by rate (assuming standard 14% VAT in Egypt)
    const taxRate = 14; // Standard VAT rate

    // Sales tax calculation
    const totalSales = filteredInvoices.reduce((sum, inv) => sum + inv.total, 0);
    const salesTax = filteredInvoices.reduce((sum, inv) => sum + (inv.tax || 0), 0);
    const salesBeforeTax = totalSales - salesTax;

    // Returns tax calculation  
    const totalReturns = filteredReturns.reduce((sum, r) => sum + r.total, 0);
    const returnsTax = filteredReturns.reduce((sum, r) => sum + (r.tax || 0), 0);

    // Net tax
    const netTax = salesTax - returnsTax;

    // Define columns
    const columns: ReportColumn[] =
        filters.detailLevel === 'detailed'
            ? [
                { key: 'invoiceNumber', label: 'رقم الفاتورة', align: 'center' },
                { key: 'date', label: 'التاريخ', format: 'datetime' },
                { key: 'subtotal', label: 'المبلغ قبل الضريبة', format: 'currency' },
                { key: 'taxRate', label: 'نسبة الضريبة', align: 'center', format: 'percentage' },
                { key: 'tax', label: 'قيمة الضريبة', format: 'currency' },
                { key: 'total', label: 'الإجمالي', format: 'currency' },
            ]
            : [
                { key: 'category', label: 'البند' },
                { key: 'count', label: 'العدد', align: 'center', format: 'number' },
                { key: 'amountBeforeTax', label: 'قبل الضريبة', format: 'currency' },
                { key: 'taxAmount', label: 'الضريبة', format: 'currency' },
                { key: 'totalAmount', label: 'الإجمالي', format: 'currency' },
            ];

    // Generate rows
    let rows: ReportRow[] = [];

    if (filters.detailLevel === 'detailed') {
        // All invoices with tax
        rows = filteredInvoices
            .filter((inv) => (inv.tax || 0) > 0)
            .sort((a, b) => new Date(b.createdAt).getTime() - new Date(a.createdAt).getTime())
            .map((inv) => {
                const tax = inv.tax || 0;
                const subtotal = (inv.subtotal || inv.total - tax);
                const actualTaxRate = subtotal > 0 ? (tax / subtotal) * 100 : taxRate;

                return {
                    invoiceNumber: inv.id.slice(0, 8),
                    date: inv.createdAt,
                    subtotal,
                    taxRate: actualTaxRate,
                    tax,
                    total: inv.total,
                };
            });
    } else {
        // Summary view
        rows = [
            {
                category: 'المبيعات الخاضعة للضريبة',
                count: filteredInvoices.filter((inv) => (inv.tax || 0) > 0).length,
                amountBeforeTax: salesBeforeTax,
                taxAmount: salesTax,
                totalAmount: totalSales,
            },
            {
                category: 'المرتجعات الخاضعة للضريبة',
                count: filteredReturns.filter((r) => (r.tax || 0) > 0).length,
                amountBeforeTax: totalReturns - returnsTax,
                taxAmount: returnsTax,
                totalAmount: totalReturns,
            },
            {
                category: 'صافي الضريبة المستحقة',
                count: filteredInvoices.length - filteredReturns.length,
                amountBeforeTax: salesBeforeTax - (totalReturns - returnsTax),
                taxAmount: netTax,
                totalAmount: totalSales - totalReturns,
            },
        ];
    }

    // Calculate summaries
    const taxableInvoices = filteredInvoices.filter((inv) => (inv.tax || 0) > 0).length;
    const nonTaxableInvoices = filteredInvoices.filter((inv) => (inv.tax || 0) === 0).length;

    const summaries: ReportSummary[] = [
        { label: 'فواتير خاضعة للضريبة', value: taxableInvoices, format: 'number' },
        { label: 'فواتير معفاة', value: nonTaxableInvoices, format: 'number' },
        { label: 'إجمالي المبيعات (قبل الضريبة)', value: salesBeforeTax, format: 'currency' },
        { label: 'ضريبة المبيعات', value: salesTax, format: 'currency' },
        { label: 'ضريبة المرتجعات (مستردة)', value: returnsTax, format: 'currency' },
        { label: 'صافي الضريبة المستحقة', value: netTax, format: 'currency', highlight: true },
    ];

    return {
        title: 'تقرير الإقرار الضريبي',
        subtitle: `نسبة الضريبة: ${taxRate}%`,
        generatedAt: new Date().toISOString(),
        period: {
            from: filters.startDate,
            to: filters.endDate,
        },
        columns,
        rows,
        summaries,
        totalRecords: taxableInvoices,
        filters,
    };
}
