/**
 * User Discounts Report Generator - مولد تقرير خصومات المستخدمين
 */

import { ReportData, ReportFilters, ReportColumn, ReportRow, ReportSummary } from '../types';
import { db, Invoice, Employee } from '@/shared/lib/indexedDB';

export async function generateUserDiscountsReport(
    filters: ReportFilters,
    currency: string = 'EGP'
): Promise<ReportData> {
    // Load data
    const [invoices, employees] = await Promise.all([
        db.getAll<Invoice>('invoices'),
        db.getAll<Employee>('employees'),
    ]);

    // Filter by date range
    const startDate = new Date(filters.startDate);
    const endDate = new Date(filters.endDate);
    endDate.setHours(23, 59, 59, 999);

    // Only get invoices with discounts
    const invoicesWithDiscount = invoices.filter((inv) => {
        const invDate = new Date(inv.createdAt);
        const inRange = invDate >= startDate && invDate <= endDate;
        const hasDiscount = (inv.discount || 0) > 0;
        return inRange && hasDiscount;
    });

    // Filter by employee if specified
    let filteredInvoices = invoicesWithDiscount;
    if (filters.employeeId) {
        filteredInvoices = filteredInvoices.filter((inv) => inv.userId === filters.employeeId);
    }

    // Group by employee
    const employeeDiscounts = new Map<string, {
        name: string;
        invoiceCount: number;
        totalDiscount: number;
        totalSales: number;
        avgDiscount: number;
    }>();

    filteredInvoices.forEach((inv) => {
        const empId = inv.userId || 'unknown';
        const employee = employees.find((e) => e.id === empId);
        const empName = inv.userName || employee?.name || 'غير معروف';
        const discount = inv.discount || 0;

        const existing = employeeDiscounts.get(empId) || {
            name: empName,
            invoiceCount: 0,
            totalDiscount: 0,
            totalSales: 0,
            avgDiscount: 0,
        };

        employeeDiscounts.set(empId, {
            name: empName,
            invoiceCount: existing.invoiceCount + 1,
            totalDiscount: existing.totalDiscount + discount,
            totalSales: existing.totalSales + inv.total,
            avgDiscount: 0, // Will calculate after
        });
    });

    // Calculate average discount per employee
    employeeDiscounts.forEach((data, id) => {
        employeeDiscounts.set(id, {
            ...data,
            avgDiscount: data.invoiceCount > 0 ? data.totalDiscount / data.invoiceCount : 0,
        });
    });

    // Define columns based on detail level
    const columns: ReportColumn[] =
        filters.detailLevel === 'detailed'
            ? [
                { key: 'invoiceNumber', label: 'رقم الفاتورة', align: 'center' },
                { key: 'date', label: 'التاريخ', format: 'datetime' },
                { key: 'employeeName', label: 'الموظف' },
                { key: 'subtotal', label: 'المبلغ قبل الخصم', format: 'currency' },
                { key: 'discount', label: 'الخصم', format: 'currency' },
                { key: 'discountPercentage', label: 'نسبة الخصم', align: 'center', format: 'percentage' },
                { key: 'total', label: 'الإجمالي', format: 'currency' },
            ]
            : [
                { key: 'employeeName', label: 'الموظف' },
                { key: 'invoiceCount', label: 'عدد الفواتير', align: 'center', format: 'number' },
                { key: 'totalSales', label: 'إجمالي المبيعات', format: 'currency' },
                { key: 'totalDiscount', label: 'إجمالي الخصومات', format: 'currency' },
                { key: 'avgDiscount', label: 'متوسط الخصم', format: 'currency' },
            ];

    // Generate rows
    let rows: ReportRow[] = [];

    if (filters.detailLevel === 'detailed') {
        // Detailed: show each invoice
        rows = filteredInvoices
            .sort((a, b) => new Date(b.createdAt).getTime() - new Date(a.createdAt).getTime())
            .map((inv) => {
                const employee = employees.find((e) => e.id === inv.userId);
                const discount = inv.discount || 0;
                const subtotal = inv.subtotal || (inv.total + discount);
                const discountPercentage = subtotal > 0 ? (discount / subtotal) * 100 : 0;

                return {
                    invoiceNumber: inv.id.slice(0, 8),
                    date: inv.createdAt,
                    employeeName: inv.userName || employee?.name || 'غير معروف',
                    subtotal,
                    discount,
                    discountPercentage,
                    total: inv.total,
                };
            });
    } else {
        // Summary: group by employee
        rows = Array.from(employeeDiscounts.entries())
            .sort((a, b) => b[1].totalDiscount - a[1].totalDiscount)
            .map(([id, data]) => ({
                employeeName: data.name,
                invoiceCount: data.invoiceCount,
                totalSales: data.totalSales,
                totalDiscount: data.totalDiscount,
                avgDiscount: data.avgDiscount,
            }));
    }

    // Calculate summaries
    const totalDiscount = filteredInvoices.reduce((sum, inv) => sum + (inv.discount || 0), 0);
    const totalSales = filteredInvoices.reduce((sum, inv) => sum + inv.total, 0);
    const avgDiscountPercentage = totalSales > 0 ? (totalDiscount / (totalSales + totalDiscount)) * 100 : 0;

    const summaries: ReportSummary[] = [
        { label: 'عدد الفواتير بخصم', value: filteredInvoices.length, format: 'number' },
        { label: 'عدد الموظفين', value: employeeDiscounts.size, format: 'number' },
        { label: 'إجمالي المبيعات', value: totalSales, format: 'currency' },
        { label: 'إجمالي الخصومات', value: totalDiscount, format: 'currency', highlight: true },
        { label: 'متوسط نسبة الخصم', value: avgDiscountPercentage, format: 'percentage' },
    ];

    return {
        title: 'تقرير خصومات المستخدمين',
        subtitle: filters.detailLevel === 'detailed' ? 'تقرير مفصل' : 'تقرير مجمع',
        generatedAt: new Date().toISOString(),
        period: {
            from: filters.startDate,
            to: filters.endDate,
        },
        columns,
        rows,
        summaries,
        totalRecords: filteredInvoices.length,
        filters,
    };
}
