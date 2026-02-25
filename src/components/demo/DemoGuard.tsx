import React, { useState, useEffect, ReactNode } from 'react';
import { Loader2, Clock } from 'lucide-react';
import { initializeDemo, getDemoStatus } from '@/lib/demoService';
import { initDemoProtection } from '@/lib/demoProtection';
import DemoExpiredPage from './DemoExpiredPage';
import DemoBanner from './DemoBanner';

interface DemoGuardProps {
    children: ReactNode;
}

/**
 * حارس النسخة التجريبية
 * يتحقق من صلاحية الـ Demo ويعرض الصفحة المناسبة
 */
const DemoGuard: React.FC<DemoGuardProps> = ({ children }) => {
    const [status, setStatus] = useState<'loading' | 'valid' | 'expired'>('loading');

    useEffect(() => {
        // تفعيل الحماية ضد DevTools
        initDemoProtection();

        checkDemoStatus();

        // التحقق كل دقيقة
        const interval = setInterval(checkDemoStatus, 60000);
        return () => clearInterval(interval);
    }, []);

    const checkDemoStatus = () => {
        // تهيئة Demo (يحفظ وقت أول فتح إذا لم يكن موجوداً)
        initializeDemo();

        // الحصول على الحالة
        const demoStatus = getDemoStatus();

        if (demoStatus.isExpired) {
            setStatus('expired');
        } else {
            setStatus('valid');
        }
    };

    // Loading state
    if (status === 'loading') {
        return (
            <div className="flex items-center justify-center min-h-screen bg-background" dir="rtl">
                <div className="text-center">
                    <div className="inline-flex items-center justify-center w-20 h-20 rounded-full bg-primary/10 mb-6">
                        <Clock className="h-10 w-10 text-primary animate-pulse" />
                    </div>
                    <Loader2 className="h-8 w-8 animate-spin mx-auto text-primary mb-4" />
                    <p className="text-lg text-muted-foreground">
                        جاري تحميل النسخة التجريبية...
                    </p>
                </div>
            </div>
        );
    }

    // Expired - show locked page
    if (status === 'expired') {
        return <DemoExpiredPage />;
    }

    // Valid - show app with banner
    return (
        <div className="flex flex-col min-h-screen">
            <DemoBanner />
            <div className="flex-1">
                {children}
            </div>
        </div>
    );
};

export default DemoGuard;
