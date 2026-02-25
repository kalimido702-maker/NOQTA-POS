import { useState, useEffect } from "react";
import { POSHeader } from "@/components/POS/POSHeader";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Textarea } from "@/components/ui/textarea";
import { RadioGroup, RadioGroupItem } from "@/components/ui/radio-group";
import {
    Table,
    TableBody,
    TableCell,
    TableHead,
    TableHeader,
    TableRow,
} from "@/components/ui/table";
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs";
import { Badge } from "@/components/ui/badge";
import {
    ArrowUpCircle,
    ArrowDownCircle,
    Wallet,
    Banknote,
    Calendar,
    FileText,
} from "lucide-react";
import { db, CashTransaction } from "@/shared/lib/indexedDB";
import { useAuth } from "@/contexts/AuthContext";
import { useSettingsContext } from "@/contexts/SettingsContext";
import { toast } from "sonner";

const FinancialTransactions = () => {
    const { can, user } = useAuth();
    const { getSetting } = useSettingsContext();
    const currency = getSetting("currency") || "EGP";

    const [transactions, setTransactions] = useState<CashTransaction[]>([]);
    const [loading, setLoading] = useState(true);
    const [activeTab, setActiveTab] = useState<"cash" | "wallet">("cash");

    // Form state
    const [formDate, setFormDate] = useState(new Date().toISOString().split("T")[0]);
    const [formType, setFormType] = useState<"deposit" | "withdraw">("deposit");
    const [formAmount, setFormAmount] = useState("");
    const [formDescription, setFormDescription] = useState("");
    const [formCustomer, setFormCustomer] = useState("");
    const [submitting, setSubmitting] = useState(false);

    // Filter state
    const [filterDateFrom, setFilterDateFrom] = useState("");
    const [filterDateTo, setFilterDateTo] = useState("");

    useEffect(() => {
        loadTransactions();
    }, []);

    const loadTransactions = async () => {
        setLoading(true);
        try {
            await db.init();
            const allTransactions = await db.getAll<CashTransaction>("cashTransactions");
            // Sort by date descending
            allTransactions.sort(
                (a, b) => new Date(b.createdAt).getTime() - new Date(a.createdAt).getTime()
            );
            setTransactions(allTransactions);
        } catch (error) {
            console.error("Error loading transactions:", error);
            toast.error("فشل تحميل المعاملات");
        } finally {
            setLoading(false);
        }
    };

    const formatCurrency = (amount: number) => {
        return new Intl.NumberFormat("ar-EG", {
            minimumFractionDigits: 1,
            maximumFractionDigits: 1,
        }).format(amount);
    };

    const formatDate = (date: string) => {
        return new Date(date).toLocaleString("ar-EG", {
            dateStyle: "medium",
            timeStyle: "short",
        });
    };

    // Calculate balances
    const calculateBalance = (category: "cash" | "wallet") => {
        return transactions
            .filter((t) => t.category === category)
            .reduce((balance, t) => {
                return t.type === "deposit" ? balance + t.amount : balance - t.amount;
            }, 0);
    };

    const cashBalance = calculateBalance("cash");
    const walletBalance = calculateBalance("wallet");

    // Filter transactions by category and date
    const filteredTransactions = transactions.filter((t) => {
        // Filter by category
        if (t.category !== activeTab) return false;

        // Filter by date range
        if (filterDateFrom) {
            const fromDate = new Date(filterDateFrom);
            fromDate.setHours(0, 0, 0, 0);
            const txDate = new Date(t.date);
            if (txDate < fromDate) return false;
        }
        if (filterDateTo) {
            const toDate = new Date(filterDateTo);
            toDate.setHours(23, 59, 59, 999);
            const txDate = new Date(t.date);
            if (txDate > toDate) return false;
        }

        return true;
    });

    // Calculate running balance for display
    const getTransactionsWithBalance = () => {
        const filtered = [...filteredTransactions].reverse();
        let runningBalance = 0;
        const withBalance = filtered.map((t) => {
            runningBalance = t.type === "deposit"
                ? runningBalance + t.amount
                : runningBalance - t.amount;
            return { ...t, runningBalance };
        });
        return withBalance.reverse();
    };

    const transactionsWithBalance = getTransactionsWithBalance();

    // حساب إجمالي الإيداعات والسحوبات للمعاملات المفلترة
    const totalDeposits = filteredTransactions
        .filter(t => t.type === "deposit")
        .reduce((sum, t) => sum + t.amount, 0);
    const totalWithdrawals = filteredTransactions
        .filter(t => t.type === "withdraw")
        .reduce((sum, t) => sum + t.amount, 0);

    const handleSubmit = async (e: React.FormEvent) => {
        e.preventDefault();

        const amount = parseFloat(formAmount);
        if (!amount || amount <= 0) {
            toast.error("يرجى إدخال مبلغ صحيح");
            return;
        }

        setSubmitting(true);
        try {
            const currentBalance = activeTab === "cash" ? cashBalance : walletBalance;
            const newBalance = formType === "deposit"
                ? currentBalance + amount
                : currentBalance - amount;

            const transaction: CashTransaction = {
                id: `ct_${Date.now()}`,
                type: formType,
                category: activeTab,
                amount,
                balanceAfter: newBalance,
                description: formDescription || (formType === "deposit" ? "إيداع" : "سحب"),
                customerOrSupplier: formCustomer || undefined,
                date: formDate,
                userId: user?.id || "",
                userName: user?.name || user?.username || "غير محدد",
                createdAt: new Date().toISOString(),
            };

            await db.add("cashTransactions", transaction);
            toast.success(formType === "deposit" ? "تم الإيداع بنجاح" : "تم السحب بنجاح");

            // Reset form
            setFormAmount("");
            setFormDescription("");
            setFormCustomer("");
            setFormType("deposit");

            // Reload transactions
            loadTransactions();
        } catch (error) {
            console.error("Error saving transaction:", error);
            toast.error("حدث خطأ أثناء الحفظ");
        } finally {
            setSubmitting(false);
        }
    };

    // Print report function
    const handlePrintReport = () => {
        const printWindow = window.open("", "_blank");
        if (!printWindow) {
            toast.error("فشل في فتح نافذة الطباعة");
            return;
        }

        const currentTransactions = transactionsWithBalance;
        const balance = activeTab === "cash" ? cashBalance : walletBalance;
        const title = activeTab === "cash" ? "تقرير الخزينة" : "تقرير الحساب البنكي";

        const dateRange = filterDateFrom || filterDateTo
            ? `(${filterDateFrom || "البداية"} - ${filterDateTo || "الآن"})`
            : "(جميع الفترات)";

        printWindow.document.write(`
            <!DOCTYPE html>
            <html dir="rtl">
            <head>
                <meta charset="UTF-8">
                <title>${title}</title>
                <style>
                    body { font-family: Arial, sans-serif; margin: 20px; direction: rtl; }
                    h1 { text-align: center; margin-bottom: 5px; }
                    .date-range { text-align: center; color: #666; margin-bottom: 20px; }
                    .summary { display: flex; justify-content: space-around; margin-bottom: 20px; padding: 15px; background: #f5f5f5; border-radius: 8px; }
                    .summary-item { text-align: center; }
                    .summary-label { font-size: 12px; color: #666; }
                    .summary-value { font-size: 18px; font-weight: bold; }
                    .deposits { color: #16a34a; }
                    .withdrawals { color: #dc2626; }
                    .balance { color: #2563eb; }
                    table { width: 100%; border-collapse: collapse; margin-top: 20px; }
                    th, td { border: 1px solid #ddd; padding: 8px; text-align: right; font-size: 12px; }
                    th { background: #f0f0f0; font-weight: bold; }
                    .amount-deposit { color: #16a34a; }
                    .amount-withdraw { color: #dc2626; }
                    .print-date { text-align: center; margin-top: 20px; font-size: 10px; color: #999; }
                    @media print { body { -webkit-print-color-adjust: exact; print-color-adjust: exact; } }
                </style>
            </head>
            <body>
                <h1>${title}</h1>
                <div class="date-range">${dateRange}</div>
                
                <div class="summary">
                    <div class="summary-item">
                        <div class="summary-label">إجمالي الإيداعات</div>
                        <div class="summary-value deposits">+${formatCurrency(totalDeposits)} ${currency}</div>
                    </div>
                    <div class="summary-item">
                        <div class="summary-label">إجمالي السحوبات</div>
                        <div class="summary-value withdrawals">-${formatCurrency(totalWithdrawals)} ${currency}</div>
                    </div>
                    <div class="summary-item">
                        <div class="summary-label">الرصيد الحالي</div>
                        <div class="summary-value balance">${formatCurrency(balance)} ${currency}</div>
                    </div>
                </div>

                <table>
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>العملية</th>
                            ${activeTab === "wallet" ? "<th>طريقة الدفع</th>" : ""}
                            <th>عميل / مورد</th>
                            <th>المبلغ</th>
                            <th>الرصيد بعد</th>
                            <th>التاريخ</th>
                            <th>ملاحظات</th>
                        </tr>
                    </thead>
                    <tbody>
                        ${currentTransactions.map((t, i) => `
                            <tr>
                                <td>${i + 1}</td>
                                <td>${t.type === "deposit" ? "إيداع" : "سحب"}</td>
                                ${activeTab === "wallet" ? `<td>${t.paymentMethodName || "-"}</td>` : ""}
                                <td>${t.customerOrSupplier || "-"}</td>
                                <td class="${t.type === "deposit" ? "amount-deposit" : "amount-withdraw"}">
                                    ${t.type === "deposit" ? "+" : "-"}${formatCurrency(t.amount)} ${currency}
                                </td>
                                <td>${formatCurrency(t.runningBalance)}</td>
                                <td>${formatDate(t.date)}</td>
                                <td>${t.description || "-"}</td>
                            </tr>
                        `).join("")}
                    </tbody>
                </table>

                <div class="print-date">تم الطباعة: ${new Date().toLocaleString("ar-EG")}</div>
            </body>
            </html>
        `);

        printWindow.document.close();
        printWindow.focus();
        setTimeout(() => {
            printWindow.print();
        }, 250);
    };

    if (!can("transactions", "view")) {
        return (
            <div className="min-h-screen bg-background" dir="rtl">
                <POSHeader />
                <div className="container mx-auto p-6">
                    <Card className="p-8 text-center">
                        <h2 className="text-2xl font-bold mb-4">غير مصرح</h2>
                        <p className="text-muted-foreground">
                            ليس لديك صلاحية عرض المعاملات المالية
                        </p>
                    </Card>
                </div>
            </div>
        );
    }

    return (
        <div className="min-h-screen bg-background" dir="rtl">
            <POSHeader />
            <div className="container mx-auto p-4">
                {/* Header */}
                <div className="flex items-center justify-between mb-4">
                    <h1 className="text-2xl font-bold">المعاملات المالية</h1>
                    <Button variant="outline" size="sm" onClick={handlePrintReport}>
                        <FileText className="h-4 w-4 ml-2" />
                        طباعة التقرير
                    </Button>
                </div>

                {/* Tabs for Cash / Wallet */}
                <Tabs value={activeTab} onValueChange={(v) => setActiveTab(v as "cash" | "wallet")}>
                    <TabsList className="grid w-full max-w-md grid-cols-2 mb-4">
                        <TabsTrigger value="cash" className="flex items-center gap-2">
                            <Banknote className="h-4 w-4" />
                            الخزينة
                        </TabsTrigger>
                        <TabsTrigger value="wallet" className="flex items-center gap-2">
                            <Wallet className="h-4 w-4" />
                            الحساب البنكي
                        </TabsTrigger>
                    </TabsList>

                    {/* Date Filter */}
                    <Card className="mb-4">
                        <CardContent className="py-3">
                            <div className="flex flex-wrap items-center gap-4">
                                <div className="flex items-center gap-2">
                                    <Label className="whitespace-nowrap">من:</Label>
                                    <Input
                                        type="date"
                                        value={filterDateFrom}
                                        onChange={(e) => setFilterDateFrom(e.target.value)}
                                        className="w-40"
                                    />
                                </div>
                                <div className="flex items-center gap-2">
                                    <Label className="whitespace-nowrap">إلى:</Label>
                                    <Input
                                        type="date"
                                        value={filterDateTo}
                                        onChange={(e) => setFilterDateTo(e.target.value)}
                                        className="w-40"
                                    />
                                </div>
                                {(filterDateFrom || filterDateTo) && (
                                    <Button
                                        variant="ghost"
                                        size="sm"
                                        onClick={() => {
                                            setFilterDateFrom("");
                                            setFilterDateTo("");
                                        }}
                                    >
                                        مسح الفلتر
                                    </Button>
                                )}
                                <div className="mr-auto flex gap-4 text-sm">
                                    <Badge variant="outline" className="bg-green-50 text-green-700 px-3 py-1">
                                        إجمالي الإيداع: {formatCurrency(totalDeposits)}
                                    </Badge>
                                    <Badge variant="outline" className="bg-red-50 text-red-700 px-3 py-1">
                                        إجمالي الصرف: {formatCurrency(totalWithdrawals)}
                                    </Badge>
                                    <Badge variant="outline" className="bg-blue-50 text-blue-700 px-3 py-1">
                                        الصافي: {formatCurrency(totalDeposits - totalWithdrawals)}
                                    </Badge>
                                </div>
                            </div>
                        </CardContent>
                    </Card>

                    <div className="grid grid-cols-1 lg:grid-cols-3 gap-4">
                        {/* Main Content - Transactions Table */}
                        <div className="lg:col-span-2">
                            <TabsContent value="cash" className="mt-0">
                                <TransactionTable
                                    title="الخزينة"
                                    balance={cashBalance}
                                    transactions={transactionsWithBalance}
                                    loading={loading}
                                    formatCurrency={formatCurrency}
                                    formatDate={formatDate}
                                    currency={currency}
                                    showPaymentMethod={true}
                                    totalDeposits={totalDeposits}
                                    totalWithdrawals={totalWithdrawals}
                                />
                            </TabsContent>
                            <TabsContent value="wallet" className="mt-0">
                                <TransactionTable
                                    title="الحساب البنكي"
                                    balance={walletBalance}
                                    transactions={transactionsWithBalance}
                                    loading={loading}
                                    formatCurrency={formatCurrency}
                                    formatDate={formatDate}
                                    currency={currency}
                                    showPaymentMethod={true}
                                    totalDeposits={totalDeposits}
                                    totalWithdrawals={totalWithdrawals}
                                />
                            </TabsContent>
                        </div>

                        {/* Sidebar - Add Transaction Form */}
                        <div className="lg:col-span-1">
                            <Card>
                                <CardHeader className="pb-3">
                                    <CardTitle className="text-lg">
                                        {activeTab === "cash" ? "إضافة إلى الخزينة" : "إضافة إلى الحساب البنكي"}
                                    </CardTitle>
                                </CardHeader>
                                <CardContent>
                                    <form onSubmit={handleSubmit} className="space-y-4">
                                        {/* Date */}
                                        <div className="space-y-2">
                                            <div className="flex items-center gap-2">
                                                <Calendar className="h-4 w-4 text-muted-foreground" />
                                                <Input
                                                    type="date"
                                                    value={formDate}
                                                    onChange={(e) => setFormDate(e.target.value)}
                                                />
                                            </div>
                                        </div>

                                        {/* Type Radio */}
                                        <RadioGroup
                                            value={formType}
                                            onValueChange={(v) => setFormType(v as "deposit" | "withdraw")}
                                            className="flex gap-4"
                                        >
                                            <div className="flex items-center space-x-2 space-x-reverse">
                                                <RadioGroupItem value="deposit" id="deposit" />
                                                <Label htmlFor="deposit" className="cursor-pointer">
                                                    {activeTab === "cash" ? "إضافة للخزينة" : "إضافة للحساب البنكي"}
                                                </Label>
                                            </div>
                                            <div className="flex items-center space-x-2 space-x-reverse">
                                                <RadioGroupItem value="withdraw" id="withdraw" />
                                                <Label htmlFor="withdraw" className="cursor-pointer">
                                                    {activeTab === "cash" ? "صرف من الخزينة" : "صرف من الحساب البنكي"}
                                                </Label>
                                            </div>
                                        </RadioGroup>

                                        {/* Amount */}
                                        <div className="space-y-2">
                                            <Label>المبلغ</Label>
                                            <Input
                                                type="number"
                                                min="0"
                                                step="0.01"
                                                placeholder="أدخل المبلغ"
                                                value={formAmount}
                                                onChange={(e) => setFormAmount(e.target.value)}
                                                className="text-lg"
                                            />
                                        </div>

                                        {/* Customer/Supplier (optional) */}
                                        <div className="space-y-2">
                                            <Label>عميل / مورد</Label>
                                            <Input
                                                placeholder="اختياري"
                                                value={formCustomer}
                                                onChange={(e) => setFormCustomer(e.target.value)}
                                            />
                                        </div>

                                        {/* Description */}
                                        <div className="space-y-2">
                                            <Label>الملاحظات</Label>
                                            <Textarea
                                                placeholder="ملاحظات..."
                                                value={formDescription}
                                                onChange={(e) => setFormDescription(e.target.value)}
                                                rows={2}
                                            />
                                        </div>

                                        {/* Submit Button */}
                                        <Button
                                            type="submit"
                                            className="w-full"
                                            disabled={submitting || !formAmount}
                                        >
                                            {submitting ? "جاري الحفظ..." : "حفظ البيانات"}
                                        </Button>
                                    </form>
                                </CardContent>
                            </Card>
                        </div>
                    </div>
                </Tabs>
            </div>
        </div>
    );
};

// Transaction Table Component
interface TransactionTableProps {
    title: string;
    balance: number;
    transactions: (CashTransaction & { runningBalance: number })[];
    loading: boolean;
    formatCurrency: (amount: number) => string;
    formatDate: (date: string) => string;
    currency: string;
    showPaymentMethod?: boolean;
    totalDeposits?: number;
    totalWithdrawals?: number;
}

const TransactionTable = ({
    title,
    balance,
    transactions,
    loading,
    formatCurrency,
    formatDate,
    currency,
    showPaymentMethod = false,
    totalDeposits = 0,
    totalWithdrawals = 0,
}: TransactionTableProps) => {
    // حساب مجاميع طرق الدفع
    const paymentMethodTotals = transactions.reduce((acc, t) => {
        if (t.paymentMethodName) {
            if (!acc[t.paymentMethodName]) {
                acc[t.paymentMethodName] = { deposits: 0, withdrawals: 0 };
            }
            if (t.type === "deposit") {
                acc[t.paymentMethodName].deposits += t.amount;
            } else {
                acc[t.paymentMethodName].withdrawals += t.amount;
            }
        } else {
            const key = "أخرى";
            if (!acc[key]) {
                acc[key] = { deposits: 0, withdrawals: 0 };
            }
            if (t.type === "deposit") {
                acc[key].deposits += t.amount;
            } else {
                acc[key].withdrawals += t.amount;
            }
        }
        return acc;
    }, {} as Record<string, { deposits: number; withdrawals: number }>);

    return (
        <Card>
            <CardHeader className="pb-3">
                <div className="flex items-center justify-between">
                    <CardTitle className="text-lg">{title}</CardTitle>
                    <Badge
                        variant={balance >= 0 ? "default" : "destructive"}
                        className="text-lg px-4 py-1"
                    >
                        {formatCurrency(balance)}
                    </Badge>
                </div>
            </CardHeader>
            <CardContent>
                {loading ? (
                    <div className="text-center py-8">
                        <div className="animate-spin rounded-full h-8 w-8 border-b-2 border-primary mx-auto mb-2"></div>
                        جاري التحميل...
                    </div>
                ) : (
                    <>
                        <div className="max-h-[50vh] overflow-y-auto">
                            <Table>
                                <TableHeader>
                                    <TableRow>
                                        <TableHead className="text-right w-12">#</TableHead>
                                        <TableHead className="text-right">العملية</TableHead>
                                        {showPaymentMethod && (
                                            <TableHead className="text-right">طريقة الدفع</TableHead>
                                        )}
                                        <TableHead className="text-right">عميل / مورد</TableHead>
                                        <TableHead className="text-right">المبلغ</TableHead>
                                        <TableHead className="text-right">المتبقي بعد</TableHead>
                                        <TableHead className="text-right">التاريخ</TableHead>
                                        <TableHead className="text-right">ملاحظات</TableHead>
                                        <TableHead className="text-right">الموظف</TableHead>
                                    </TableRow>
                                </TableHeader>
                                <TableBody>
                                    {transactions.length === 0 ? (
                                        <TableRow>
                                            <TableCell colSpan={showPaymentMethod ? 9 : 8} className="text-center text-gray-500 py-8">
                                                لا توجد معاملات
                                            </TableCell>
                                        </TableRow>
                                    ) : (
                                        transactions.map((transaction, index) => (
                                            <TableRow key={transaction.id}>
                                                <TableCell className="font-mono">
                                                    {transactions.length - index}
                                                </TableCell>
                                                <TableCell>
                                                    <div className="flex items-center gap-2">
                                                        {transaction.type === "deposit" ? (
                                                            <ArrowUpCircle className="h-4 w-4 text-green-600" />
                                                        ) : (
                                                            <ArrowDownCircle className="h-4 w-4 text-red-600" />
                                                        )}
                                                        <Badge
                                                            variant={transaction.type === "deposit" ? "default" : "destructive"}
                                                        >
                                                            {transaction.type === "deposit" ? "إيداع" : "سحب"}
                                                        </Badge>
                                                    </div>
                                                </TableCell>
                                                {showPaymentMethod && (
                                                    <TableCell>
                                                        <Badge variant="outline">
                                                            {transaction.paymentMethodName || "-"}
                                                        </Badge>
                                                    </TableCell>
                                                )}
                                                <TableCell>
                                                    {transaction.customerOrSupplier || "-"}
                                                </TableCell>
                                                <TableCell
                                                    className={`font-bold ${transaction.type === "deposit"
                                                        ? "text-green-600"
                                                        : "text-red-600"
                                                        }`}
                                                >
                                                    {transaction.type === "deposit" ? "+" : "-"}
                                                    {formatCurrency(transaction.amount)}
                                                </TableCell>
                                                <TableCell className="font-medium">
                                                    {formatCurrency(transaction.runningBalance)}
                                                </TableCell>
                                                <TableCell className="text-sm">
                                                    {formatDate(transaction.date)}
                                                </TableCell>
                                                <TableCell className="text-sm text-muted-foreground max-w-[150px] truncate">
                                                    {transaction.description}
                                                </TableCell>
                                                <TableCell className="text-sm">
                                                    {transaction.userName}
                                                </TableCell>
                                            </TableRow>
                                        ))
                                    )}
                                </TableBody>
                            </Table>
                        </div>

                        {/* ملخص طرق الدفع */}
                        {showPaymentMethod && Object.keys(paymentMethodTotals).length > 0 && (
                            <div className="mt-4 p-4 bg-muted/50 rounded-lg">
                                <h4 className="font-semibold mb-3">📊 ملخص طرق الدفع</h4>
                                <div className="space-y-2">
                                    {Object.entries(paymentMethodTotals).map(([method, totals]) => (
                                        <div key={method} className="flex items-center justify-between text-sm">
                                            <span className="font-medium">{method}</span>
                                            <div className="flex gap-4">
                                                <span className="text-green-600">
                                                    +{formatCurrency(totals.deposits)}
                                                </span>
                                                <span className="text-red-600">
                                                    -{formatCurrency(totals.withdrawals)}
                                                </span>
                                                <span className="font-bold">
                                                    = {formatCurrency(totals.deposits - totals.withdrawals)}
                                                </span>
                                            </div>
                                        </div>
                                    ))}
                                </div>
                            </div>
                        )}
                    </>
                )}
            </CardContent>
        </Card>
    );
};

export default FinancialTransactions;
