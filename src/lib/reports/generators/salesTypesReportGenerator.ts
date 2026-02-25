/**
 * Sales Types Report Generator - مولد تقرير أنواع البيع
 */

import { ReportData, ReportFilters, ReportColumn, ReportRow, ReportSummary } from '../types';
import { db, Invoice, PaymentMethod } from '@/shared/lib/indexedDB';

export async function generateSalesTypesReport(
    filters: ReportFilters,
    currency: string = 'EGP'
): Promise<ReportData> {
    // Load data
    const [invoices, paymentMethods] = await Promise.all([
        db.getAll<Invoice>('invoices'),
        db.getAll<PaymentMethod>('paymentMethods'),
    ]);

    // Filter by date range
    const startDate = new Date(filters.startDate);
    const endDate = new Date(filters.endDate);
    endDate.setHours(23, 59, 59, 999);

    const filteredInvoices = invoices.filter((inv) => {
        const invDate = new Date(inv.createdAt);
        return invDate >= startDate && invDate <= endDate;
    });

    // Group by payment method
    const methodSales = new Map<string, {
        name: string;
        type: string;
        count: number;
        total: number;
    }>();

    // Initialize with all payment methods
    paymentMethods.forEach((pm) => {
        methodSales.set(pm.id, {
            name: pm.name,
            type: pm.type === 'cash' ? 'نقدي' : pm.type === 'visa' ? 'بطاقة' : pm.type === 'wallet' ? 'محفظة' : 'آخر',
            count: 0,
            total: 0,
        });
    });

    // Calculate sales by payment method
    filteredInvoices.forEach((inv) => {
        if (inv.paymentMethodAmounts && Object.keys(inv.paymentMethodAmounts).length > 0) {
            // Multiple payment methods used
            Object.entries(inv.paymentMethodAmounts).forEach(([methodId, amount]) => {
                const existing = methodSales.get(methodId);
                if (existing) {
                    methodSales.set(methodId, {
                        ...existing,
                        count: existing.count + 1,
                        total: existing.total + (typeof amount === 'number' ? amount : parseFloat(String(amount)) || 0),
                    });
                }
            });
        } else {
            // Single payment method (legacy)
            const cashMethod = paymentMethods.find((pm) => pm.type === 'cash');
            if (cashMethod && inv.paymentType === 'cash') {
                const existing = methodSales.get(cashMethod.id);
                if (existing) {
                    methodSales.set(cashMethod.id, {
                        ...existing,
                        count: existing.count + 1,
                        total: existing.total + inv.total,
                    });
                }
            }
        }
    });

    // Define columns
    const columns: ReportColumn[] = [
        { key: 'paymentMethod', label: 'طريقة الدفع' },
        { key: 'type', label: 'النوع', align: 'center' },
        { key: 'count', label: 'عدد العمليات', align: 'center', format: 'number' },
        { key: 'total', label: 'الإجمالي', format: 'currency' },
        { key: 'percentage', label: 'النسبة', align: 'center', format: 'percentage' },
    ];

    // Calculate grand total
    const grandTotal = Array.from(methodSales.values()).reduce((sum, m) => sum + m.total, 0);

    // Generate rows (only methods with sales)
    const rows: ReportRow[] = Array.from(methodSales.entries())
        .filter(([, data]) => data.total > 0)
        .sort((a, b) => b[1].total - a[1].total)
        .map(([id, data]) => ({
            paymentMethod: data.name,
            type: data.type,
            count: data.count,
            total: data.total,
            percentage: grandTotal > 0 ? (data.total / grandTotal) * 100 : 0,
        }));

    // Calculate summaries
    const totalTransactions = Array.from(methodSales.values()).reduce((sum, m) => sum + m.count, 0);
    const cashSales = Array.from(methodSales.values())
        .filter((m) => m.type === 'نقدي')
        .reduce((sum, m) => sum + m.total, 0);
    const cardSales = Array.from(methodSales.values())
        .filter((m) => m.type === 'بطاقة')
        .reduce((sum, m) => sum + m.total, 0);

    const summaries: ReportSummary[] = [
        { label: 'إجمالي العمليات', value: totalTransactions, format: 'number' },
        { label: 'عدد طرق الدفع المستخدمة', value: rows.length, format: 'number' },
        { label: 'إجمالي النقدي', value: cashSales, format: 'currency' },
        { label: 'إجمالي البطاقات', value: cardSales, format: 'currency' },
        { label: 'إجمالي المبيعات', value: grandTotal, format: 'currency', highlight: true },
    ];

    return {
        title: 'تقرير أنواع البيع',
        subtitle: 'المبيعات حسب طريقة الدفع',
        generatedAt: new Date().toISOString(),
        period: {
            from: filters.startDate,
            to: filters.endDate,
        },
        columns,
        rows,
        summaries,
        totalRecords: rows.length,
        filters,
    };
}
