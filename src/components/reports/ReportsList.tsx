import React from 'react';
import { ReportType, ReportInfo, AVAILABLE_REPORTS } from '@/lib/reports/types';
import { cn } from '@/lib/utils';
import { ScrollArea } from '@/components/ui/scroll-area';
import {
    FileText,
    BarChart3,
    ShoppingCart,
    Undo2,
    Redo2,
    FolderOpen,
    Package,
    ClipboardList,
    Clock,
    CreditCard,
    Percent,
    TrendingUp,
    Receipt,
    LucideIcon,
} from 'lucide-react';

// Map icon names to Lucide components
const iconMap: Record<string, LucideIcon> = {
    BarChart3,
    ShoppingCart,
    Undo2,
    Redo2,
    FolderOpen,
    Package,
    ClipboardList,
    Clock,
    CreditCard,
    Percent,
    TrendingUp,
    Receipt,
    FileText,
};

interface ReportsListProps {
    selectedReport: ReportType | null;
    onSelectReport: (reportType: ReportType) => void;
}

/**
 * قائمة التقارير الجانبية
 */
export const ReportsList: React.FC<ReportsListProps> = ({
    selectedReport,
    onSelectReport,
}) => {
    const getIcon = (iconName: string) => {
        const IconComponent = iconMap[iconName] || FileText;
        return <IconComponent className="h-5 w-5" />;
    };

    return (
        <div className="h-full flex flex-col bg-card border-l">
            {/* Header */}
            <div className="p-4 border-b bg-muted/50">
                <div className="flex items-center gap-2">
                    <FileText className="h-5 w-5 text-primary" />
                    <h2 className="font-bold text-lg">قائمة التقارير</h2>
                </div>
            </div>

            {/* Reports List */}
            <ScrollArea className="flex-1">
                <div className="p-2 space-y-1">
                    {AVAILABLE_REPORTS.map((report: ReportInfo) => (
                        <button
                            key={report.id}
                            onClick={() => onSelectReport(report.id)}
                            className={cn(
                                'w-full flex items-center gap-3 px-3 py-3 rounded-lg text-right transition-all',
                                'hover:bg-accent hover:text-accent-foreground',
                                selectedReport === report.id
                                    ? 'bg-primary text-primary-foreground shadow-sm'
                                    : 'bg-transparent'
                            )}
                        >
                            <span className="shrink-0">{getIcon(report.icon)}</span>
                            <div className="flex-1 min-w-0">
                                <p className="font-medium text-sm truncate">{report.name}</p>
                            </div>
                        </button>
                    ))}
                </div>
            </ScrollArea>
        </div>
    );
};

export default ReportsList;
