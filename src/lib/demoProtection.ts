/**
 * Demo Protection - حماية النسخة التجريبية من Inspect
 * 
 * يمنع:
 * - Right-click context menu
 * - DevTools keyboard shortcuts (F12, Ctrl+Shift+I, etc.)
 * - Text selection (optional)
 * - DevTools detection
 */

// تفعيل الحماية فقط في Demo Mode
const isDemoMode = import.meta.env.VITE_DEMO_MODE === 'true';

/**
 * منع Right-click
 */
function disableRightClick(): void {
    document.addEventListener('contextmenu', (e) => {
        if (isDemoMode) {
            e.preventDefault();
            return false;
        }
    });
}

/**
 * منع keyboard shortcuts للـ DevTools
 */
function disableDevToolsShortcuts(): void {
    document.addEventListener('keydown', (e) => {
        if (!isDemoMode) return;

        // F12
        if (e.key === 'F12') {
            e.preventDefault();
            return false;
        }

        // Ctrl+Shift+I (DevTools)
        if (e.ctrlKey && e.shiftKey && e.key === 'I') {
            e.preventDefault();
            return false;
        }

        // Ctrl+Shift+J (Console)
        if (e.ctrlKey && e.shiftKey && e.key === 'J') {
            e.preventDefault();
            return false;
        }

        // Ctrl+Shift+C (Inspect Element)
        if (e.ctrlKey && e.shiftKey && e.key === 'C') {
            e.preventDefault();
            return false;
        }

        // Ctrl+U (View Source)
        if (e.ctrlKey && e.key === 'u') {
            e.preventDefault();
            return false;
        }

        // Cmd+Option+I (Mac DevTools)
        if (e.metaKey && e.altKey && e.key === 'i') {
            e.preventDefault();
            return false;
        }

        // Cmd+Option+J (Mac Console)
        if (e.metaKey && e.altKey && e.key === 'j') {
            e.preventDefault();
            return false;
        }

        // Cmd+Option+C (Mac Inspect)
        if (e.metaKey && e.altKey && e.key === 'c') {
            e.preventDefault();
            return false;
        }

        // Cmd+U (Mac View Source)
        if (e.metaKey && e.key === 'u') {
            e.preventDefault();
            return false;
        }
    });
}

/**
 * الكشف عن فتح DevTools وإظهار تحذير
 */
function detectDevTools(): void {
    if (!isDemoMode) return;

    const threshold = 160;

    const checkDevTools = () => {
        const widthThreshold = window.outerWidth - window.innerWidth > threshold;
        const heightThreshold = window.outerHeight - window.innerHeight > threshold;

        if (widthThreshold || heightThreshold) {
            // DevTools مفتوح - إظهار overlay
            showDevToolsWarning();
        } else {
            hideDevToolsWarning();
        }
    };

    // تحقق كل ثانية
    setInterval(checkDevTools, 1000);

    // تحقق عند تغيير حجم النافذة
    window.addEventListener('resize', checkDevTools);
}

let warningOverlay: HTMLDivElement | null = null;

function showDevToolsWarning(): void {
    if (warningOverlay) return;

    warningOverlay = document.createElement('div');
    warningOverlay.id = 'devtools-warning';
    warningOverlay.innerHTML = `
    <div style="
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      background: rgba(0, 0, 0, 0.95);
      z-index: 999999;
      display: flex;
      align-items: center;
      justify-content: center;
      flex-direction: column;
      color: white;
      font-family: sans-serif;
      text-align: center;
    ">
      <div style="font-size: 48px; margin-bottom: 20px;">⚠️</div>
      <h1 style="font-size: 24px; margin-bottom: 10px;">أدوات المطور مفعّلة</h1>
      <p style="font-size: 16px; color: #888;">يرجى إغلاق أدوات المطور للمتابعة</p>
      <p style="font-size: 14px; color: #666; margin-top: 20px;">Developer Tools Detected - Please close to continue</p>
    </div>
  `;
    document.body.appendChild(warningOverlay);
}

function hideDevToolsWarning(): void {
    if (warningOverlay) {
        warningOverlay.remove();
        warningOverlay = null;
    }
}

/**
 * Console warning message
 */
function addConsoleWarning(): void {
    if (!isDemoMode) return;

    console.clear();
    console.log(
        '%c⚠️ تحذير! Warning!',
        'color: red; font-size: 40px; font-weight: bold;'
    );
    console.log(
        '%cهذه نسخة تجريبية محمية. محاولة العبث بالكود قد يؤدي لإجراءات قانونية.',
        'color: orange; font-size: 16px;'
    );
    console.log(
        '%cThis is a protected demo version. Tampering with the code may result in legal action.',
        'color: orange; font-size: 14px;'
    );
}

/**
 * تفعيل جميع الحمايات
 */
export function initDemoProtection(): void {
    if (!isDemoMode) {
        console.log('🔓 Demo protection disabled (not in demo mode)');
        return;
    }

    console.log('🔒 Initializing demo protection...');

    disableRightClick();
    disableDevToolsShortcuts();
    detectDevTools();
    addConsoleWarning();

    console.log('✅ Demo protection enabled');
}

export default initDemoProtection;
