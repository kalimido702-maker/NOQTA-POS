/**
 * Purchase Returns Report Generator - مولد تقرير مرتجع المشتريات
 */

import { ReportData, ReportFilters, ReportColumn, ReportRow, ReportSummary } from '../types';
import { db } from '@/shared/lib/indexedDB';

interface PurchaseReturn {
    id: string;
    returnNumber?: string;
    purchaseId?: string;
    originalPurchaseNumber?: string;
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
    reason?: string;
    total: number;
    createdAt: string;
}

interface Supplier {
    id: string;
    name: string;
}

export async function generatePurchaseReturnsReport(
    filters: ReportFilters,
    currency: string = 'EGP'
): Promise<ReportData> {
    // Load data
    const [purchaseReturns, suppliers] = await Promise.all([
        db.getAll<PurchaseReturn>('purchaseReturns'),
        db.getAll<Supplier>('suppliers'),
    ]);

    // Filter by date range
    const startDate = new Date(filters.startDate);
    const endDate = new Date(filters.endDate);
    endDate.setHours(23, 59, 59, 999);

    let filteredReturns = purchaseReturns.filter((r) => {
        const rDate = new Date(r.createdAt);
        return rDate >= startDate && rDate <= endDate;
    });

    // Sort by date (newest first)
    filteredReturns.sort(
        (a, b) => new Date(b.createdAt).getTime() - new Date(a.createdAt).getTime()
    );

    // Define columns
    const columns: ReportColumn[] = [
        { key: 'returnNumber', label: 'رقم المرتجع', align: 'center' },
        { key: 'date', label: 'التاريخ', format: 'datetime' },
        { key: 'originalPurchase', label: 'رقم فاتورة المشتريات', align: 'center' },
        { key: 'supplierName', label: 'المورد' },
        { key: 'employeeName', label: 'الموظف' },
        { key: 'reason', label: 'سبب المرتجع' },
        { key: 'itemsCount', label: 'الأصناف', align: 'center', format: 'number' },
        { key: 'total', label: 'الإجمالي', format: 'currency' },
    ];

    // Generate rows
    const rows: ReportRow[] = filteredReturns.map((r) => {
        const supplier = suppliers.find((s) => s.id === r.supplierId);

        return {
            returnNumber: r.returnNumber || r.id.slice(0, 8),
            date: r.createdAt,
            originalPurchase: r.originalPurchaseNumber || r.purchaseId?.slice(0, 8) || '-',
            supplierName: r.supplierName || supplier?.name || '-',
            employeeName: r.userName || '-',
            reason: r.reason || '-',
            itemsCount: r.items?.length || 0,
            total: r.total,
        };
    });

    // Calculate summaries
    const totalReturns = filteredReturns.reduce((sum, r) => sum + r.total, 0);
    const totalItems = filteredReturns.reduce((sum, r) => sum + (r.items?.length || 0), 0);

    const summaries: ReportSummary[] = [
        { label: 'عدد عمليات المرتجع', value: filteredReturns.length, format: 'number' },
        { label: 'إجمالي الأصناف المرتجعة', value: totalItems, format: 'number' },
        { label: 'إجمالي قيمة المرتجعات', value: totalReturns, format: 'currency', highlight: true },
    ];

    return {
        title: 'تقرير مرتجع المشتريات',
        generatedAt: new Date().toISOString(),
        period: {
            from: filters.startDate,
            to: filters.endDate,
        },
        columns,
        rows,
        summaries,
        totalRecords: filteredReturns.length,
        filters,
    };
}
