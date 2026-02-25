import React, { useRef } from 'react';
import { ReportData, ReportColumn, ReportRow, ReportSummary } from '@/lib/reports/types';
import { Button } from '@/components/ui/button';
import { Printer, Download, FileText } from 'lucide-react';
import { ScrollArea } from '@/components/ui/scroll-area';

interface A4PreviewProps {
    data: ReportData | null;
    loading?: boolean;
    storeName?: string;
    storeAddress?: string;
    storePhone?: string;
    currency?: string;
}

/**
 * معاينة التقرير بشكل A4
 */
export const A4Preview: React.FC<A4PreviewProps> = ({
    data,
    loading = false,
    storeName = 'نظام نقاط البيع',
    storeAddress = '',
    storePhone = '',
    currency = 'EGP',
}) => {
    const printRef = useRef<HTMLDivElement>(null);

    const formatValue = (
        value: string | number | boolean | null | undefined,
        format?: ReportColumn['format']
    ): string => {
        if (value === null || value === undefined) return '-';

        switch (format) {
            case 'currency':
                return `${Number(value).toLocaleString('ar-EG', {
                    minimumFractionDigits: 2,
                })} ${currency}`;
            case 'number':
                return Number(value).toLocaleString('ar-EG');
            case 'percentage':
                return `${Number(value).toFixed(1)}%`;
            case 'date':
                return new Date(String(value)).toLocaleDateString('ar-EG');
            case 'datetime':
                return new Date(String(value)).toLocaleString('ar-EG');
            default:
                return String(value);
        }
    };

    const handlePrint = () => {
        const printContent = printRef.current;
        if (!printContent) return;

        const printWindow = window.open('', '_blank');
        if (!printWindow) return;

        printWindow.document.write(`
      <!DOCTYPE html>
      <html dir="rtl" lang="ar">
      <head>
        <meta charset="UTF-8">
        <title>${data?.title || 'تقرير'}</title>
        <style>
          * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
          }
          body {
            font-family: 'Segoe UI', Tahoma, Arial, sans-serif;
            font-size: 12px;
            line-height: 1.4;
            padding: 20px;
            direction: rtl;
          }
          .report-header {
            text-align: center;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #333;
          }
          .store-name {
            font-size: 18px;
            font-weight: bold;
            margin-bottom: 5px;
          }
          .store-info {
            font-size: 11px;
            color: #666;
          }
          .report-title {
            font-size: 16px;
            font-weight: bold;
            margin: 15px 0 5px;
          }
          .report-period {
            font-size: 11px;
            color: #666;
          }
          table {
            width: 100%;
            border-collapse: collapse;
            margin: 15px 0;
          }
          th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: right;
          }
          th {
            background-color: #f5f5f5;
            font-weight: bold;
          }
          tr:nth-child(even) {
            background-color: #fafafa;
          }
          .summary-section {
            margin-top: 20px;
            padding-top: 10px;
            border-top: 2px solid #333;
          }
          .summary-row {
            display: flex;
            justify-content: space-between;
            padding: 5px 0;
            border-bottom: 1px dashed #ddd;
          }
          .summary-row.highlight {
            font-weight: bold;
            font-size: 14px;
            background-color: #f0f0f0;
            padding: 8px;
            margin-top: 10px;
          }
          .footer {
            margin-top: 30px;
            text-align: center;
            font-size: 10px;
            color: #999;
          }
          @media print {
            body { padding: 0; }
          }
        </style>
      </head>
      <body>
        ${printContent.innerHTML}
      </body>
      </html>
    `);

        printWindow.document.close();
        printWindow.focus();
        setTimeout(() => {
            printWindow.print();
            printWindow.close();
        }, 250);
    };

    const handleExportPDF = async () => {
        const printContent = printRef.current;
        if (!printContent) return;

        try {
            // Dynamically import html2pdf
            const html2pdf = (await import('html2pdf.js')).default;

            const opt = {
                margin: 10,
                filename: `${data?.title || 'تقرير'}_${new Date().toLocaleDateString('ar-EG')}.pdf`,
                image: { type: 'jpeg' as const, quality: 0.98 },
                html2canvas: {
                    scale: 2,
                    useCORS: true,
                    letterRendering: true
                },
                jsPDF: {
                    unit: 'mm' as const,
                    format: 'a4' as const,
                    orientation: 'portrait' as const
                }
            };

            html2pdf().set(opt).from(printContent).save();
        } catch (error) {
            console.error('Error exporting PDF:', error);
            // Fallback to print
            handlePrint();
        }
    };

    // Loading state
    if (loading) {
        return (
            <div className="h-full flex items-center justify-center bg-muted/30">
                <div className="text-center">
                    <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-primary mx-auto mb-4" />
                    <p className="text-muted-foreground">جاري إنشاء التقرير...</p>
                </div>
            </div>
        );
    }

    // Empty state
    if (!data) {
        return (
            <div className="h-full flex items-center justify-center bg-muted/30">
                <div className="text-center text-muted-foreground">
                    <FileText className="h-16 w-16 mx-auto mb-4 opacity-30" />
                    <p className="text-lg font-medium">اختر تقريراً من القائمة</p>
                    <p className="text-sm mt-2">ثم اضغط على "إنشاء التقرير"</p>
                </div>
            </div>
        );
    }

    return (
        <div className="h-full flex flex-col bg-muted/30">
            {/* Toolbar */}
            <div className="flex items-center justify-between p-3 bg-card border-b">
                <div className="flex items-center gap-2">
                    <FileText className="h-5 w-5 text-primary" />
                    <span className="font-medium">معاينة التقرير</span>
                </div>
                <div className="flex items-center gap-2">
                    <Button variant="outline" size="sm" onClick={handlePrint} className="gap-2">
                        <Printer className="h-4 w-4" />
                        طباعة
                    </Button>
                    <Button variant="outline" size="sm" onClick={handleExportPDF} className="gap-2">
                        <Download className="h-4 w-4" />
                        PDF
                    </Button>
                </div>
            </div>

            {/* A4 Preview */}
            <ScrollArea className="flex-1 p-4">
                <div
                    ref={printRef}
                    className="bg-white shadow-lg rounded-lg p-6 overflow-hidden"
                    style={{ width: '210mm', minHeight: '297mm', maxWidth: '100%' }}
                >
                    {/* Report Header */}
                    <div className="report-header text-center border-b-2 border-gray-800 pb-4 mb-6">
                        <h1 className="store-name text-xl font-bold">{storeName}</h1>
                        {storeAddress && (
                            <p className="store-info text-sm text-gray-600">{storeAddress}</p>
                        )}
                        {storePhone && (
                            <p className="store-info text-sm text-gray-600">هاتف: {storePhone}</p>
                        )}
                        <h2 className="report-title text-lg font-bold mt-4">{data.title}</h2>
                        {data.subtitle && (
                            <p className="text-sm text-gray-600">{data.subtitle}</p>
                        )}
                        <p className="report-period text-sm text-gray-500 mt-2">
                            الفترة: من {new Date(data.period.from).toLocaleDateString('ar-EG')} إلى{' '}
                            {new Date(data.period.to).toLocaleDateString('ar-EG')}
                        </p>
                    </div>

                    {/* Data Table */}
                    {data.rows.length > 0 ? (
                        <div className="overflow-x-auto">
                            <table className="w-full border-collapse mb-6 text-xs">
                                <thead>
                                    <tr>
                                        <th className="border border-gray-300 bg-gray-100 p-1 text-center font-bold text-xs" style={{ width: '5%' }}>
                                            #
                                        </th>
                                        {data.columns.map((col) => (
                                            <th
                                                key={col.key}
                                                className="border border-gray-300 bg-gray-100 p-1 text-right font-bold text-xs overflow-hidden text-ellipsis"
                                                style={{ width: col.width }}
                                            >
                                                {col.label}
                                            </th>
                                        ))}
                                    </tr>
                                </thead>
                                <tbody>
                                    {data.rows.map((row, idx) => (
                                        <tr key={idx} className={idx % 2 === 0 ? 'bg-white' : 'bg-gray-50'}>
                                            <td className="border border-gray-300 p-1 text-center">
                                                {idx + 1}
                                            </td>
                                            {data.columns.map((col) => (
                                                <td
                                                    key={col.key}
                                                    className={`border border-gray-300 p-1 overflow-hidden text-ellipsis ${col.align === 'center'
                                                        ? 'text-center'
                                                        : col.align === 'left'
                                                            ? 'text-left'
                                                            : 'text-right'
                                                        }`}
                                                >
                                                    {formatValue(row[col.key], col.format)}
                                                </td>
                                            ))}
                                        </tr>
                                    ))}
                                </tbody>
                            </table>
                        </div>
                    ) : (
                        <div className="text-center py-8 text-gray-500">
                            لا توجد بيانات للعرض
                        </div>
                    )}

                    {/* Summary Section */}
                    {data.summaries.length > 0 && (
                        <div className="summary-section border-t-2 border-gray-800 pt-4 mt-6">
                            <h3 className="font-bold mb-3">ملخص التقرير</h3>
                            <div className="space-y-2">
                                {data.summaries.map((summary, idx) => (
                                    <div
                                        key={idx}
                                        className={`summary-row flex justify-between py-2 ${summary.highlight
                                            ? 'font-bold text-lg bg-gray-100 px-3 rounded'
                                            : 'border-b border-dashed border-gray-300'
                                            }`}
                                    >
                                        <span>{summary.label}</span>
                                        <span>
                                            {formatValue(
                                                summary.value,
                                                summary.format as ReportColumn['format']
                                            )}
                                        </span>
                                    </div>
                                ))}
                            </div>
                        </div>
                    )}

                    {/* Footer */}
                    <div className="footer mt-8 pt-4 border-t text-center text-sm text-gray-500">
                        <p>تم إنشاء التقرير في: {new Date(data.generatedAt).toLocaleString('ar-EG')}</p>
                        <p className="mt-1">إجمالي السجلات: {data.totalRecords}</p>
                    </div>
                </div>
            </ScrollArea>
        </div>
    );
};

export default A4Preview;
