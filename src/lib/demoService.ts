/**
 * Demo Service - إدارة النسخة التجريبية
 * 
 * يتحكم في مدة صلاحية النسخة التجريبية (24 ساعة)
 * ويخزن وقت أول فتح في localStorage
 */

// مدة الفترة التجريبية: 24 ساعة بالميللي ثانية
export const DEMO_DURATION = 24 * 60 * 60 * 1000;

// مفتاح التخزين في localStorage
const DEMO_FIRST_OPEN_KEY = 'demo_first_open';
const DEMO_EXPIRED_KEY = 'demo_expired';

export interface DemoStatus {
    isExpired: boolean;
    remainingMs: number;
    remainingFormatted: string;
    firstOpenTime: number | null;
    expiryTime: number | null;
}

/**
 * تهيئة النسخة التجريبية - يُستدعى عند أول فتح للتطبيق
 */
export function initializeDemo(): number {
    const existingTimestamp = localStorage.getItem(DEMO_FIRST_OPEN_KEY);

    if (existingTimestamp) {
        return parseInt(existingTimestamp, 10);
    }

    const now = Date.now();
    localStorage.setItem(DEMO_FIRST_OPEN_KEY, now.toString());
    return now;
}

/**
 * الحصول على حالة النسخة التجريبية
 */
export function getDemoStatus(): DemoStatus {
    // التحقق من علامة الانتهاء أولاً (أسرع)
    const isMarkedExpired = localStorage.getItem(DEMO_EXPIRED_KEY) === 'true';
    if (isMarkedExpired) {
        return {
            isExpired: true,
            remainingMs: 0,
            remainingFormatted: '0 دقيقة',
            firstOpenTime: null,
            expiryTime: null,
        };
    }

    const firstOpenStr = localStorage.getItem(DEMO_FIRST_OPEN_KEY);

    if (!firstOpenStr) {
        // لم يتم تهيئة Demo بعد
        return {
            isExpired: false,
            remainingMs: DEMO_DURATION,
            remainingFormatted: formatRemainingTime(DEMO_DURATION),
            firstOpenTime: null,
            expiryTime: null,
        };
    }

    const firstOpenTime = parseInt(firstOpenStr, 10);
    const expiryTime = firstOpenTime + DEMO_DURATION;
    const now = Date.now();
    const remainingMs = Math.max(0, expiryTime - now);
    const isExpired = remainingMs <= 0;

    // تخزين علامة الانتهاء للتحقق السريع
    if (isExpired) {
        localStorage.setItem(DEMO_EXPIRED_KEY, 'true');
    }

    return {
        isExpired,
        remainingMs,
        remainingFormatted: formatRemainingTime(remainingMs),
        firstOpenTime,
        expiryTime,
    };
}

/**
 * تنسيق الوقت المتبقي بشكل قراءة
 */
export function formatRemainingTime(ms: number): string {
    if (ms <= 0) return '0 دقيقة';

    const totalSeconds = Math.floor(ms / 1000);
    const hours = Math.floor(totalSeconds / 3600);
    const minutes = Math.floor((totalSeconds % 3600) / 60);

    if (hours > 0) {
        if (minutes > 0) {
            return `${hours} ساعة و ${minutes} دقيقة`;
        }
        return `${hours} ساعة`;
    }

    if (minutes > 0) {
        return `${minutes} دقيقة`;
    }

    return 'أقل من دقيقة';
}

/**
 * التحقق مما إذا كان التطبيق في وضع Demo
 */
export function isDemoMode(): boolean {
    return import.meta.env.VITE_DEMO_MODE === 'true';
}

/**
 * إعادة تعيين Demo (للتطوير فقط)
 */
export function resetDemo(): void {
    localStorage.removeItem(DEMO_FIRST_OPEN_KEY);
    localStorage.removeItem(DEMO_EXPIRED_KEY);
}
