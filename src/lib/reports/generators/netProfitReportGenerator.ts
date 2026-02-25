/**
 * Net Profit Report Generator - مولد تقرير صافي الأرباح
 */

import { ReportData, ReportFilters, ReportColumn, ReportRow, ReportSummary } from '../types';
import { db, Invoice, SalesReturn, Expense, Product } from '@/shared/lib/indexedDB';

export async function generateNetProfitReport(
    filters: ReportFilters,
    currency: string = 'EGP'
): Promise<ReportData> {
    // Load data
    const [invoices, salesReturns, expenses, products] = await Promise.all([
        db.getAll<Invoice>('invoices'),
        db.getAll<SalesReturn>('salesReturns'),
        db.getAll<Expense>('expenses'),
        db.getAll<Product>('products'),
    ]);

    // Filter by date range
    const startDate = new Date(filters.startDate);
    const endDate = new Date(filters.endDate);
    endDate.setHours(23, 59, 59, 999);

    const filterByDate = (date: string) => {
        const d = new Date(date);
        return d >= startDate && d <= endDate;
    };

    const filteredInvoices = invoices.filter((inv) => filterByDate(inv.createdAt));
    const filteredReturns = salesReturns.filter((r) => filterByDate(r.createdAt));
    const filteredExpenses = expenses.filter((e) => filterByDate(e.createdAt));

    // Calculate totals
    const totalSales = filteredInvoices.reduce((sum, inv) => sum + inv.total, 0);
    const totalReturns = filteredReturns.reduce((sum, r) => sum + r.total, 0);
    const totalExpenses = filteredExpenses.reduce((sum, e) => sum + e.amount, 0);
    const totalDiscounts = filteredInvoices.reduce((sum, inv) => sum + (inv.discount || 0), 0);
    const totalTax = filteredInvoices.reduce((sum, inv) => sum + (inv.tax || 0), 0);

    // Calculate cost of goods sold (COGS)
    let totalCost = 0;
    filteredInvoices.forEach((inv) => {
        inv.items.forEach((item) => {
            const product = products.find((p) => p.id === item.productId);
            const cost = product?.costPrice || 0;
            totalCost += cost * item.quantity;
        });
    });

    // Calculate profits
    const netSales = totalSales - totalReturns - totalDiscounts;
    const grossProfit = netSales - totalCost;
    const netProfit = grossProfit - totalExpenses;
    const profitMargin = netSales > 0 ? (netProfit / netSales) * 100 : 0;

    // Define columns for daily breakdown
    const columns: ReportColumn[] =
        filters.detailLevel === 'detailed'
            ? [
                { key: 'date', label: 'التاريخ' },
                { key: 'sales', label: 'المبيعات', format: 'currency' },
                { key: 'returns', label: 'المرتجعات', format: 'currency' },
                { key: 'cost', label: 'تكلفة المبيعات', format: 'currency' },
                { key: 'expenses', label: 'المصروفات', format: 'currency' },
                { key: 'grossProfit', label: 'الربح الإجمالي', format: 'currency' },
                { key: 'netProfit', label: 'صافي الربح', format: 'currency' },
            ]
            : [
                { key: 'category', label: 'البند' },
                { key: 'amount', label: 'المبلغ', format: 'currency' },
                { key: 'percentage', label: 'النسبة', align: 'center', format: 'percentage' },
            ];

    // Generate rows
    let rows: ReportRow[] = [];

    if (filters.detailLevel === 'detailed') {
        // Daily breakdown
        const dailyData = new Map<string, {
            sales: number;
            returns: number;
            cost: number;
            expenses: number;
        }>();

        // Initialize dates
        for (let d = new Date(startDate); d <= endDate; d.setDate(d.getDate() + 1)) {
            const dateStr = d.toISOString().split('T')[0];
            dailyData.set(dateStr, { sales: 0, returns: 0, cost: 0, expenses: 0 });
        }

        // Aggregate invoices
        filteredInvoices.forEach((inv) => {
            const dateStr = inv.createdAt.split('T')[0];
            const data = dailyData.get(dateStr);
            if (data) {
                data.sales += inv.total;
                inv.items.forEach((item) => {
                    const product = products.find((p) => p.id === item.productId);
                    data.cost += (product?.costPrice || 0) * item.quantity;
                });
            }
        });

        // Aggregate returns
        filteredReturns.forEach((r) => {
            const dateStr = r.createdAt.split('T')[0];
            const data = dailyData.get(dateStr);
            if (data) data.returns += r.total;
        });

        // Aggregate expenses
        filteredExpenses.forEach((e) => {
            const dateStr = e.createdAt.split('T')[0];
            const data = dailyData.get(dateStr);
            if (data) data.expenses += e.amount;
        });

        rows = Array.from(dailyData.entries())
            .sort((a, b) => b[0].localeCompare(a[0]))
            .filter(([, data]) => data.sales > 0 || data.returns > 0 || data.expenses > 0)
            .map(([date, data]) => {
                const gross = (data.sales - data.returns) - data.cost;
                const net = gross - data.expenses;
                return {
                    date: new Date(date).toLocaleDateString('ar-EG'),
                    sales: data.sales,
                    returns: data.returns,
                    cost: data.cost,
                    expenses: data.expenses,
                    grossProfit: gross,
                    netProfit: net,
                };
            });
    } else {
        // Summary breakdown
        rows = [
            { category: 'إجمالي المبيعات', amount: totalSales, percentage: 100 },
            { category: '(-) المرتجعات', amount: totalReturns, percentage: totalSales > 0 ? (totalReturns / totalSales) * 100 : 0 },
            { category: '(-) الخصومات', amount: totalDiscounts, percentage: totalSales > 0 ? (totalDiscounts / totalSales) * 100 : 0 },
            { category: '= صافي المبيعات', amount: netSales, percentage: totalSales > 0 ? (netSales / totalSales) * 100 : 0 },
            { category: '(-) تكلفة المبيعات', amount: totalCost, percentage: netSales > 0 ? (totalCost / netSales) * 100 : 0 },
            { category: '= الربح الإجمالي', amount: grossProfit, percentage: netSales > 0 ? (grossProfit / netSales) * 100 : 0 },
            { category: '(-) المصروفات التشغيلية', amount: totalExpenses, percentage: netSales > 0 ? (totalExpenses / netSales) * 100 : 0 },
            { category: '= صافي الربح', amount: netProfit, percentage: netSales > 0 ? (netProfit / netSales) * 100 : 0 },
        ];
    }

    // Calculate summaries
    const summaries: ReportSummary[] = [
        { label: 'إجمالي المبيعات', value: totalSales, format: 'currency' },
        { label: 'إجمالي المرتجعات', value: totalReturns, format: 'currency' },
        { label: 'صافي المبيعات', value: netSales, format: 'currency' },
        { label: 'تكلفة المبيعات', value: totalCost, format: 'currency' },
        { label: 'الربح الإجمالي', value: grossProfit, format: 'currency' },
        { label: 'إجمالي المصروفات', value: totalExpenses, format: 'currency' },
        { label: 'صافي الربح', value: netProfit, format: 'currency', highlight: true },
        { label: 'هامش الربح', value: profitMargin, format: 'percentage' },
    ];

    return {
        title: 'تقرير صافي الأرباح',
        subtitle: filters.detailLevel === 'detailed' ? 'تقرير يومي مفصل' : 'ملخص الأرباح والخسائر',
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
