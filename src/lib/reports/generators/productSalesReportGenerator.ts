/**
 * Product Sales Report Generator - مولد تقرير مبيعات الأصناف
 */

import { ReportData, ReportFilters, ReportColumn, ReportRow, ReportSummary } from '../types';
import { db, Invoice, Product, ProductCategory } from '@/shared/lib/indexedDB';

export async function generateProductSalesReport(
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

    let filteredInvoices = invoices.filter((inv) => {
        const invDate = new Date(inv.createdAt);
        return invDate >= startDate && invDate <= endDate;
    });

    // Filter by category if specified
    if (filters.categoryId) {
        const category = categories.find((c) => c.id === filters.categoryId);
        if (category) {
            filteredInvoices = filteredInvoices.map((inv) => ({
                ...inv,
                items: inv.items.filter((item) => {
                    const product = products.find((p) => p.id === item.productId);
                    return product?.category === category.name;
                }),
            })).filter((inv) => inv.items.length > 0);
        }
    }

    // Group sales by product
    const productSales = new Map<string, {
        name: string;
        category: string;
        quantity: number;
        total: number;
        avgPrice: number;
        cost: number;
        profit: number;
    }>();

    filteredInvoices.forEach((inv) => {
        inv.items.forEach((item) => {
            const product = products.find((p) => p.id === item.productId);
            const existing = productSales.get(item.productId) || {
                name: item.productName,
                category: product?.category || 'غير مصنف',
                quantity: 0,
                total: 0,
                avgPrice: 0,
                cost: product?.costPrice || 0,
                profit: 0,
            };

            const newQuantity = existing.quantity + item.quantity;
            const newTotal = existing.total + item.total;
            const itemCost = (product?.costPrice || 0) * item.quantity;

            productSales.set(item.productId, {
                name: item.productName,
                category: existing.category,
                quantity: newQuantity,
                total: newTotal,
                avgPrice: newTotal / newQuantity,
                cost: existing.cost,
                profit: existing.profit + (item.total - itemCost),
            });
        });
    });

    // Define columns based on detail level
    const columns: ReportColumn[] =
        filters.detailLevel === 'detailed'
            ? [
                { key: 'productName', label: 'الصنف' },
                { key: 'category', label: 'الفئة' },
                { key: 'quantity', label: 'الكمية المباعة', align: 'center', format: 'number' },
                { key: 'avgPrice', label: 'متوسط السعر', format: 'currency' },
                { key: 'total', label: 'إجمالي المبيعات', format: 'currency' },
                { key: 'profit', label: 'الربح', format: 'currency' },
                { key: 'percentage', label: 'النسبة', align: 'center', format: 'percentage' },
            ]
            : [
                { key: 'productName', label: 'الصنف' },
                { key: 'quantity', label: 'الكمية', align: 'center', format: 'number' },
                { key: 'total', label: 'الإجمالي', format: 'currency' },
            ];

    // Calculate total for percentage
    const grandTotal = Array.from(productSales.values()).reduce((sum, p) => sum + p.total, 0);

    // Generate rows sorted by total (highest first)
    const rows: ReportRow[] = Array.from(productSales.entries())
        .sort((a, b) => b[1].total - a[1].total)
        .map(([id, data]) => ({
            productName: data.name,
            category: data.category,
            quantity: data.quantity,
            avgPrice: data.avgPrice,
            total: data.total,
            profit: data.profit,
            percentage: grandTotal > 0 ? (data.total / grandTotal) * 100 : 0,
        }));

    // Calculate summaries
    const totalQuantity = Array.from(productSales.values()).reduce((sum, p) => sum + p.quantity, 0);
    const totalProfit = Array.from(productSales.values()).reduce((sum, p) => sum + p.profit, 0);

    const summaries: ReportSummary[] = [
        { label: 'عدد الأصناف المباعة', value: productSales.size, format: 'number' },
        { label: 'إجمالي الكميات', value: totalQuantity, format: 'number' },
        { label: 'إجمالي المبيعات', value: grandTotal, format: 'currency' },
        { label: 'إجمالي الأرباح', value: totalProfit, format: 'currency', highlight: true },
    ];

    return {
        title: 'تقرير مبيعات الأصناف',
        subtitle: filters.detailLevel === 'detailed' ? 'تقرير مفصل' : 'تقرير مجمع',
        generatedAt: new Date().toISOString(),
        period: {
            from: filters.startDate,
            to: filters.endDate,
        },
        columns,
        rows,
        summaries,
        totalRecords: productSales.size,
        filters,
    };
}
