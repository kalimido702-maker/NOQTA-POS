/**
 * Printing Types
 * أنواع TypeScript لنظام الطباعة
 */

import type { ReceiptSize } from './config';

// ============ Print Results ============

export interface PrintResult {
    success: boolean;
    message?: string;
    error?: string;
}

// ============ Barcode Label ============

export interface BarcodeLabelData {
    productName: string;
    barcode: string;
    price?: number;
    currency?: string;
    copies?: number;
}

export interface BarcodeLabelOptions {
    showPrice?: boolean;
}

// ============ Invoice Receipt ============

export interface InvoiceItem {
    name: string;
    quantity: number;
    price: number;
    total: number;
}

export interface InvoiceReceiptData {
    invoiceNumber: string;
    date: string;
    customerName?: string;
    items: InvoiceItem[];
    subtotal: number;
    discount?: number;
    tax?: number;
    total: number;
    paidAmount?: number;
    change?: number;
    paymentMethod?: string;
}

export interface InvoiceReceiptOptions {
    storeName?: string;
    storeAddress?: string;
    storePhone?: string;
    currency?: string;
    footerText?: string;
    receiptSize?: ReceiptSize;
}

// ============ Print Settings ============

export interface PrintSettings {
    receiptSize: ReceiptSize;
}
