/**
 * Inventory Report Generator - مولد تقرير الجرد
 */

import { ReportData, ReportFilters, ReportColumn, ReportRow, ReportSummary } from '../types';
import { db, Product, ProductCategory } from '@/shared/lib/indexedDB';

export async function generateInventoryReport(
    filters: ReportFilters,
    currency: string = 'EGP'
): Promise<ReportData> {
    // Load data
    const [products, categories, productStocks] = await Promise.all([
        db.getAll<Product>('products'),
        db.getAll<ProductCategory>('productCategories'),
        db.getAll<any>('productStock').catch(() => [] as any[]),
    ]);

    // Build aggregate stock map from productStock table (warehouse-level)
    const aggregateStockMap = new Map<string, number>();
    if (productStocks && productStocks.length > 0) {
        productStocks.forEach((ps: any) => {
            const current = aggregateStockMap.get(ps.productId) || 0;
            aggregateStockMap.set(ps.productId, current + (ps.quantity || 0));
        });
    }

    // Filter by category if specified
    let filteredProducts = products;
    if (filters.categoryId) {
        const category = categories.find((c) => c.id === filters.categoryId);
        if (category) {
            filteredProducts = products.filter((p) => p.category === category.name);
        }
    }

    // Sort by name
    filteredProducts.sort((a, b) => a.name.localeCompare(b.name, 'ar'));

    // Define columns based on detail level - optimized for A4 width
    const columns: ReportColumn[] =
        filters.detailLevel === 'detailed'
            ? [
                { key: 'name', label: 'اسم الصنف', width: '35%' },
                { key: 'category', label: 'الفئة', width: '15%' },
                { key: 'stock', label: 'الكمية', align: 'center', format: 'number', width: '10%' },
                { key: 'costPrice', label: 'التكلفة', format: 'currency', width: '15%' },
                { key: 'totalValue', label: 'الإجمالي', format: 'currency', width: '15%' },
                { key: 'status', label: 'الحالة', align: 'center', width: '10%' },
            ]
            : [
                { key: 'name', label: 'اسم الصنف', width: '40%' },
                { key: 'category', label: 'الفئة', width: '20%' },
                { key: 'stock', label: 'الكمية', align: 'center', format: 'number', width: '15%' },
                { key: 'totalValue', label: 'الإجمالي', format: 'currency', width: '15%' },
                { key: 'status', label: 'الحالة', align: 'center', width: '10%' },
            ];

    // Generate rows
    const rows: ReportRow[] = filteredProducts.map((product) => {
        // Use warehouse aggregate stock if available, otherwise product.stock
        const warehouseStock = aggregateStockMap.get(product.id);
        const stock = warehouseStock !== undefined ? warehouseStock : (product.stock || 0);
        const minStock = product.minStock || 0;
        const costPrice = product.costPrice || 0;
        const price = product.price || 0;
        const totalCost = stock * costPrice;
        const totalValue = stock * price;

        // Determine status
        let status = 'متوفر';
        if (stock <= 0) {
            status = 'نفذ';
        } else if (stock <= minStock) {
            status = 'تحت الحد الأدنى';
        }

        return {
            barcode: product.barcode || '-',
            name: product.nameAr || product.name || '-',
            category: product.category || 'غير مصنف',
            stock,
            minStock,
            costPrice,
            price,
            totalCost,
            totalValue,
            status,
        };
    });

    // Calculate summaries - use same aggregate stock logic
    const getProductStock = (p: Product) => {
        const ws = aggregateStockMap.get(p.id);
        return ws !== undefined ? ws : (p.stock || 0);
    };

    const totalProducts = filteredProducts.length;
    const totalStock = filteredProducts.reduce((sum, p) => sum + getProductStock(p), 0);
    const totalCostValue = filteredProducts.reduce((sum, p) => sum + getProductStock(p) * (p.costPrice || 0), 0);
    const totalSaleValue = filteredProducts.reduce((sum, p) => sum + getProductStock(p) * (p.price || 0), 0);
    const outOfStock = filteredProducts.filter((p) => getProductStock(p) <= 0).length;
    const lowStock = filteredProducts.filter((p) => {
        const stock = getProductStock(p);
        const minStock = p.minStock || 0;
        return stock > 0 && stock <= minStock;
    }).length;
    const inStock = totalProducts - outOfStock - lowStock;

    const summaries: ReportSummary[] = [
        { label: 'إجمالي الأصناف', value: totalProducts, format: 'number' },
        { label: 'إجمالي الكميات', value: totalStock, format: 'number' },
        { label: 'أصناف متوفرة', value: inStock, format: 'number' },
        { label: 'أصناف تحت الحد الأدنى', value: lowStock, format: 'number' },
        { label: 'أصناف نفذت', value: outOfStock, format: 'number' },
        { label: 'إجمالي التكلفة', value: totalCostValue, format: 'currency' },
        { label: 'إجمالي قيمة المخزون (بسعر البيع)', value: totalSaleValue, format: 'currency', highlight: true },
    ];

    return {
        title: 'تقرير الجرد',
        subtitle: filters.detailLevel === 'detailed' ? 'تقرير مفصل' : 'تقرير مجمع',
        generatedAt: new Date().toISOString(),
        period: {
            from: filters.startDate,
            to: filters.endDate,
        },
        columns,
        rows,
        summaries,
        totalRecords: filteredProducts.length,
        filters,
    };
}
