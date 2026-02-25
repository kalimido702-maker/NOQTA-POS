/**
 * Calculation Service - خدمة الحسابات الموحدة
 *
 * يحتوي على جميع الحسابات المالية المستخدمة في التطبيق
 * لضمان الدقة والاتساق في:
 * - إغلاق الورديات
 * - التقارير اليومية
 * - ملخص المبيعات
 * - حسابات النقدية المتوقعة
 */

import { db } from "@/shared/lib/indexedDB";

// ==================== Types ====================

export interface ShiftSalesCalculation {
  totalSales: number;
  totalInvoices: number;
  cashSales: number;
  cardSales: number;
  walletSales: number;
  returns: number;
  cashReturns: number; // مرتجعات الفواتير النقدية فقط
  creditReturns: number; // مرتجعات الفواتير الآجلة
  paymentMethodBreakdown: Record<
    string,
    {
      name: string;
      amount: number;
      type: string;
    }
  >;
  creditPaymentsBreakdown: Record<
    string,
    {
      name: string;
      amount: number;
      type: string;
    }
  >;
  totalCreditPayments: number;
}

export interface ExpectedCashCalculation {
  startingCash: number;
  salesCash: number;
  cashIn: number;
  cashOut: number;
  expenses: number;
  returns: number;
  cashReturns: number; // مرتجعات الفواتير النقدية فقط
  creditReturns: number; // مرتجعات الفواتير الآجلة
  expectedCash: number;
  expensesList?: any[];
  creditPaymentsCash?: number; // تسديدات الآجل النقدية
}

export interface DailySummaryCalculation {
  date: string;
  invoiceCount: number;
  totalSales: number;
  totalExpenses: number;
  totalReturns: number;
  cashReturns: number; // مرتجعات فعلية (نقدية فقط)
  creditReturns: number; // مرتجعات الآجل
  totalCredit: number; // فواتير الآجل
  creditInvoiceCount: number; // عدد فواتير الآجل
  creditPaymentsReceived: number; // تسديدات الآجل المستلمة اليوم
  netProfit: number;
  actualCash: number; // النقدية الفعلية
  paymentMethodSales: Record<string, { name: string; amount: number }>;
}

export interface ReportTotals {
  totalSales: number;
  totalExpenses: number;
  totalReturns: number;
  netSales: number;
  netProfit: number;
}

// ==================== Helper Functions ====================

/**
 * تصنيف طريقة الدفع إلى فئة أساسية
 */
function categorizePaymentMethod(
  method: any
): "cash" | "card" | "wallet" | "other" {
  if (!method?.type) return "other";

  const type = method.type.toLowerCase();

  if (type === "cash" || type === "نقدي") return "cash";
  if (
    type === "visa" ||
    type === "card" ||
    type === "بطاقة" ||
    type === "bank_transfer"
  )
    return "card";
  if (type === "wallet" || type === "محفظة") return "wallet";

  return "other";
}

/**
 * جلب فواتير وردية معينة
 */
async function getShiftInvoices(shiftId: string): Promise<any[]> {
  const allInvoices = await db.getAll<any>("invoices");
  return allInvoices.filter(
    (inv) => inv.shiftId === shiftId || inv.shiftId === shiftId.toString()
  );
}

/**
 * جلب مصروفات وردية معينة
 */
async function getShiftExpenses(shiftId: string): Promise<any[]> {
  const allExpenses = await db.getAll<any>("expenseItems");
  return allExpenses.filter(
    (exp) => exp.shiftId === shiftId || exp.shiftId === shiftId.toString()
  );
}

/**
 * جلب حركات النقدية لوردية معينة
 */
async function getShiftCashMovements(shiftId: string): Promise<any[]> {
  const allMovements = await db.getAll<any>("cashMovements");
  return allMovements.filter(
    (m) => m.shiftId === shiftId || m.shiftId === shiftId.toString()
  );
}

/**
 * جلب مرتجعات المبيعات لوردية معينة
 */
async function getShiftSalesReturns(shiftId: string): Promise<any[]> {
  const allReturns = await db.getAll<any>("salesReturns");
  return allReturns.filter(
    (r) => r.shiftId === shiftId || r.shiftId === shiftId.toString()
  );
}

/**
 * جلب تسديدات الآجل لوردية معينة
 * هذه هي المبالغ التي يدفعها العملاء لتسديد فواتيرهم الآجلة
 */
async function getShiftCreditPayments(shiftId: string): Promise<any[]> {
  const allPayments = await db.getAll<any>("payments");
  return allPayments.filter(
    (p) => p.shiftId === shiftId || p.shiftId === shiftId.toString()
  );
}

/**
 * حساب تفصيل طرق الدفع من الفواتير
 * ملاحظة: الفواتير الآجلة لا تُحسب في طرق الدفع لأنها ليست مبيعات نقدية
 * المدفوعات الجزئية للآجل تُحسب في تسديدات الآجل بشكل منفصل
 */
export function calculatePaymentMethodBreakdown(
  invoices: any[],
  paymentMethods: any[]
): Record<string, { name: string; amount: number; type: string }> {
  const breakdown: Record<
    string,
    { name: string; amount: number; type: string }
  > = {};

  // تهيئة جميع طرق الدفع بقيمة 0
  paymentMethods.forEach((method) => {
    breakdown[method.id] = {
      name: method.name,
      amount: 0,
      type: method.type || "other",
    };
  });

  // حساب المبلغ لكل طريقة دفع - فقط الفواتير غير الآجلة
  invoices.forEach((inv) => {
    // الفواتير الآجلة لا تدخل في حسابات طرق الدفع
    // لأن مبلغها لم يُحصّل كاملاً - المدفوعات الجزئية تُحسب في مكان آخر
    if (inv.paymentType === "credit") {
      return; // تخطي الفواتير الآجلة
    }

    // النظام الجديد - paymentMethodAmounts
    if (
      inv.paymentMethodAmounts &&
      Object.keys(inv.paymentMethodAmounts).length > 0
    ) {
      Object.entries(inv.paymentMethodAmounts).forEach(
        ([methodId, amount]: [string, any]) => {
          let amountValue = parseFloat(amount) || 0;

          // معالجة الداتا القديمة: لو الفاتورة نقدية وطريقة الدفع متحددة لكن المبلغ = 0
          if (amountValue === 0 && inv.paymentType === "cash") {
            amountValue = inv.total || 0;
          }

          // معالجة default-payment-cash القديمة
          if (amountValue === 0 && methodId === "default-payment-cash") {
            amountValue = inv.total || 0;
          }

          if (breakdown[methodId]) {
            breakdown[methodId].amount += amountValue;
          } else {
            const method = paymentMethods.find((pm: any) => pm.id === methodId || pm.id === methodId.toString());
            breakdown[methodId] = {
              name: method?.name || methodId,
              amount: amountValue,
              type: method?.type || "other",
            };
          }
        }
      );
    }
    // النظام القديم - paymentType فقط
    else if (inv.paymentType) {
      const amount = inv.total || 0;
      const cashMethod = paymentMethods.find((pm) => pm.type === "cash");

      if (
        (inv.paymentType === "cash" || inv.paymentType === "نقدي") &&
        cashMethod
      ) {
        breakdown[cashMethod.id].amount += amount;
      }
    }
    // لا يوجد معلومات دفع - اعتبارها نقدي افتراضياً
    else {
      const cashMethod = paymentMethods.find((pm) => pm.type === "cash");
      if (cashMethod) {
        breakdown[cashMethod.id].amount += inv.total || 0;
      }
    }
  });

  return breakdown;
}

// ==================== Main Calculation Functions ====================

/**
 * حساب مبيعات الوردية بالكامل
 * يشمل المبيعات + تسديدات الآجل من رصيد العميل
 */
export async function calculateShiftSales(
  shiftId: string
): Promise<ShiftSalesCalculation> {
  await db.init();

  const invoices = await getShiftInvoices(shiftId);
  const paymentMethods = await db.getAll<any>("paymentMethods");
  const creditPayments = await getShiftCreditPayments(shiftId);

  // حساب الإجماليات
  const totalSales = invoices.reduce((sum, inv) => sum + (inv.total || 0), 0);
  const totalInvoices = invoices.length;

  // حساب تفصيل طرق الدفع من الفواتير
  const paymentMethodBreakdown = calculatePaymentMethodBreakdown(
    invoices,
    paymentMethods
  );

  // إضافة تسديدات الآجل (من رصيد العميل) لكل طريقة دفع
  // هذا يضمن ظهورها في تقرير Z
  creditPayments.forEach((payment) => {
    const methodId = payment.paymentMethodId || payment.paymentMethod;
    const amount = payment.amount || 0;

    if (methodId && amount > 0) {
      // البحث عن طريقة الدفع
      const method = paymentMethods.find((pm: any) =>
        pm.id === methodId || pm.id === methodId.toString() || pm.type === methodId
      );

      if (method && paymentMethodBreakdown[method.id]) {
        paymentMethodBreakdown[method.id].amount += amount;
      } else if (method) {
        paymentMethodBreakdown[method.id] = {
          name: method.name,
          amount: amount,
          type: method.type || "other",
        };
      } else {
        // طريقة دفع غير معروفة - نضيفها للنقدي افتراضياً
        const cashMethod = paymentMethods.find((pm: any) => pm.type === "cash");
        if (cashMethod && paymentMethodBreakdown[cashMethod.id]) {
          paymentMethodBreakdown[cashMethod.id].amount += amount;
        }
      }
    }
  });

  // حساب المبيعات حسب الفئة (cash/card/wallet)
  let cashSales = 0;
  let cardSales = 0;
  let walletSales = 0;

  Object.values(paymentMethodBreakdown).forEach((data) => {
    const category = categorizePaymentMethod({ type: data.type });
    switch (category) {
      case "cash":
        cashSales += data.amount;
        break;
      case "card":
        cardSales += data.amount;
        break;
      case "wallet":
        walletSales += data.amount;
        break;
    }
  });

  // حساب المرتجعات الفعلية من جدول salesReturns
  const salesReturns = await getShiftSalesReturns(shiftId);
  const allInvoices = await db.getAll<any>("invoices");

  let returns = 0;
  let cashReturns = 0; // مرتجعات الفواتير النقدية
  let creditReturns = 0; // مرتجعات الفواتير الآجلة

  salesReturns.forEach((ret) => {
    const retTotal = ret.total || 0;
    returns += retTotal;

    // البحث عن الفاتورة الأصلية لتحديد نوع الدفع
    const originalInvoice = allInvoices.find(
      (inv: any) => inv.id === ret.originalInvoiceId
    );

    if (originalInvoice?.paymentType === "credit") {
      // مرتجع فاتورة آجل - العميل لم يدفع أصلاً فلا يخصم من النقدي
      creditReturns += retTotal;
    } else {
      // مرتجع فاتورة نقدية - يخصم من النقدي
      cashReturns += retTotal;
    }
  });

  // إنشاء breakdown خاص بتسديدات الآجل فقط (للعرض في تقرير Z)
  const creditPaymentsBreakdown: Record<string, { name: string; amount: number; type: string }> = {};
  creditPayments.forEach((payment) => {
    const methodId = payment.paymentMethodId || payment.paymentMethod;
    const amount = payment.amount || 0;

    if (methodId && amount > 0) {
      const method = paymentMethods.find((pm: any) =>
        pm.id === methodId || pm.id === methodId.toString() || pm.type === methodId
      );

      if (method) {
        if (creditPaymentsBreakdown[method.id]) {
          creditPaymentsBreakdown[method.id].amount += amount;
        } else {
          creditPaymentsBreakdown[method.id] = {
            name: method.name,
            amount: amount,
            type: method.type || "other",
          };
        }
      }
    }
  });

  // حساب إجمالي تسديدات الآجل
  const totalCreditPayments = creditPayments.reduce((sum, p) => sum + (p.amount || 0), 0);

  return {
    totalSales,
    totalInvoices,
    cashSales,
    cardSales,
    walletSales,
    returns,
    cashReturns,
    creditReturns,
    paymentMethodBreakdown,
    creditPaymentsBreakdown,
    totalCreditPayments,
  };
}

/**
 * حساب النقدية المتوقعة للوردية
 */
export async function calculateExpectedCash(
  shiftId: string
): Promise<ExpectedCashCalculation> {
  await db.init();

  const shift = await db.get<any>("shifts", shiftId.toString());
  if (!shift) {
    throw new Error("الوردية غير موجودة");
  }

  // جلب البيانات
  const sales = await calculateShiftSales(shiftId);
  const expenses = await getShiftExpenses(shiftId);
  const movements = await getShiftCashMovements(shiftId);
  const creditPayments = await getShiftCreditPayments(shiftId);

  // حساب الحركات النقدية
  const cashIn = movements
    .filter((m) => m.type === "in")
    .reduce((sum, m) => sum + m.amount, 0);

  const cashOut = movements
    .filter((m) => m.type === "out")
    .reduce((sum, m) => sum + m.amount, 0);

  // حساب المصروفات
  const totalExpenses = expenses.reduce((sum, e) => sum + e.amount, 0);

  // حساب تسديدات الآجل النقدية
  // فقط التسديدات التي تمت بالنقد تُضاف للنقدية المتوقعة
  const creditPaymentsCash = creditPayments
    .filter((p) => p.paymentMethod === "cash")
    .reduce((sum, p) => sum + p.amount, 0);

  // المعادلة الموحدة للنقدية المتوقعة:
  // النقدية المتوقعة = الرصيد الافتتاحي + المبيعات النقدية + الإيداعات - السحوبات - المصروفات - المرتجعات النقدية فقط + تسديدات الآجل النقدية
  // ملاحظة: لا نخصم مرتجعات الفواتير الآجلة لأن العميل لم يدفع أصلاً
  const expectedCash =
    shift.startingCash +
    sales.cashSales +
    cashIn -
    cashOut -
    totalExpenses -
    sales.cashReturns + // فقط مرتجعات الفواتير النقدية
    creditPaymentsCash;

  return {
    startingCash: shift.startingCash,
    salesCash: sales.cashSales,
    cashIn,
    cashOut,
    expenses: totalExpenses,
    returns: sales.returns,
    cashReturns: sales.cashReturns,
    creditReturns: sales.creditReturns,
    expectedCash,
    expensesList: expenses,
    creditPaymentsCash, // إضافة تسديدات الآجل للنتيجة
  };
}

/**
 * حساب ملخص مبيعات يوم معين
 */
export async function calculateDailySummary(
  date?: Date
): Promise<DailySummaryCalculation> {
  await db.init();

  const targetDate = date || new Date();
  targetDate.setHours(0, 0, 0, 0);

  // جلب البيانات
  const allInvoices = await db.getAll<any>("invoices");
  const allExpenses = await db.getAll<any>("expenseItems");
  const allReturns = await db.getAll<any>("salesReturns");
  const paymentMethods = await db.getAll<any>("paymentMethods");

  // تصفية البيانات اليومية
  const todayInvoices = allInvoices.filter((inv) => {
    const invDate = new Date(inv.createdAt);
    invDate.setHours(0, 0, 0, 0);
    return invDate.getTime() === targetDate.getTime();
  });

  const todayExpenses = allExpenses.filter((exp) => {
    // تحقق من وجود createdAt
    if (!exp.createdAt) {
      console.warn("⚠️ Expense without createdAt:", exp);
      return false;
    }
    const expDate = new Date(exp.createdAt);
    expDate.setHours(0, 0, 0, 0);
    return expDate.getTime() === targetDate.getTime();
  });

  const todayReturns = allReturns.filter((ret) => {
    const retDate = new Date(ret.createdAt);
    retDate.setHours(0, 0, 0, 0);
    return retDate.getTime() === targetDate.getTime();
  });

  // الحسابات
  const totalSales = todayInvoices.reduce(
    (sum, inv) => sum + (inv.total || 0),
    0
  );
  const totalExpenses = todayExpenses.reduce(
    (sum, exp) => sum + (exp.amount || 0),
    0
  );
  const totalReturns = todayReturns.reduce(
    (sum, ret) => sum + (ret.total || 0),
    0
  );

  // تصنيف المرتجعات حسب نوع الفاتورة الأصلية
  const allInvoicesForReturns = await db.getAll<any>("invoices");
  let cashReturns = 0;
  let creditReturns = 0;

  todayReturns.forEach((ret) => {
    const retTotal = ret.total || 0;
    const originalInvoice = allInvoicesForReturns.find(
      (inv: any) => inv.id === ret.originalInvoiceId
    );

    if (originalInvoice?.paymentType === "credit") {
      creditReturns += retTotal;
    } else {
      cashReturns += retTotal;
    }
  });

  // حساب الآجل (الفواتير الآجلة - المبلغ الأصلي ناقص المدفوعات فقط)
  // لا نستخدم remainingAmount لأن المرتجعات تغيره وبالتالي نعد الآجل مرتين
  const creditInvoices = todayInvoices.filter(
    (inv) => inv.paymentType === "credit"
  );
  const creditInvoiceCount = creditInvoices.length;
  // الآجل = مجموع مبالغ الفواتير الآجلة - المدفوعات عليها
  const totalCredit = creditInvoices.reduce(
    (sum, inv) => {
      const invoiceTotal = inv.total || 0;
      const paidAmount = inv.paidAmount || 0;
      return sum + (invoiceTotal - paidAmount);
    },
    0
  );

  // تسديدات الآجل المستلمة اليوم
  const allPayments = await db.getAll<any>("payments");
  const todayPayments = allPayments.filter((payment) => {
    if (!payment.createdAt) return false;
    const payDate = new Date(payment.createdAt);
    payDate.setHours(0, 0, 0, 0);
    return payDate.getTime() === targetDate.getTime();
  });
  const creditPaymentsReceived = todayPayments.reduce(
    (sum, p) => sum + (p.amount || 0),
    0
  );

  // تفصيل طرق الدفع
  const paymentMethodBreakdown = calculatePaymentMethodBreakdown(
    todayInvoices,
    paymentMethods
  );

  // تحويل للصيغة المطلوبة (بدون type)
  const paymentMethodSales: Record<string, { name: string; amount: number }> =
    {};
  Object.entries(paymentMethodBreakdown).forEach(([id, data]) => {
    paymentMethodSales[id] = {
      name: data.name,
      amount: data.amount,
    };
  });

  // حساب النقدية الفعلية: مبيعات نقدية فقط - مرتجعات نقدية - مصروفات + تسديدات آجل
  const cashMethod = paymentMethods.find((pm: any) => pm.type === "cash");
  const cashMethodSales = cashMethod ? (paymentMethodBreakdown[cashMethod.id]?.amount || 0) : 0;
  const actualCash = cashMethodSales - cashReturns - totalExpenses + creditPaymentsReceived;

  return {
    date: targetDate.toISOString(),
    invoiceCount: todayInvoices.length,
    totalSales,
    totalExpenses,
    totalReturns,
    cashReturns,
    creditReturns,
    totalCredit,
    creditInvoiceCount,
    creditPaymentsReceived,
    // صافي الربح:
    // المبيعات الإجمالية - المصروفات - المرتجعات النقدية - مبلغ الآجل المتبقي (غير المحصّل) + تسديدات الآجل
    // ملاحظة: مرتجعات الآجل لا تُخصم لأنها بالفعل تقلل رصيد الآجل المتبقي (totalCredit)
    // فلو خصمناها هنا هنكون عديناها مرتين
    netProfit: totalSales - totalExpenses - cashReturns - totalCredit + creditPaymentsReceived,
    actualCash,
    paymentMethodSales,
  };
}

/**
 * حساب إجماليات التقارير
 */
export function calculateReportTotals(
  invoices: any[],
  expenses: any[],
  returns: any[]
): ReportTotals {
  const totalSales = invoices.reduce((sum, inv) => sum + (inv.total || 0), 0);
  const totalExpenses = expenses.reduce(
    (sum, exp) => sum + (exp.amount || 0),
    0
  );
  const totalReturns = returns.reduce((sum, ret) => sum + (ret.total || 0), 0);

  const netSales = totalSales - totalReturns;
  const netProfit = netSales - totalExpenses;

  return {
    totalSales,
    totalExpenses,
    totalReturns,
    netSales,
    netProfit,
  };
}
