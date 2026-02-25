import React, { useState, useEffect } from 'react';
import { Clock, AlertTriangle } from 'lucide-react';
import { getDemoStatus, formatRemainingTime, DemoStatus } from '@/lib/demoService';

/**
 * بانر النسخة التجريبية
 * يظهر في أعلى الشاشة ويعرض الوقت المتبقي
 */
const DemoBanner: React.FC = () => {
    const [status, setStatus] = useState<DemoStatus>(getDemoStatus());

    useEffect(() => {
        // تحديث كل دقيقة
        const interval = setInterval(() => {
            setStatus(getDemoStatus());
        }, 60000);

        return () => clearInterval(interval);
    }, []);

    // إذا انتهت الفترة، لا نعرض البانر (DemoGuard سيتولى الأمر)
    if (status.isExpired) return null;

    // حساب لون البانر حسب الوقت المتبقي
    const hoursRemaining = status.remainingMs / (1000 * 60 * 60);
    const isUrgent = hoursRemaining < 2; // أقل من ساعتين
    const isWarning = hoursRemaining < 6; // أقل من 6 ساعات

    const bgColor = isUrgent
        ? 'bg-red-600'
        : isWarning
            ? 'bg-amber-600'
            : 'bg-blue-600';

    return (
        <div
            className={`${bgColor} text-white py-2 px-4 flex items-center justify-center gap-2 text-sm font-medium`}
            dir="rtl"
        >
            {isUrgent ? (
                <AlertTriangle className="h-4 w-4 animate-pulse" />
            ) : (
                <Clock className="h-4 w-4" />
            )}
            <span>
                نسخة تجريبية - تنتهي خلال {status.remainingFormatted}
            </span>
        </div>
    );
};

export default DemoBanner;
