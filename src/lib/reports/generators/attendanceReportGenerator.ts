/**
 * Attendance Report Generator - مولد تقرير الحضور والانصراف
 */

import { ReportData, ReportFilters, ReportColumn, ReportRow, ReportSummary } from '../types';
import { db, Shift, Employee } from '@/shared/lib/indexedDB';

export async function generateAttendanceReport(
    filters: ReportFilters,
    currency: string = 'EGP'
): Promise<ReportData> {
    // Load data
    const [shifts, employees] = await Promise.all([
        db.getAll<Shift>('shifts'),
        db.getAll<Employee>('employees'),
    ]);

    // Filter by date range
    const startDate = new Date(filters.startDate);
    const endDate = new Date(filters.endDate);
    endDate.setHours(23, 59, 59, 999);

    let filteredShifts = shifts.filter((s) => {
        const sDate = new Date(s.startTime);
        return sDate >= startDate && sDate <= endDate;
    });

    // Filter by employee if specified
    if (filters.employeeId) {
        filteredShifts = filteredShifts.filter((s) => s.employeeId === filters.employeeId);
    }

    // Sort by date (newest first)
    filteredShifts.sort(
        (a, b) => new Date(b.startTime).getTime() - new Date(a.startTime).getTime()
    );

    // Define columns
    const columns: ReportColumn[] = [
        { key: 'date', label: 'التاريخ' },
        { key: 'employeeName', label: 'الموظف' },
        { key: 'startTime', label: 'وقت الحضور', align: 'center' },
        { key: 'endTime', label: 'وقت الانصراف', align: 'center' },
        { key: 'duration', label: 'مدة العمل', align: 'center' },
        { key: 'totalSales', label: 'مبيعات الشيفت', format: 'currency' },
        { key: 'status', label: 'الحالة', align: 'center' },
    ];

    // Generate rows
    const rows: ReportRow[] = filteredShifts.map((shift) => {
        const employee = employees.find((e) => e.id === shift.employeeId);
        const startTime = new Date(shift.startTime);
        const endTime = shift.endTime ? new Date(shift.endTime) : null;

        let duration = '-';
        if (endTime) {
            const diffMs = endTime.getTime() - startTime.getTime();
            const hours = Math.floor(diffMs / (1000 * 60 * 60));
            const minutes = Math.floor((diffMs % (1000 * 60 * 60)) / (1000 * 60));
            duration = `${hours} ساعة ${minutes} دقيقة`;
        }

        return {
            date: startTime.toLocaleDateString('ar-EG'),
            employeeName: shift.employeeName || employee?.name || 'غير معروف',
            startTime: startTime.toLocaleTimeString('ar-EG', { hour: '2-digit', minute: '2-digit' }),
            endTime: endTime ? endTime.toLocaleTimeString('ar-EG', { hour: '2-digit', minute: '2-digit' }) : '-',
            duration,
            totalSales: shift.sales?.totalAmount || 0,
            status: shift.endTime ? 'منتهي' : 'جاري',
        };
    });

    // Group by employee for summary
    const employeeStats = new Map<string, { name: string; shifts: number; totalHours: number; totalSales: number }>();

    filteredShifts.forEach((shift) => {
        const employee = employees.find((e) => e.id === shift.employeeId);
        const empId = shift.employeeId || 'unknown';
        const empName = shift.employeeName || employee?.name || 'غير معروف';

        const existing = employeeStats.get(empId) || { name: empName, shifts: 0, totalHours: 0, totalSales: 0 };

        let hours = 0;
        if (shift.endTime) {
            const diffMs = new Date(shift.endTime).getTime() - new Date(shift.startTime).getTime();
            hours = diffMs / (1000 * 60 * 60);
        }

        employeeStats.set(empId, {
            name: empName,
            shifts: existing.shifts + 1,
            totalHours: existing.totalHours + hours,
            totalSales: existing.totalSales + (shift.sales?.totalAmount || 0),
        });
    });

    // Calculate summaries
    const totalShifts = filteredShifts.length;
    const totalHours = Array.from(employeeStats.values()).reduce((sum, e) => sum + e.totalHours, 0);
    const totalSales = Array.from(employeeStats.values()).reduce((sum, e) => sum + e.totalSales, 0);
    const completedShifts = filteredShifts.filter((s) => s.endTime).length;

    const summaries: ReportSummary[] = [
        { label: 'إجمالي الشيفتات', value: totalShifts, format: 'number' },
        { label: 'الشيفتات المكتملة', value: completedShifts, format: 'number' },
        { label: 'الشيفتات الجارية', value: totalShifts - completedShifts, format: 'number' },
        { label: 'إجمالي ساعات العمل', value: `${totalHours.toFixed(1)} ساعة` },
        { label: 'إجمالي مبيعات الفترة', value: totalSales, format: 'currency', highlight: true },
    ];

    return {
        title: 'تقرير الحضور والانصراف',
        subtitle: `${employeeStats.size} موظف`,
        generatedAt: new Date().toISOString(),
        period: {
            from: filters.startDate,
            to: filters.endDate,
        },
        columns,
        rows,
        summaries,
        totalRecords: filteredShifts.length,
        filters,
    };
}
