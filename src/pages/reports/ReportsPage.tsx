/**
 * Reports Page - صفحة التقارير الجديدة
 * تصميم مشابه للمنافس مع 3 أقسام
 */

import React, { useState, useEffect, useCallback } from 'react';
import { POSHeader } from '@/components/POS/POSHeader';
import { ReportsList } from '@/components/reports/ReportsList';
import { ReportFiltersPanel } from '@/components/reports/ReportFilters';
import { A4Preview } from '@/components/reports/A4Preview';
import {
    ReportType,
    ReportFilters,
    ReportData,
    getDefaultFilters,
} from '@/lib/reports/types';
import { generateReport } from '@/lib/reports';
import { useSettingsContext } from '@/contexts/SettingsContext';
import { useToast } from '@/hooks/use-toast';
import {
    db,
    Employee,
    Customer,
    Product,
    ProductCategory,
} from '@/shared/lib/indexedDB';
import { FileText, X } from 'lucide-react';
import { Button } from '@/components/ui/button';

const ReportsPage: React.FC = () => {
    const { getSetting } = useSettingsContext();
    const { toast } = useToast();
    const currency = getSetting('currency') || 'EGP';
    const storeName = getSetting('storeName') || 'نظام نقاط البيع';
    const storeAddress = getSetting('storeAddress') || '';
    const storePhone = getSetting('storePhone') || '';

    // State
    const [selectedReport, setSelectedReport] = useState<ReportType | null>(null);
    const [filters, setFilters] = useState<ReportFilters>(getDefaultFilters());
    const [reportData, setReportData] = useState<ReportData | null>(null);
    const [loading, setLoading] = useState(false);

    // Data for filters
    const [employees, setEmployees] = useState<Employee[]>([]);
    const [customers, setCustomers] = useState<Customer[]>([]);
    const [products, setProducts] = useState<Product[]>([]);
    const [categories, setCategories] = useState<ProductCategory[]>([]);

    // Load filter options data
    useEffect(() => {
        const loadFilterData = async () => {
            try {
                const [emp, cust, prod, cats] = await Promise.all([
                    db.getAll<Employee>('employees'),
                    db.getAll<Customer>('customers'),
                    db.getAll<Product>('products'),
                    db.getAll<ProductCategory>('productCategories'),
                ]);
                setEmployees(emp);
                setCustomers(cust);
                setProducts(prod);
                setCategories(cats);
            } catch (error) {
                console.error('Error loading filter data:', error);
            }
        };

        loadFilterData();
    }, []);

    // Generate report
    const handleGenerateReport = useCallback(async () => {
        if (!selectedReport) {
            toast({
                title: 'خطأ',
                description: 'يرجى اختيار نوع التقرير',
                variant: 'destructive',
            });
            return;
        }

        setLoading(true);
        try {
            const data = await generateReport(selectedReport, filters, currency);
            setReportData(data);

            if (data.rows.length === 0) {
                toast({
                    title: 'لا توجد بيانات',
                    description: 'لا توجد بيانات للفترة المحددة',
                });
            }
        } catch (error) {
            console.error('Error generating report:', error);
            toast({
                title: 'خطأ',
                description: 'فشل في إنشاء التقرير',
                variant: 'destructive',
            });
        } finally {
            setLoading(false);
        }
    }, [selectedReport, filters, currency, toast]);

    // Auto-generate when report type changes
    useEffect(() => {
        if (selectedReport) {
            handleGenerateReport();
        }
    }, [selectedReport]);

    return (
        <div className="min-h-screen bg-background flex flex-col" dir="rtl">
            <POSHeader />

            {/* Main Content - 3 Column Layout */}
            <div className="flex-1 flex overflow-hidden">
                {/* Column 1: Reports List (Right) */}
                <div className="w-64 flex-shrink-0 border-l">
                    <ReportsList
                        selectedReport={selectedReport}
                        onSelectReport={setSelectedReport}
                    />
                </div>

                {/* Column 2: Filters (Center) */}
                <div className="w-72 flex-shrink-0 border-l">
                    <ReportFiltersPanel
                        filters={filters}
                        onFiltersChange={setFilters}
                        onGenerateReport={handleGenerateReport}
                        selectedReport={selectedReport}
                        employees={employees}
                        customers={customers}
                        products={products}
                        categories={categories}
                        loading={loading}
                    />
                </div>

                {/* Column 3: Preview (Left - takes remaining space) */}
                <div className="flex-1 min-w-0">
                    <A4Preview
                        data={reportData}
                        loading={loading}
                        storeName={storeName}
                        storeAddress={storeAddress}
                        storePhone={storePhone}
                        currency={currency}
                    />
                </div>
            </div>
        </div>
    );
};

export default ReportsPage;
