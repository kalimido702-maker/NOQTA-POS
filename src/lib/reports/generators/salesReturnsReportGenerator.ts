/**
 * Sales Returns Report Generator - مولد تقرير مرتجع المبيعات
 */

import { ReportData, ReportFilters, ReportColumn, ReportRow, ReportSummary } from '../types';
import { db, SalesReturn, Customer, Employee } from '@/shared/lib/indexedDB';

export async function generateSalesReturnsReport(
    filters: ReportFilters,
    currency: string = 'EGP'
): Promise<ReportData> {
    // Load data
    const [salesReturns, customers, employees] = await Promise.all([
        db.getAll<SalesReturn>('salesReturns'),
        db.getAll<Customer>('customers'),
        db.getAll<Employee>('employees'),
    ]);

    // Filter by date range
    const startDate = new Date(filters.startDate);
    const endDate = new Date(filters.endDate);
    endDate.setHours(23, 59, 59, 999);

    let filteredReturns = salesReturns.filter((r) => {
        const rDate = new Date(r.createdAt);
        return rDate >= startDate && rDate <= endDate;
    });

    // Filter by employee
    if (filters.employeeId) {
        filteredReturns = filteredReturns.filter(
            (r) => r.userId === filters.employeeId
        );
    }

    // Sort by date (newest first)
    filteredReturns.sort(
        (a, b) => new Date(b.createdAt).getTime() - new Date(a.createdAt).getTime()
    );

    // Define columns
    const columns: ReportColumn[] = [
        { key: 'returnNumber', label: 'رقم المرتجع', align: 'center' },
        { key: 'date', label: 'التاريخ', format: 'datetime' },
        { key: 'originalInvoice', label: 'رقم الفاتورة الأصلية', align: 'center' },
        { key: 'customerName', label: 'العميل' },
        { key: 'employeeName', label: 'الموظف' },
        { key: 'reason', label: 'سبب المرتجع' },
        { key: 'itemsCount', label: 'الأصناف', align: 'center', format: 'number' },
        { key: 'total', label: 'الإجمالي', format: 'currency' },
    ];

    // Generate rows
    const rows: ReportRow[] = filteredReturns.map((r) => {
        const customer = customers.find((c) => c.id === r.customerId);
        const employee = employees.find((e) => e.id === r.userId);

        return {
            returnNumber: r.returnNumber || r.id.slice(0, 8),
            date: r.createdAt,
            originalInvoice: r.originalInvoiceNumber || r.invoiceId?.slice(0, 8) || '-',
            customerName: r.customerName || customer?.name || 'عميل نقدي',
            employeeName: r.userName || employee?.name || '-',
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
        title: 'تقرير مرتجع المبيعات',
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
