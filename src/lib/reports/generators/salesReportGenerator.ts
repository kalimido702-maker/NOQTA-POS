/**
 * Sales Report Generator - مولد تقرير المبيعات
 */

import { ReportData, ReportFilters, ReportColumn, ReportRow, ReportSummary } from '../types';
import { db, Invoice, Customer, Employee } from '@/shared/lib/indexedDB';

export async function generateSalesReport(
    filters: ReportFilters,
    currency: string = 'EGP'
): Promise<ReportData> {
    // Load data
    const [invoices, customers, employees] = await Promise.all([
        db.getAll<Invoice>('invoices'),
        db.getAll<Customer>('customers'),
        db.getAll<Employee>('employees'),
    ]);

    // Filter by date range
    const startDate = new Date(filters.startDate);
    const endDate = new Date(filters.endDate);
    endDate.setHours(23, 59, 59, 999);

    let filteredInvoices = invoices.filter((inv) => {
        const invDate = new Date(inv.createdAt);
        return invDate >= startDate && invDate <= endDate;
    });

    // Filter by employee
    if (filters.employeeId) {
        filteredInvoices = filteredInvoices.filter(
            (inv) => inv.userId === filters.employeeId
        );
    }

    // Filter by customer
    if (filters.customerId) {
        filteredInvoices = filteredInvoices.filter(
            (inv) => inv.customerId === filters.customerId
        );
    }

    // Sort by date (newest first)
    filteredInvoices.sort(
        (a, b) => new Date(b.createdAt).getTime() - new Date(a.createdAt).getTime()
    );

    // Define columns based on detail level
    const columns: ReportColumn[] =
        filters.detailLevel === 'detailed'
            ? [
                { key: 'invoiceNumber', label: 'رقم الفاتورة', align: 'center' },
                { key: 'date', label: 'التاريخ', format: 'datetime' },
                { key: 'customerName', label: 'العميل' },
                { key: 'employeeName', label: 'الموظف' },
                { key: 'itemsCount', label: 'الأصناف', align: 'center', format: 'number' },
                { key: 'subtotal', label: 'المبلغ قبل الضريبة', format: 'currency' },
                { key: 'tax', label: 'الضريبة', format: 'currency' },
                { key: 'discount', label: 'الخصم', format: 'currency' },
                { key: 'total', label: 'الإجمالي', format: 'currency' },
                { key: 'paymentType', label: 'طريقة الدفع' },
            ]
            : [
                { key: 'date', label: 'التاريخ' },
                { key: 'invoiceCount', label: 'عدد الفواتير', align: 'center', format: 'number' },
                { key: 'totalSales', label: 'إجمالي المبيعات', format: 'currency' },
                { key: 'totalTax', label: 'إجمالي الضريبة', format: 'currency' },
                { key: 'totalDiscount', label: 'إجمالي الخصم', format: 'currency' },
            ];

    // Generate rows
    let rows: ReportRow[] = [];

    if (filters.detailLevel === 'detailed') {
        rows = filteredInvoices.map((inv) => {
            const customer = customers.find((c) => c.id === inv.customerId);
            const employee = employees.find((e) => e.id === inv.userId);

            return {
                invoiceNumber: inv.id.slice(0, 8),
                date: inv.createdAt,
                customerName: inv.customerName || customer?.name || 'عميل نقدي',
                employeeName: inv.userName || employee?.name || '-',
                itemsCount: inv.items?.length || 0,
                subtotal: inv.subtotal || inv.total,
                tax: inv.tax || 0,
                discount: inv.discount || 0,
                total: inv.total,
                paymentType: inv.paymentType === 'cash' ? 'نقدي' : inv.paymentType === 'credit' ? 'آجل' : 'متعدد',
            };
        });
    } else {
        // Summary by day
        const dailySales = new Map<string, { count: number; total: number; tax: number; discount: number }>();

        filteredInvoices.forEach((inv) => {
            const date = new Date(inv.createdAt).toISOString().split('T')[0];
            const existing = dailySales.get(date) || { count: 0, total: 0, tax: 0, discount: 0 };
            dailySales.set(date, {
                count: existing.count + 1,
                total: existing.total + inv.total,
                tax: existing.tax + (inv.tax || 0),
                discount: existing.discount + (inv.discount || 0),
            });
        });

        rows = Array.from(dailySales.entries())
            .sort((a, b) => b[0].localeCompare(a[0]))
            .map(([date, data]) => ({
                date: new Date(date).toLocaleDateString('ar-EG'),
                invoiceCount: data.count,
                totalSales: data.total,
                totalTax: data.tax,
                totalDiscount: data.discount,
            }));
    }

    // Calculate summaries
    const totalSales = filteredInvoices.reduce((sum, inv) => sum + inv.total, 0);
    const totalTax = filteredInvoices.reduce((sum, inv) => sum + (inv.tax || 0), 0);
    const totalDiscount = filteredInvoices.reduce((sum, inv) => sum + (inv.discount || 0), 0);
    const totalCash = filteredInvoices
        .filter((inv) => inv.paymentType === 'cash')
        .reduce((sum, inv) => sum + inv.total, 0);
    const totalCredit = filteredInvoices
        .filter((inv) => inv.paymentType === 'credit')
        .reduce((sum, inv) => sum + inv.total, 0);

    // Fetch returns data
    const allReturns = await db.getAll<any>('salesReturns');
    const filteredReturns = allReturns.filter((ret) => {
        const retDate = new Date(ret.createdAt);
        return retDate >= startDate && retDate <= endDate;
    });
    const totalReturns = filteredReturns.reduce((sum, ret) => sum + (ret.total || 0), 0);

    // Calculate payment method breakdown using paymentMethodAmounts
    const paymentMethods = await db.getAll<any>('paymentMethods');
    const paymentMethodTotals: Record<string, { name: string; total: number }> = {};

    filteredInvoices.forEach((inv) => {
        if (inv.paymentMethodAmounts && typeof inv.paymentMethodAmounts === 'object') {
            Object.entries(inv.paymentMethodAmounts).forEach(([methodId, amount]) => {
                if (typeof amount === 'number' && amount > 0) {
                    const method = paymentMethods.find((pm: any) => pm.id === methodId);
                    const methodName = method?.name || methodId;
                    if (paymentMethodTotals[methodId]) {
                        paymentMethodTotals[methodId].total += amount;
                    } else {
                        paymentMethodTotals[methodId] = { name: methodName, total: amount };
                    }
                }
            });
        } else if (inv.paymentType === 'cash') {
            const cashMethod = paymentMethods.find((pm: any) => pm.type === 'cash');
            const methodId = cashMethod?.id || 'cash';
            const methodName = cashMethod?.name || 'نقدي';
            if (paymentMethodTotals[methodId]) {
                paymentMethodTotals[methodId].total += inv.total;
            } else {
                paymentMethodTotals[methodId] = { name: methodName, total: inv.total };
            }
        }
    });

    const summaries: ReportSummary[] = [
        { label: 'عدد الفواتير', value: filteredInvoices.length, format: 'number' },
        { label: 'إجمالي المبيعات', value: totalSales, format: 'currency' },
        { label: 'إجمالي الضريبة', value: totalTax, format: 'currency' },
        { label: 'إجمالي الخصومات', value: totalDiscount, format: 'currency' },
        { label: 'إجمالي المرتجعات', value: totalReturns, format: 'currency' },
        { label: 'مبيعات نقدية', value: totalCash, format: 'currency' },
        { label: 'مبيعات آجلة', value: totalCredit, format: 'currency' },
    ];

    // Add payment method breakdown
    Object.values(paymentMethodTotals).forEach(({ name, total }) => {
        if (total > 0 && name !== 'نقدي') {
            summaries.push({ label: `مبيعات ${name}`, value: total, format: 'currency' });
        }
    });

    summaries.push(
        { label: 'صافي المبيعات', value: totalSales - totalDiscount - totalReturns, format: 'currency', highlight: true },
    );

    return {
        title: 'تقرير المبيعات',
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
