import React from 'react';
import { ReportFilters, ReportType, AVAILABLE_REPORTS } from '@/lib/reports/types';
import { Label } from '@/components/ui/label';
import { Input } from '@/components/ui/input';
import {
    Select,
    SelectContent,
    SelectItem,
    SelectTrigger,
    SelectValue,
} from '@/components/ui/select';
import { Button } from '@/components/ui/button';
import { Filter, RefreshCw } from 'lucide-react';
import { ScrollArea } from '@/components/ui/scroll-area';

interface Employee {
    id: string;
    name: string;
}

interface Customer {
    id: string;
    name: string;
}

interface Product {
    id: string;
    name: string;
}

interface Category {
    id: string;
    name: string;
}

interface ReportFiltersProps {
    filters: ReportFilters;
    onFiltersChange: (filters: ReportFilters) => void;
    onGenerateReport: () => void;
    selectedReport: ReportType | null;
    employees: Employee[];
    customers: Customer[];
    products: Product[];
    categories: Category[];
    loading?: boolean;
}

/**
 * خيارات التصفية
 */
export const ReportFiltersPanel: React.FC<ReportFiltersProps> = ({
    filters,
    onFiltersChange,
    onGenerateReport,
    selectedReport,
    employees,
    customers,
    products,
    categories,
    loading = false,
}) => {
    const selectedReportInfo = AVAILABLE_REPORTS.find(r => r.id === selectedReport);

    const updateFilter = <K extends keyof ReportFilters>(
        key: K,
        value: ReportFilters[K]
    ) => {
        onFiltersChange({ ...filters, [key]: value });
    };

    return (
        <div className="h-full flex flex-col bg-card border-l">
            {/* Header */}
            <div className="p-4 border-b bg-muted/50">
                <div className="flex items-center gap-2">
                    <Filter className="h-5 w-5 text-primary" />
                    <h2 className="font-bold text-lg">خيارات التصفية</h2>
                </div>
                {selectedReportInfo && (
                    <p className="text-sm text-muted-foreground mt-1">
                        {selectedReportInfo.name}
                    </p>
                )}
            </div>

            {/* Filters */}
            <ScrollArea className="flex-1">
                <div className="p-4 space-y-4">
                    {/* فترة التقرير */}
                    <div className="space-y-2">
                        <Label className="text-sm font-medium">فترة التقرير</Label>
                        <div className="grid grid-cols-2 gap-2">
                            <div>
                                <Label className="text-xs text-muted-foreground">من</Label>
                                <Input
                                    type="date"
                                    value={filters.startDate}
                                    onChange={(e) => updateFilter('startDate', e.target.value)}
                                    className="mt-1"
                                />
                            </div>
                            <div>
                                <Label className="text-xs text-muted-foreground">إلى</Label>
                                <Input
                                    type="date"
                                    value={filters.endDate}
                                    onChange={(e) => updateFilter('endDate', e.target.value)}
                                    className="mt-1"
                                />
                            </div>
                        </div>
                    </div>

                    {/* نوع التقرير */}
                    <div className="space-y-2">
                        <Label className="text-sm font-medium">نوع التقرير</Label>
                        <Select
                            value={filters.detailLevel}
                            onValueChange={(value) => updateFilter('detailLevel', value as 'detailed' | 'summary')}
                        >
                            <SelectTrigger>
                                <SelectValue />
                            </SelectTrigger>
                            <SelectContent>
                                <SelectItem value="detailed">تقرير مفصل</SelectItem>
                                <SelectItem value="summary">تقرير مجمع</SelectItem>
                            </SelectContent>
                        </Select>
                    </div>

                    {/* الموظف */}
                    <div className="space-y-2">
                        <Label className="text-sm font-medium">الموظف</Label>
                        <Select
                            value={filters.employeeId || 'all'}
                            onValueChange={(value) => updateFilter('employeeId', value === 'all' ? undefined : value)}
                        >
                            <SelectTrigger>
                                <SelectValue placeholder="اختر الموظف" />
                            </SelectTrigger>
                            <SelectContent>
                                <SelectItem value="all">الكل</SelectItem>
                                {employees.map((emp) => (
                                    <SelectItem key={emp.id} value={emp.id}>
                                        {emp.name}
                                    </SelectItem>
                                ))}
                            </SelectContent>
                        </Select>
                    </div>

                    {/* القسم/الفئة */}
                    <div className="space-y-2">
                        <Label className="text-sm font-medium">القسم</Label>
                        <Select
                            value={filters.categoryId || 'all'}
                            onValueChange={(value) => updateFilter('categoryId', value === 'all' ? undefined : value)}
                        >
                            <SelectTrigger>
                                <SelectValue placeholder="اختر القسم" />
                            </SelectTrigger>
                            <SelectContent>
                                <SelectItem value="all">الكل</SelectItem>
                                {categories.map((cat) => (
                                    <SelectItem key={cat.id} value={cat.id}>
                                        {cat.name}
                                    </SelectItem>
                                ))}
                            </SelectContent>
                        </Select>
                    </div>

                    {/* العميل */}
                    <div className="space-y-2">
                        <Label className="text-sm font-medium">العميل</Label>
                        <Select
                            value={filters.customerId || 'all'}
                            onValueChange={(value) => updateFilter('customerId', value === 'all' ? undefined : value)}
                        >
                            <SelectTrigger>
                                <SelectValue placeholder="اختر العميل" />
                            </SelectTrigger>
                            <SelectContent>
                                <SelectItem value="all">الكل</SelectItem>
                                {customers.map((cust) => (
                                    <SelectItem key={cust.id} value={cust.id}>
                                        {cust.name}
                                    </SelectItem>
                                ))}
                            </SelectContent>
                        </Select>
                    </div>

                    {/* الصنف */}
                    <div className="space-y-2">
                        <Label className="text-sm font-medium">الصنف</Label>
                        <Select
                            value={filters.productId || 'all'}
                            onValueChange={(value) => updateFilter('productId', value === 'all' ? undefined : value)}
                        >
                            <SelectTrigger>
                                <SelectValue placeholder="اختر الصنف" />
                            </SelectTrigger>
                            <SelectContent>
                                <SelectItem value="all">الكل</SelectItem>
                                {products.map((prod) => (
                                    <SelectItem key={prod.id} value={prod.id}>
                                        {prod.name}
                                    </SelectItem>
                                ))}
                            </SelectContent>
                        </Select>
                    </div>
                </div>
            </ScrollArea>

            {/* Generate Button */}
            <div className="p-4 border-t">
                <Button
                    onClick={onGenerateReport}
                    disabled={!selectedReport || loading}
                    className="w-full gap-2"
                >
                    {loading ? (
                        <RefreshCw className="h-4 w-4 animate-spin" />
                    ) : (
                        <Filter className="h-4 w-4" />
                    )}
                    {loading ? 'جاري إنشاء التقرير...' : 'إنشاء التقرير'}
                </Button>
            </div>
        </div>
    );
};

export default ReportFiltersPanel;
