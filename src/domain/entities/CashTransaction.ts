/**
 * معاملات الخزينة والحساب البنكي
 * تُستخدم لتسجيل الإيداعات والسحوبات النقدية والإلكترونية
 */
export interface CashTransaction {
    id: string;
    type: "deposit" | "withdraw";       // إيداع أو سحب
    category: "cash" | "wallet";         // نقدي أو محفظة إلكترونية
    amount: number;                       // المبلغ
    balanceAfter: number;                 // الرصيد بعد المعاملة
    description: string;                  // الملاحظات
    customerOrSupplier?: string;          // عميل أو مورد (اختياري)
    paymentMethodId?: string;             // معرف طريقة الدفع
    paymentMethodName?: string;           // اسم طريقة الدفع (انستا باي، فودافون كاش، إلخ)
    date: string;                         // تاريخ المعاملة
    userId: string;                       // معرف المستخدم
    userName: string;                     // اسم المستخدم
    shiftId?: string;                     // معرف الوردية (اختياري)
    invoiceId?: string;                   // معرف الفاتورة المرتبطة (اختياري)
    createdAt: string;
    updatedAt?: string;
}
