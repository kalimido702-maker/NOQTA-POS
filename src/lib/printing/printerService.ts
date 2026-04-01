/**
 * Printer Service — Renderer
 *
 * Thermal receipts & labels  →  native Go print daemon (via Electron IPC)
 * A4 / HTML reports          →  window.print() (Electron WebContents rendering)
 *
 * The daemon speaks to the physical printer via:
 *   - TCP raw socket on port 9100 (ESC/POS — most thermal printers)
 *   - Windows Spooler WinAPI RAW (USB/shared network on Windows)
 *   - CUPS lpr -l (USB/network on macOS/Linux)
 */

import type {
  PrintResult,
  BarcodeLabelData,
  BarcodeLabelOptions,
  InvoiceReceiptData,
  InvoiceReceiptOptions,
} from './types';
import { getLabelCSS, getReceiptCSS, type ReceiptSize } from './config';

// ─── Electron API detection ──────────────────────────────────────────────────

function isElectron(): boolean {
  return typeof window !== 'undefined' && !!(window as any).electronAPI?.printer?.submitJob;
}

// ─── Sleep helper ────────────────────────────────────────────────────────────

function sleep(ms: number): Promise<void> {
  return new Promise((r) => setTimeout(r, ms));
}

// ─── Daemon helpers ───────────────────────────────────────────────────────────

async function getDefaultPrinterId(): Promise<string | undefined> {
  try {
    const resp = await (window as any).electronAPI.printer.list();
    if (resp?.ok && Array.isArray(resp.data)) {
      const def = resp.data.find((p: any) => p.isDefault && p.enabled);
      if (def) return def.id;
      const first = resp.data.find((p: any) => p.enabled);
      if (first) return first.id;
    }
  } catch (_) { /* fallback to undefined */ }
  return undefined;
}

async function submitAndWait(job: unknown): Promise<PrintResult> {
  const api = (window as any).electronAPI.printer;
  let resp: any;
  try {
    resp = await api.submitJob(job);
  } catch (err: any) {
    return { success: false, error: `Daemon IPC error: ${err.message}` };
  }
  if (!resp?.ok) {
    return { success: false, error: resp?.error ?? 'daemon rejected the job' };
  }
  const jobId: string = resp.data?.jobId;
  if (!jobId) {
    return { success: false, error: 'daemon did not return a job ID' };
  }
  // Poll until done/failed/cancelled (max 30 seconds)
  const deadline = Date.now() + 30_000;
  while (Date.now() < deadline) {
    await sleep(400);
    let statusResp: any;
    try { statusResp = await api.getJob(jobId); } catch (_) { continue; }
    const status: string = statusResp?.data?.status;
    if (status === 'done')      return { success: true,  message: 'طُبع بنجاح' };
    if (status === 'failed')    return { success: false, error: statusResp?.data?.error ?? 'طباعة فاشلة' };
    if (status === 'cancelled') return { success: false, error: 'تم إلغاء أمر الطباعة' };
  }
  return { success: false, error: 'انتهت مهلة الانتظار — تحقق من الطابعة' };
}

// ─── Print settings ──────────────────────────────────────────────────────────

export function getPrintSettings(): { receiptSize: ReceiptSize } {
  try {
    const settings = localStorage.getItem('printSettings');
    if (settings) {
      return JSON.parse(settings);
    }
  } catch (e) {
    console.error('Error reading print settings:', e);
  }
  return { receiptSize: '80mm' };
}

/**
 * حفظ إعدادات الطباعة في localStorage
 */
export function savePrintSettings(settings: { receiptSize: ReceiptSize }): void {
  try {
    localStorage.setItem('printSettings', JSON.stringify(settings));
  } catch (e) {
    console.error('Error saving print settings:', e);
  }
}

/**
 * طباعة ملصقات باركود
 * In Electron → native Go daemon (ESC/POS barcode command)
 * In browser  → window.print() HTML fallback
 */
export async function printBarcodeLabels(
  labels: BarcodeLabelData[],
  options: BarcodeLabelOptions = {}
): Promise<PrintResult> {
  if (isElectron()) {
    const printerId = await getDefaultPrinterId();
    const labelData = labels.map((l) => ({
      productName: l.productName,
      barcode:     l.barcode,
      price:       options.showPrice ? (l.price ?? 0) : undefined,
      currency:    l.currency,
      copies:      l.copies ?? 1,
    }));
    return submitAndWait({ printerId, type: 'label', labelData });
  }
  return printBarcodeLabelsHtml(labels, options);
}
/**
 * HTML fallback for barcode labels (browser / A4 / non-daemon path)
 */
async function printBarcodeLabelsHtml(
  labels: BarcodeLabelData[],
  options: BarcodeLabelOptions = {}
): Promise<PrintResult> {
  let allLabelsHTML = '';
  let barcodeIndex = 0;
  const barcodes: { index: number; value: string }[] = [];

  for (const label of labels) {
    const copies = label.copies || 1;
    for (let i = 0; i < copies; i++) {
      barcodes.push({ index: barcodeIndex, value: label.barcode });
      allLabelsHTML += `
        <div class="label">
          <div class="product-name">${label.productName}</div>
          <svg class="barcode" id="barcode-${barcodeIndex}"></svg>
          <div class="barcode-number">${label.barcode}</div>
          ${options.showPrice && label.price !== undefined ? `<div class="price">${label.price.toFixed(2)} ${label.currency || 'EGP'}</div>` : ''}
        </div>
      `;
      barcodeIndex++;
    }
  }

  const barcodeScript = `
    <script src="https://cdn.jsdelivr.net/npm/jsbarcode@3.11.5/dist/JsBarcode.all.min.js"></script>
    <script>
      window.onload = function() {
        const barcodes = ${JSON.stringify(barcodes)};
        barcodes.forEach(function(b) {
          try {
            JsBarcode("#barcode-" + b.index, b.value, {
              format: "EAN13",
              width: 1.5,
              height: 20,
              displayValue: false,
              margin: 0
            });
          } catch(e) {
            try {
              JsBarcode("#barcode-" + b.index, b.value, {
                format: "CODE128",
                width: 1.5,
                height: 20,
                displayValue: false,
                margin: 0
              });
            } catch(e2) {
              console.error('Barcode error:', e2);
            }
          }
        });
        setTimeout(function() {
          window.print();
          window.close();
        }, 500);
      };
    </script>
  `;

  const printWindow = window.open('', '_blank', 'width=400,height=600');

  if (!printWindow) {
    return { success: false, error: 'تعذر فتح نافذة الطباعة' };
  }

  printWindow.document.write(`
    <!DOCTYPE html>
    <html dir="rtl" lang="ar">
    <head>
      <meta charset="UTF-8">
      <title>طباعة الباركود</title>
      <link rel="preconnect" href="https://fonts.googleapis.com">
      <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
      <link href="https://fonts.googleapis.com/css2?family=Cairo:wght@400;500;600;700&display=swap" rel="stylesheet">
      <style>${getLabelCSS()}</style>
    </head>
    <body>
      ${allLabelsHTML}
      ${barcodeScript}
    </body>
    </html>
  `);
  printWindow.document.close();

  return { success: true, message: 'تم فتح نافذة الطباعة' };
}

/**
 * طباعة ملصق باركود واحد
 */
export async function printBarcodeLabel(
  data: BarcodeLabelData,
  options: BarcodeLabelOptions = {}
): Promise<PrintResult> {
  return printBarcodeLabels([data], options);
}

/**
 * توليد HTML للفاتورة
 */
function generateInvoiceHTML(data: InvoiceReceiptData, options: InvoiceReceiptOptions): string {
  const {
    invoiceNumber,
    date,
    customerName,
    items,
    subtotal,
    discount = 0,
    tax = 0,
    total,
    paidAmount,
    change,
    paymentMethod,
  } = data;

  const {
    storeName = 'المتجر',
    storeAddress,
    storePhone,
    currency = 'EGP',
    footerText = 'شكراً لتعاملكم معنا',
  } = options;

  const itemsRows = items.map(item => `
    <tr>
      <td>${item.name}</td>
      <td style="text-align: center;">${item.quantity}</td>
      <td style="text-align: left;">${item.price.toFixed(2)}</td>
      <td style="text-align: left;">${item.total.toFixed(2)}</td>
    </tr>
  `).join('');

  return `
    <div class="receipt">
      <div class="header">
        <div class="store-name">${storeName}</div>
        ${storeAddress ? `<div class="store-info">${storeAddress}</div>` : ''}
        ${storePhone ? `<div class="store-info">هاتف: ${storePhone}</div>` : ''}
      </div>

      <div class="divider"></div>

      <div class="info-row">
        <span>فاتورة رقم:</span>
        <span>${invoiceNumber}</span>
      </div>
      <div class="info-row">
        <span>التاريخ:</span>
        <span>${date}</span>
      </div>
      ${customerName ? `
        <div class="info-row">
          <span>العميل:</span>
          <span>${customerName}</span>
        </div>
      ` : ''}

      <div class="divider"></div>

      <table class="items-table">
        <thead>
          <tr>
            <th>الصنف</th>
            <th style="text-align: center;">الكمية</th>
            <th style="text-align: left;">السعر</th>
            <th style="text-align: left;">الإجمالي</th>
          </tr>
        </thead>
        <tbody>
          ${itemsRows}
        </tbody>
      </table>

      <div class="divider"></div>

      <div class="totals">
        <div class="total-row">
          <span>المجموع الفرعي:</span>
          <span>${subtotal.toFixed(2)} ${currency}</span>
        </div>
        ${discount > 0 ? `
          <div class="total-row">
            <span>الخصم:</span>
            <span style="color: red;">-${discount.toFixed(2)} ${currency}</span>
          </div>
        ` : ''}
        ${tax > 0 ? `
          <div class="total-row">
            <span>الضريبة:</span>
            <span>${tax.toFixed(2)} ${currency}</span>
          </div>
        ` : ''}
        <div class="total-row final">
          <span>الإجمالي:</span>
          <span>${total.toFixed(2)} ${currency}</span>
        </div>
        ${paymentMethod ? `
          <div class="total-row">
            <span>طريقة الدفع:</span>
            <span>${paymentMethod}</span>
          </div>
        ` : ''}
        ${paidAmount !== undefined ? `
          <div class="total-row">
            <span>المدفوع:</span>
            <span>${paidAmount.toFixed(2)} ${currency}</span>
          </div>
        ` : ''}
        ${change !== undefined && change > 0 ? `
          <div class="total-row">
            <span>الباقي:</span>
            <span>${change.toFixed(2)} ${currency}</span>
          </div>
        ` : ''}
      </div>

      <div class="divider"></div>

      <div class="footer">${footerText}</div>
    </div>
  `;
}

/**
 * طباعة فاتورة
 * In Electron → native Go daemon (ESC/POS direct to thermal printer)
 * In browser  → window.print() HTML fallback
 */
export async function printInvoiceReceipt(
  data: InvoiceReceiptData,
  options: InvoiceReceiptOptions = {}
): Promise<PrintResult> {
  if (isElectron()) {
    const printerId = await getDefaultPrinterId();
    const receiptData = {
      storeName:     options.storeName     ?? 'المتجر',
      storeAddress:  options.storeAddress  ?? '',
      storePhone:    options.storePhone    ?? '',
      invoiceNumber: data.invoiceNumber,
      date:          data.date,
      customerName:  data.customerName     ?? '',
      items:         data.items.map((i) => ({
        name:      i.name,
        qty:       i.quantity,
        unitPrice: i.price,
        total:     i.total,
      })),
      subtotal:      data.subtotal,
      discount:      data.discount  ?? 0,
      tax:           data.tax       ?? 0,
      total:         data.total,
      paidAmount:    data.paidAmount ?? 0,
      change:        data.change    ?? 0,
      paymentMethod: data.paymentMethod ?? '',
      footerText:    options.footerText ?? 'شكراً لتعاملكم معنا',
      currency:      options.currency   ?? 'EGP',
      openDrawer:    false,
    };
    return submitAndWait({ printerId, type: 'receipt', receiptData });
  }

  // Browser / HTML fallback
  const settings = getPrintSettings();
  const size = options.receiptSize || settings.receiptSize;
  const content = generateInvoiceHTML(data, options);
  const css = getReceiptCSS(size);

  const printWindow = window.open('', '_blank', 'width=400,height=600');
  if (!printWindow) {
    return { success: false, error: 'تعذر فتح نافذة الطباعة' };
  }

  printWindow.document.write(`
    <!DOCTYPE html>
    <html dir="rtl" lang="ar">
    <head>
      <meta charset="UTF-8">
      <title>طباعة الفاتورة</title>
      <link rel="preconnect" href="https://fonts.googleapis.com">
      <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
      <link href="https://fonts.googleapis.com/css2?family=Cairo:wght@400;500;600;700&display=swap" rel="stylesheet">
      <style>${css}</style>
    </head>
    <body>
      ${content}
      <script>
        window.onload = function() {
          setTimeout(function() {
            window.print();
            window.close();
          }, 300);
        };
      </script>
    </body>
    </html>
  `);
  printWindow.document.close();

  return { success: true, message: 'تم فتح نافذة الطباعة' };
}

// ─── Unified service export ───────────────────────────────────────────────────

export const printerService = {
  printBarcodeLabel,
  printBarcodeLabels,
  printInvoiceReceipt,
  getPrintSettings,
  savePrintSettings,
};

export default printerService;

