/**
 * Purchases Report Generator - مولد تقرير المشتريات
 */

import { ReportData, ReportFilters, ReportColumn, ReportRow, ReportSummary } from '../types';
import { db } from '@/shared/lib/indexedDB';

interface Purchase {
    id: string;
    purchaseNumber?: string;
    supplierId?: string;
    supplierName?: string;
    userId?: string;
    userName?: string;
    items: Array<{
        productId: string;
        productName: string;
        quantity: number;
        price: number;
        total: number;
    }>;
    subtotal: number;
    tax?: number;
    discount?: number;
    total: number;
    paymentType: string;
    createdAt: string;
}

interface Supplier {
    id: string;
    name: string;
}

export async function generatePurchasesReport(
    filters: ReportFilters,
    currency: string = 'EGP'
): Promise<ReportData> {
    // Load data
    const [purchases, suppliers] = await Promise.all([
        db.getAll<Purchase>('purchases'),
        db.getAll<Supplier>('suppliers'),
    ]);

    // Filter by date range
    const startDate = new Date(filters.startDate);
    const endDate = new Date(filters.endDate);
    endDate.setHours(23, 59, 59, 999);

    let filteredPurchases = purchases.filter((p) => {
        const pDate = new Date(p.createdAt);
        return pDate >= startDate && pDate <= endDate;
    });

    // Sort by date (newest first)
    filteredPurchases.sort(
        (a, b) => new Date(b.createdAt).getTime() - new Date(a.createdAt).getTime()
    );

    // Define columns
    const columns: ReportColumn[] =
        filters.detailLevel === 'detailed'
            ? [
                { key: 'purchaseNumber', label: 'رقم الفاتورة', align: 'center' },
                { key: 'date', label: 'التاريخ', format: 'datetime' },
                { key: 'supplierName', label: 'المورد' },
                { key: 'employeeName', label: 'الموظف' },
                { key: 'itemsCount', label: 'الأصناف', align: 'center', format: 'number' },
                { key: 'total', label: 'الإجمالي', format: 'currency' },
                { key: 'paymentType', label: 'طريقة الدفع' },
            ]
            : [
                { key: 'date', label: 'التاريخ' },
                { key: 'purchaseCount', label: 'عدد الفواتير', align: 'center', format: 'number' },
                { key: 'totalPurchases', label: 'إجمالي المشتريات', format: 'currency' },
            ];

    // Generate rows
    let rows: ReportRow[] = [];

    if (filters.detailLevel === 'detailed') {
        rows = filteredPurchases.map((p) => {
            const supplier = suppliers.find((s) => s.id === p.supplierId);
            return {
                purchaseNumber: p.purchaseNumber || p.id.slice(0, 8),
                date: p.createdAt,
                supplierName: p.supplierName || supplier?.name || '-',
                employeeName: p.userName || '-',
                itemsCount: p.items?.length || 0,
                total: p.total,
                paymentType: p.paymentType === 'cash' ? 'نقدي' : 'آجل',
            };
        });
    } else {
        // Summary by day
        const dailyPurchases = new Map<string, { count: number; total: number }>();

        filteredPurchases.forEach((p) => {
            const date = new Date(p.createdAt).toISOString().split('T')[0];
            const existing = dailyPurchases.get(date) || { count: 0, total: 0 };
            dailyPurchases.set(date, {
                count: existing.count + 1,
                total: existing.total + p.total,
            });
        });

        rows = Array.from(dailyPurchases.entries())
            .sort((a, b) => b[0].localeCompare(a[0]))
            .map(([date, data]) => ({
                date: new Date(date).toLocaleDateString('ar-EG'),
                purchaseCount: data.count,
                totalPurchases: data.total,
            }));
    }

    // Calculate summaries
    const totalPurchases = filteredPurchases.reduce((sum, p) => sum + p.total, 0);
    const totalCash = filteredPurchases
        .filter((p) => p.paymentType === 'cash')
        .reduce((sum, p) => sum + p.total, 0);
    const totalCredit = filteredPurchases
        .filter((p) => p.paymentType !== 'cash')
        .reduce((sum, p) => sum + p.total, 0);

    const summaries: ReportSummary[] = [
        { label: 'عدد فواتير المشتريات', value: filteredPurchases.length, format: 'number' },
        { label: 'إجمالي المشتريات', value: totalPurchases, format: 'currency', highlight: true },
        { label: 'مشتريات نقدية', value: totalCash, format: 'currency' },
        { label: 'مشتريات آجلة', value: totalCredit, format: 'currency' },
    ];

    return {
        title: 'تقرير المشتريات',
        subtitle: filters.detailLevel === 'detailed' ? 'تقرير مفصل' : 'تقرير مجمع',
        generatedAt: new Date().toISOString(),
        period: {
            from: filters.startDate,
            to: filters.endDate,
        },
        columns,
        rows,
        summaries,
        totalRecords: filteredPurchases.length,
        filters,
    };
}
