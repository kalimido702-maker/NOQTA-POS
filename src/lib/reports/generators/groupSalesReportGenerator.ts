/**
 * Group Sales Report Generator - مولد تقرير مبيعات المجموعات/الفئات
 */

import { ReportData, ReportFilters, ReportColumn, ReportRow, ReportSummary } from '../types';
import { db, Invoice, Product, ProductCategory } from '@/shared/lib/indexedDB';

export async function generateGroupSalesReport(
    filters: ReportFilters,
    currency: string = 'EGP'
): Promise<ReportData> {
    // Load data
    const [invoices, products, categories] = await Promise.all([
        db.getAll<Invoice>('invoices'),
        db.getAll<Product>('products'),
        db.getAll<ProductCategory>('productCategories'),
    ]);

    // Filter by date range
    const startDate = new Date(filters.startDate);
    const endDate = new Date(filters.endDate);
    endDate.setHours(23, 59, 59, 999);

    const filteredInvoices = invoices.filter((inv) => {
        const invDate = new Date(inv.createdAt);
        return invDate >= startDate && invDate <= endDate;
    });

    // Group sales by category
    const categorySales = new Map<string, {
        name: string;
        quantity: number;
        total: number;
        itemCount: number;
    }>();

    filteredInvoices.forEach((inv) => {
        inv.items.forEach((item) => {
            const product = products.find((p) => p.id === item.productId);
            const category = categories.find((c) => c.name === product?.category);
            const categoryId = category?.id || 'uncategorized';
            const categoryName = category?.name || product?.category || 'غير مصنف';

            const existing = categorySales.get(categoryId) || {
                name: categoryName,
                quantity: 0,
                total: 0,
                itemCount: 0,
            };

            categorySales.set(categoryId, {
                name: categoryName,
                quantity: existing.quantity + item.quantity,
                total: existing.total + item.total,
                itemCount: existing.itemCount + 1,
            });
        });
    });

    // Define columns
    const columns: ReportColumn[] = [
        { key: 'categoryName', label: 'المجموعة/الفئة' },
        { key: 'itemCount', label: 'عدد العمليات', align: 'center', format: 'number' },
        { key: 'quantity', label: 'الكمية المباعة', align: 'center', format: 'number' },
        { key: 'total', label: 'إجمالي المبيعات', format: 'currency' },
        { key: 'percentage', label: 'النسبة', align: 'center', format: 'percentage' },
    ];

    // Calculate total for percentage
    const grandTotal = Array.from(categorySales.values()).reduce((sum, cat) => sum + cat.total, 0);

    // Generate rows sorted by total (highest first)
    const rows: ReportRow[] = Array.from(categorySales.entries())
        .sort((a, b) => b[1].total - a[1].total)
        .map(([id, data]) => ({
            categoryName: data.name,
            itemCount: data.itemCount,
            quantity: data.quantity,
            total: data.total,
            percentage: grandTotal > 0 ? (data.total / grandTotal) * 100 : 0,
        }));

    // Calculate summaries
    const totalQuantity = Array.from(categorySales.values()).reduce((sum, cat) => sum + cat.quantity, 0);

    const summaries: ReportSummary[] = [
        { label: 'عدد الفئات', value: categorySales.size, format: 'number' },
        { label: 'إجمالي الكميات المباعة', value: totalQuantity, format: 'number' },
        { label: 'إجمالي المبيعات', value: grandTotal, format: 'currency', highlight: true },
    ];

    return {
        title: 'تقرير مبيعات المجموعات',
        subtitle: 'المبيعات حسب الفئات',
        generatedAt: new Date().toISOString(),
        period: {
            from: filters.startDate,
            to: filters.endDate,
        },
        columns,
        rows,
        summaries,
        totalRecords: categorySales.size,
        filters,
    };
}
