import { useState, useEffect, useMemo } from "react";
import { POSHeader } from "@/components/POS/POSHeader";
import { Card } from "@/components/ui/card";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Badge } from "@/components/ui/badge";
import { Textarea } from "@/components/ui/textarea";
import {
    Table,
    TableBody,
    TableCell,
    TableHead,
    TableHeader,
    TableRow,
} from "@/components/ui/table";
import {
    Dialog,
    DialogContent,
    DialogHeader,
    DialogTitle,
    DialogFooter,
} from "@/components/ui/dialog";
import {
    Select,
    SelectContent,
    SelectItem,
    SelectTrigger,
    SelectValue,
} from "@/components/ui/select";
import { Label } from "@/components/ui/label";
import {
    Search,
    Calendar,
    FileText,
    Package,
    CreditCard,
    DollarSign,
    User,
    RotateCcw,
    Printer,
    ChevronLeft,
    ChevronRight,
} from "lucide-react";
import { db, Invoice, Customer, PaymentMethod, SalesReturn, SalesReturnItem, Product, Shift } from "@/shared/lib/indexedDB";
import { useSettingsContext } from "@/contexts/SettingsContext";
import { useAuth } from "@/contexts/AuthContext";
import { toast } from "sonner";
import { printInvoiceReceipt, type InvoiceReceiptData, type InvoiceItem } from "@/lib/printing";

export default function Invoices() {
    const { getSetting } = useSettingsContext();
    const { user } = useAuth();
    const currency = getSetting("currency") || "EGP";

    const [invoices, setInvoices] = useState<Invoice[]>([]);
    const [customers, setCustomers] = useState<Customer[]>([]);
    const [paymentMethods, setPaymentMethods] = useState<PaymentMethod[]>([]);
    const [selectedInvoice, setSelectedInvoice] = useState<Invoice | null>(null);
    const [isDetailsOpen, setIsDetailsOpen] = useState(false);

    // Filters
    const [searchQuery, setSearchQuery] = useState("");
    const [dateFrom, setDateFrom] = useState("");
    const [dateTo, setDateTo] = useState("");
    const [paymentTypeFilter, setPaymentTypeFilter] = useState<string>("all");
    const [paymentStatusFilter, setPaymentStatusFilter] = useState<string>("all");

    // Return Dialog States
    const [isReturnDialogOpen, setIsReturnDialogOpen] = useState(false);
    const [returnInvoice, setReturnInvoice] = useState<Invoice | null>(null);
    const [returnItems, setReturnItems] = useState<(SalesReturnItem & { maxQuantity?: number })[]>([]);
    const [returnReason, setReturnReason] = useState("");
    const [refundMethod, setRefundMethod] = useState<"cash" | "credit" | "balance">("cash");

    // Pagination
    const [currentPage, setCurrentPage] = useState(1);
    const [itemsPerPage, setItemsPerPage] = useState(20);

    useEffect(() => {
        loadData();
    }, []);

    const loadData = async () => {
        const allInvoices = await db.getAll<Invoice>("invoices");
        // Sort by date descending
        const sortedInvoices = allInvoices.sort(
            (a, b) => new Date(b.createdAt).getTime() - new Date(a.createdAt).getTime()
        );
        setInvoices(sortedInvoices);

        const allCustomers = await db.getAll<Customer>("customers");
        setCustomers(allCustomers);

        const allMethods = await db.getAll<PaymentMethod>("paymentMethods");
        setPaymentMethods(allMethods);
    };

    const getCustomerName = (customerId?: string) => {
        if (!customerId) return "عميل نقدي";
        const customer = customers.find((c) => c.id === customerId);
        return customer?.name || "غير محدد";
    };

    const getPaymentMethodName = (methodId: string): string => {
        const method = paymentMethods.find((m) => m.id === methodId);
        return method?.name || methodId;
    };

    const formatDate = (dateString: string) => {
        return new Date(dateString).toLocaleDateString("ar-EG", {
            year: "numeric",
            month: "short",
            day: "numeric",
            hour: "2-digit",
            minute: "2-digit",
        });
    };

    // Filter invoices
    const filteredInvoices = useMemo(() => {
        return invoices.filter((invoice) => {
            // Search filter - بحث برقم الفاتورة أو اسم العميل أو اسم المنتج
            const searchLower = searchQuery.toLowerCase();
            const matchesSearch =
                searchQuery === "" ||
                invoice.id.toLowerCase().includes(searchLower) ||
                getCustomerName(invoice.customerId)
                    .toLowerCase()
                    .includes(searchLower) ||
                // البحث في المنتجات داخل الفاتورة
                invoice.items?.some((item) =>
                    item.productName?.toLowerCase().includes(searchLower)
                );

            // Date filters
            const invoiceDate = new Date(invoice.createdAt);
            const matchesDateFrom = dateFrom === "" || invoiceDate >= new Date(dateFrom);
            const matchesDateTo =
                dateTo === "" || invoiceDate <= new Date(dateTo + "T23:59:59");

            // Payment type filter
            const matchesPaymentType =
                paymentTypeFilter === "all" || invoice.paymentType === paymentTypeFilter;

            // Payment status filter - مع معالجة الداتا القديمة
            let actualStatus = invoice.paymentStatus;
            // الفاتورة النقدية الي ليها طريقة دفع بس paidAmount = 0 تعتبر مدفوعة
            const hasPaymentMethod = invoice.paymentMethodIds && invoice.paymentMethodIds.length > 0;
            const isCashInvoice = invoice.paymentType === "cash";
            if (isCashInvoice && hasPaymentMethod && (invoice.paidAmount || 0) === 0) {
                actualStatus = "paid";
            }
            const matchesPaymentStatus =
                paymentStatusFilter === "all" ||
                actualStatus === paymentStatusFilter;

            return (
                matchesSearch &&
                matchesDateFrom &&
                matchesDateTo &&
                matchesPaymentType &&
                matchesPaymentStatus
            );
        });
    }, [
        invoices,
        searchQuery,
        dateFrom,
        dateTo,
        paymentTypeFilter,
        paymentStatusFilter,
    ]);

    // Reset to first page when filters change
    useEffect(() => {
        setCurrentPage(1);
    }, [searchQuery, dateFrom, dateTo, paymentTypeFilter, paymentStatusFilter]);

    // Pagination calculations
    const totalPages = Math.ceil(filteredInvoices.length / itemsPerPage);
    const paginatedInvoices = useMemo(() => {
        const startIndex = (currentPage - 1) * itemsPerPage;
        return filteredInvoices.slice(startIndex, startIndex + itemsPerPage);
    }, [filteredInvoices, currentPage, itemsPerPage]);

    const openInvoiceDetails = (invoice: Invoice) => {
        setSelectedInvoice(invoice);
        setIsDetailsOpen(true);
    };

    const getStatusBadge = (invoice: Invoice) => {
        // معالجة الداتا القديمة: الفواتير النقدية الي ليها طريقة دفع بس paidAmount = 0
        // تعتبر مدفوعة بالكامل
        const hasPaymentMethod = invoice.paymentMethodIds && invoice.paymentMethodIds.length > 0;
        const isCashInvoice = invoice.paymentType === "cash";
        const isLegacyPaidCash = isCashInvoice && hasPaymentMethod && (invoice.paidAmount || 0) === 0;

        const actualStatus = isLegacyPaidCash ? "paid" : invoice.paymentStatus;

        if (actualStatus === "paid") {
            return <Badge className="bg-green-500">مدفوعة</Badge>;
        } else if (actualStatus === "partial") {
            return <Badge className="bg-yellow-500">دفع جزئي</Badge>;
        } else {
            return <Badge className="bg-red-500">غير مدفوعة</Badge>;
        }
    };

    const getPaymentTypeBadge = (invoice: Invoice) => {
        if (invoice.paymentType === "cash") {
            return <Badge variant="outline">نقدي</Badge>;
        } else if (invoice.paymentType === "credit") {
            return (
                <Badge variant="outline" className="border-orange-500 text-orange-600">
                    آجل
                </Badge>
            );
        } else if (invoice.paymentType === "installment") {
            return (
                <Badge variant="outline" className="border-purple-500 text-purple-600">
                    تقسيط
                </Badge>
            );
        }
        return null;
    };

    // دالة مساعدة لحساب المبلغ المدفوع الفعلي (للداتا القديمة)
    const getActualPaidAmount = (invoice: Invoice): number => {
        const hasPaymentMethod = invoice.paymentMethodIds && invoice.paymentMethodIds.length > 0;
        const isCashInvoice = invoice.paymentType === "cash";
        // لو فاتورة نقدية وليها طريقة دفع بس paidAmount = 0، يبقى مدفوعة بالكامل
        if (isCashInvoice && hasPaymentMethod && (invoice.paidAmount || 0) === 0) {
            return invoice.total || 0;
        }
        return invoice.paidAmount || 0;
    };

    // حساب المتبقي الفعلي
    const getActualRemainingAmount = (invoice: Invoice): number => {
        const actualPaid = getActualPaidAmount(invoice);
        return Math.max(0, (invoice.total || 0) - actualPaid);
    };

    // تنسيق العملة
    const formatCurrency = (amount: number) => `${amount.toFixed(2)} ${currency}`;

    // طباعة الفاتورة
    const handlePrintInvoice = async (invoice: Invoice) => {
        const storeName = getSetting("storeName") || "المتجر";
        const storeAddress = getSetting("storeAddress");
        const storePhone = getSetting("storePhone");

        const receiptData: InvoiceReceiptData = {
            invoiceNumber: invoice.id,
            date: new Date(invoice.createdAt).toLocaleDateString("ar-EG", {
                year: "numeric",
                month: "short",
                day: "numeric",
                hour: "2-digit",
                minute: "2-digit",
            }),
            customerName: getCustomerName(invoice.customerId),
            items: invoice.items.map((item): InvoiceItem => ({
                name: item.productName,
                quantity: item.quantity,
                price: item.price,
                total: item.total,
            })),
            subtotal: invoice.subtotal,
            discount: invoice.discount,
            tax: invoice.tax,
            total: invoice.total,
            paidAmount: getActualPaidAmount(invoice),
        };

        const result = await printInvoiceReceipt(receiptData, {
            storeName,
            storeAddress,
            storePhone,
            currency,
        });

        if (result.success) {
            toast.success("تمت طباعة الفاتورة بنجاح");
        } else {
            toast.error(result.error || "فشل في طباعة الفاتورة");
        }
    };

    // ===== Return Functions =====


    // فتح dialog الإرجاع
    const handleOpenReturnDialog = (invoice: Invoice) => {
        // منع استرجاع فواتير التقسيط
        if (invoice.paymentType === "installment") {
            toast.error("لا يمكن استرجاع فواتير التقسيط");
            return;
        }

        setReturnInvoice(invoice);

        // تحويل عناصر الفاتورة لعناصر مرتجع
        const items: SalesReturnItem[] = invoice.items.map((item) => ({
            productId: item.productId,
            productName: item.productName,
            quantity: 0, // سيحدد المستخدم الكمية
            maxQuantity: item.quantity - (item.returnedQuantity || 0), // الكمية القابلة للإرجاع
            price: item.price,
            total: 0,
            reason: "",
        }));
        setReturnItems(items);
        setReturnReason("");

        // تعيين طريقة الاسترجاع تلقائياً بناءً على نوع الدفع الأصلي
        // فاتورة آجلة → خصم من مديونية العميل (credit)
        // فاتورة نقدية → استرجاع نقدي
        if (invoice.paymentType === "credit") {
            setRefundMethod("credit");
        } else {
            setRefundMethod("cash");
        }

        setIsReturnDialogOpen(true);
        setIsDetailsOpen(false);
    };

    // تحديث كمية الإرجاع
    const updateReturnQuantity = (index: number, quantity: number) => {
        const updatedItems = [...returnItems];
        const maxQty = updatedItems[index].maxQuantity ?? 0;

        // التحقق من عدم تجاوز الكمية المتاحة
        if (quantity > maxQty) {
            toast.error(`الحد الأقصى للكمية المرتجعة: ${maxQty}`);
            quantity = maxQty;
        }

        const validQty = Math.min(Math.max(0, quantity), maxQty);
        updatedItems[index].quantity = validQty;
        updatedItems[index].total = validQty * updatedItems[index].price;
        setReturnItems(updatedItems);
    };

    // إنشاء المرتجع
    const handleCreateReturn = async () => {
        if (!returnInvoice || !returnReason) {
            toast.error("يرجى إدخال سبب الإرجاع");
            return;
        }

        // التحقق من أن طريقة الاسترجاع مناسبة للعميل
        if (!returnInvoice.customerId && (refundMethod === "credit" || refundMethod === "balance")) {
            toast.error("لا يمكن استخدام طرق الرصيد مع فاتورة نقدية. يرجى اختيار 'نقداً'");
            return;
        }

        // تصفية العناصر التي تم إرجاعها فقط
        const itemsToReturn = returnItems.filter((item) => item.quantity > 0);

        if (itemsToReturn.length === 0) {
            toast.error("يرجى اختيار المنتجات المراد إرجاعها");
            return;
        }

        // التحقق من أن لا تتجاوز أي كمية الحد المتاح
        const invalidItem = itemsToReturn.find((item) => item.quantity > (item.maxQuantity ?? 0));
        if (invalidItem) {
            toast.error(`الكمية المطلوبة للمنتج "${invalidItem.productName}" تتجاوز الكمية المتاحة (${invalidItem.maxQuantity})`);
            return;
        }

        const subtotal = itemsToReturn.reduce((sum, item) => sum + item.total, 0);
        const taxRate = parseFloat(getSetting("taxRate") || "0") / 100;
        const tax = subtotal * taxRate;
        const total = subtotal + tax;

        // التحقق من رصيد العميل إذا كانت الطريقة "خصم من رصيد العميل"
        if (refundMethod === "balance" && returnInvoice.customerId) {
            const customer = await db.get<Customer>("customers", returnInvoice.customerId);
            if (customer && customer.currentBalance < total) {
                toast.error(`رصيد العميل (${formatCurrency(customer.currentBalance)}) غير كافٍ. المبلغ المطلوب: ${formatCurrency(total)}`);
                return;
            }
        }

        // الحصول على الوردية الحالية
        const allShifts = await db.getAll<Shift>("shifts");
        const currentShift = allShifts.find((s) => s.status === "active");

        if (!currentShift) {
            toast.error("يجب فتح وردية أولاً لعمل مرتجع مبيعات");
            return;
        }

        const newReturn: SalesReturn = {
            id: `return_${Date.now()}`,
            originalInvoiceId: returnInvoice.id,
            customerId: returnInvoice.customerId,
            customerName: returnInvoice.customerName,
            items: itemsToReturn,
            subtotal,
            tax,
            total,
            reason: returnReason,
            userId: user?.id || "",
            userName: user?.username || user?.name || "",
            createdAt: new Date().toISOString(),
            refundMethod,
            refundStatus: "pending",
            shiftId: currentShift.id,
        };

        try {
            await db.add("salesReturns", newReturn);

            // تحديث الفاتورة الأصلية - إضافة الكمية المرتجعة
            const updatedInvoice = { ...returnInvoice };
            updatedInvoice.items = updatedInvoice.items.map((item) => {
                const returnedItem = itemsToReturn.find((r) => r.productId === item.productId);
                if (returnedItem) {
                    return {
                        ...item,
                        returnedQuantity: (item.returnedQuantity || 0) + returnedItem.quantity,
                    };
                }
                return item;
            });
            await db.update("invoices", updatedInvoice);

            // إرجاع المنتجات للمخزون
            for (const item of itemsToReturn) {
                const product = await db.get<Product>("products", item.productId);
                if (product) {
                    product.stock += item.quantity;
                    await db.update("products", product);
                }
            }

            // تحديث الوردية - خصم قيمة المرتجع
            // ملاحظة: لا نخصم من الوردية إذا كانت الفاتورة آجلة لأن العميل لم يدفع أصلاً
            if (returnInvoice.paymentType !== "credit") {
                const updatedShift: Shift = {
                    ...currentShift,
                    sales: {
                        ...currentShift.sales,
                        returns: currentShift.sales.returns + total,
                        totalAmount: currentShift.sales.totalAmount - total,
                        // خصم من طريقة الدفع المناسبة
                        cashSales: refundMethod === "cash"
                            ? Math.max(0, (currentShift.sales.cashSales || 0) - total)
                            : currentShift.sales.cashSales,
                    },
                };
                await db.update("shifts", updatedShift);
            } else {
                // للفواتير الآجلة نسجل المرتجع فقط بدون خصم من النقدية
                const updatedShift: Shift = {
                    ...currentShift,
                    sales: {
                        ...currentShift.sales,
                        returns: currentShift.sales.returns + total,
                    },
                };
                await db.update("shifts", updatedShift);
            }

            // معالجة طريقة الاسترجاع وتحديث رصيد العميل
            if (returnInvoice.customerId) {
                const customer = await db.get<Customer>("customers", returnInvoice.customerId);
                if (customer) {
                    if (returnInvoice.paymentType === "credit") {
                        // للفواتير الآجلة: خصم قيمة المرتجع من مديونية العميل
                        // لأن العميل لم يسدد أصلاً، فبنقلل المبلغ المستحق عليه
                        customer.currentBalance -= total;
                        await db.update("customers", customer);

                        // تحديث المبلغ المتبقي في الفاتورة الأصلية
                        const invoiceToUpdate = await db.get<Invoice>("invoices", returnInvoice.id);
                        if (invoiceToUpdate) {
                            const newTotal = Math.max(0, (invoiceToUpdate.total || 0) - total);
                            const newRemaining = Math.max(0, (invoiceToUpdate.remainingAmount || invoiceToUpdate.total || 0) - total);
                            invoiceToUpdate.total = newTotal;
                            invoiceToUpdate.remainingAmount = newRemaining;
                            if (newRemaining <= 0) {
                                invoiceToUpdate.paymentStatus = "paid";
                            }
                            await db.update("invoices", invoiceToUpdate);
                        }

                        toast.success(`تم خصم ${formatCurrency(total)} من مديونية العميل`);
                    } else if (refundMethod === "credit") {
                        // للفواتير النقدية: إضافة المبلغ لرصيد العميل
                        customer.currentBalance += total;
                        await db.update("customers", customer);
                        toast.success(`تم إضافة ${formatCurrency(total)} إلى رصيد العميل`);
                    } else if (refundMethod === "balance") {
                        customer.currentBalance -= total;
                        await db.update("customers", customer);
                        toast.success(`تم خصم ${formatCurrency(total)} من رصيد العميل`);
                    }
                }
            }

            // تحديث حالة المرجع إلى مكتمل
            newReturn.refundStatus = "completed";
            await db.update("salesReturns", newReturn);

            toast.success("تم إنشاء فاتورة المرتجع بنجاح");
            setIsReturnDialogOpen(false);
            setReturnInvoice(null);
            loadData();
        } catch (error) {
            toast.error("حدث خطأ أثناء إنشاء المرتجع");
            console.error(error);
        }
    };

    // Calculate totals
    const totalInvoices = filteredInvoices.length;
    const totalAmount = filteredInvoices.reduce((sum, inv) => sum + (inv.total || 0), 0);
    const totalPaid = filteredInvoices.reduce((sum, inv) => sum + getActualPaidAmount(inv), 0);

    return (
        <div className="min-h-screen bg-background" dir="rtl">
            <POSHeader />

            <div className="container mx-auto p-6">
                <div className="flex items-center justify-between mb-6">
                    <h1 className="text-3xl font-bold flex items-center gap-2">
                        <FileText className="h-8 w-8 text-primary" />
                        سجل الفواتير
                    </h1>
                </div>

                {/* Summary Cards */}
                <div className="grid grid-cols-1 md:grid-cols-1 gap-4 mb-6">
                    <Card className="p-6">
                        <div className="flex items-center justify-between">
                            <div>
                                <p className="text-sm text-muted-foreground">عدد الفواتير</p>
                                <p className="text-2xl font-bold text-primary">{totalInvoices}</p>
                            </div>
                            <FileText className="h-8 w-8 text-primary" />
                        </div>
                    </Card>
                </div>

                {/* Filters */}
                <Card className="mb-6 p-4">
                    <div className="grid grid-cols-1 md:grid-cols-5 gap-4 items-end">
                        {/* Search */}
                        <div className="space-y-1">
                            <Label className="text-xs">بحث</Label>
                            <div className="relative">
                                <Search className="absolute right-3 top-1/2 -translate-y-1/2 h-4 w-4 text-muted-foreground" />
                                <Input
                                    placeholder="فاتورة أو عميل أو منتج..."
                                    value={searchQuery}
                                    onChange={(e) => setSearchQuery(e.target.value)}
                                    className="pr-10"
                                />
                            </div>
                        </div>

                        {/* Date From */}
                        <div className="space-y-1">
                            <Label className="text-xs">من تاريخ</Label>
                            <Input
                                type="date"
                                value={dateFrom}
                                onChange={(e) => setDateFrom(e.target.value)}
                            />
                        </div>

                        {/* Date To */}
                        <div className="space-y-1">
                            <Label className="text-xs">إلى تاريخ</Label>
                            <Input
                                type="date"
                                value={dateTo}
                                onChange={(e) => setDateTo(e.target.value)}
                            />
                        </div>

                        {/* Payment Type Filter */}
                        <div className="space-y-1">
                            <Label className="text-xs">نوع الدفع</Label>
                            <Select value={paymentTypeFilter} onValueChange={setPaymentTypeFilter}>
                                <SelectTrigger>
                                    <SelectValue placeholder="نوع الدفع" />
                                </SelectTrigger>
                                <SelectContent>
                                    <SelectItem value="all">جميع الأنواع</SelectItem>
                                    <SelectItem value="cash">نقدي</SelectItem>
                                    <SelectItem value="credit">آجل</SelectItem>
                                    <SelectItem value="installment">تقسيط</SelectItem>
                                </SelectContent>
                            </Select>
                        </div>

                        {/* Payment Status Filter */}
                        <div className="space-y-1">
                            <Label className="text-xs">حالة الدفع</Label>
                            <Select
                                value={paymentStatusFilter}
                                onValueChange={setPaymentStatusFilter}
                            >
                                <SelectTrigger>
                                    <SelectValue placeholder="حالة الدفع" />
                                </SelectTrigger>
                                <SelectContent>
                                    <SelectItem value="all">جميع الحالات</SelectItem>
                                    <SelectItem value="paid">مدفوعة</SelectItem>
                                    <SelectItem value="partial">دفع جزئي</SelectItem>
                                    <SelectItem value="unpaid">غير مدفوعة</SelectItem>
                                </SelectContent>
                            </Select>
                        </div>
                    </div>

                    {/* Clear filters button */}
                    {(searchQuery || dateFrom || dateTo || paymentTypeFilter !== "all" || paymentStatusFilter !== "all") && (
                        <Button
                            variant="ghost"
                            size="sm"
                            className="mt-2"
                            onClick={() => {
                                setSearchQuery("");
                                setDateFrom("");
                                setDateTo("");
                                setPaymentTypeFilter("all");
                                setPaymentStatusFilter("all");
                            }}
                        >
                            إزالة الفلاتر
                        </Button>
                    )}
                </Card>

                {/* Invoices Table */}
                <Card>
                    <Table>
                        <TableHeader>
                            <TableRow>
                                <TableHead>رقم الفاتورة</TableHead>
                                <TableHead>العميل</TableHead>
                                <TableHead>التاريخ</TableHead>
                                <TableHead>الإجمالي</TableHead>
                                <TableHead>المدفوع</TableHead>
                                <TableHead>المتبقي</TableHead>
                                <TableHead>نوع الدفع</TableHead>
                                <TableHead>الحالة</TableHead>
                                <TableHead>إجراءات</TableHead>
                            </TableRow>
                        </TableHeader>
                        <TableBody>
                            {paginatedInvoices.map((invoice) => (
                                <TableRow
                                    key={invoice.id}
                                    className="hover:bg-muted/50"
                                >
                                    <TableCell
                                        className="font-medium cursor-pointer"
                                        onClick={() => openInvoiceDetails(invoice)}
                                    >
                                        {invoice.id}
                                    </TableCell>
                                    <TableCell
                                        className="cursor-pointer"
                                        onClick={() => openInvoiceDetails(invoice)}
                                    >
                                        {getCustomerName(invoice.customerId)}
                                    </TableCell>
                                    <TableCell
                                        className="cursor-pointer"
                                        onClick={() => openInvoiceDetails(invoice)}
                                    >
                                        {formatDate(invoice.createdAt)}
                                    </TableCell>
                                    <TableCell
                                        className="cursor-pointer"
                                        onClick={() => openInvoiceDetails(invoice)}
                                    >
                                        {invoice.total?.toFixed(2)} {currency}
                                    </TableCell>
                                    <TableCell
                                        className="text-green-600 cursor-pointer"
                                        onClick={() => openInvoiceDetails(invoice)}
                                    >
                                        {getActualPaidAmount(invoice).toFixed(2)} {currency}
                                    </TableCell>
                                    <TableCell
                                        className={`cursor-pointer ${getActualRemainingAmount(invoice) > 0 ? "text-red-600 font-semibold" : ""}`}
                                        onClick={() => openInvoiceDetails(invoice)}
                                    >
                                        {getActualRemainingAmount(invoice).toFixed(2)} {currency}
                                    </TableCell>
                                    <TableCell
                                        className="cursor-pointer"
                                        onClick={() => openInvoiceDetails(invoice)}
                                    >
                                        {getPaymentTypeBadge(invoice)}
                                    </TableCell>
                                    <TableCell
                                        className="cursor-pointer"
                                        onClick={() => openInvoiceDetails(invoice)}
                                    >
                                        {getStatusBadge(invoice)}
                                    </TableCell>
                                    <TableCell>
                                        <Button
                                            variant="outline"
                                            size="sm"
                                            onClick={(e) => {
                                                e.stopPropagation();
                                                handleOpenReturnDialog(invoice);
                                            }}
                                        >
                                            <RotateCcw className="h-4 w-4 ml-1" />
                                            مرتجع
                                        </Button>
                                        <Button
                                            size="sm"
                                            className="mr-2"
                                            onClick={(e) => {
                                                e.stopPropagation();
                                                handlePrintInvoice(invoice);
                                            }}
                                        >
                                            <Printer className="h-4 w-4 ml-1" />
                                            طباعة
                                        </Button>
                                    </TableCell>
                                </TableRow>
                            ))}
                            {paginatedInvoices.length === 0 && (
                                <TableRow>
                                    <TableCell
                                        colSpan={9}
                                        className="text-center text-muted-foreground py-8"
                                    >
                                        لا توجد فواتير مطابقة للبحث
                                    </TableCell>
                                </TableRow>
                            )}
                        </TableBody>
                    </Table>

                    {/* Pagination Controls */}
                    {filteredInvoices.length > 0 && (
                        <div className="flex items-center justify-between p-4 border-t">
                            <div className="flex items-center gap-2 text-sm text-muted-foreground">
                                <span>عرض {((currentPage - 1) * itemsPerPage) + 1} - {Math.min(currentPage * itemsPerPage, filteredInvoices.length)} من {filteredInvoices.length} فاتورة</span>
                                <Select
                                    value={itemsPerPage.toString()}
                                    onValueChange={(value) => {
                                        setItemsPerPage(Number(value));
                                        setCurrentPage(1);
                                    }}
                                >
                                    <SelectTrigger className="w-20 h-8">
                                        <SelectValue />
                                    </SelectTrigger>
                                    <SelectContent>
                                        <SelectItem value="10">10</SelectItem>
                                        <SelectItem value="20">20</SelectItem>
                                        <SelectItem value="50">50</SelectItem>
                                        <SelectItem value="100">100</SelectItem>
                                    </SelectContent>
                                </Select>
                            </div>
                            <div className="flex items-center gap-2">
                                <Button
                                    variant="outline"
                                    size="sm"
                                    onClick={() => setCurrentPage(p => Math.max(1, p - 1))}
                                    disabled={currentPage === 1}
                                >
                                    <ChevronRight className="h-4 w-4" />
                                    السابق
                                </Button>
                                <div className="flex items-center gap-1">
                                    {totalPages <= 7 ? (
                                        Array.from({ length: totalPages }, (_, i) => i + 1).map(page => (
                                            <Button
                                                key={page}
                                                variant={currentPage === page ? "default" : "outline"}
                                                size="sm"
                                                className="w-8 h-8 p-0"
                                                onClick={() => setCurrentPage(page)}
                                            >
                                                {page}
                                            </Button>
                                        ))
                                    ) : (
                                        <>
                                            <Button
                                                variant={currentPage === 1 ? "default" : "outline"}
                                                size="sm"
                                                className="w-8 h-8 p-0"
                                                onClick={() => setCurrentPage(1)}
                                            >
                                                1
                                            </Button>
                                            {currentPage > 3 && <span className="px-1">...</span>}
                                            {Array.from({ length: 3 }, (_, i) => {
                                                const page = currentPage <= 3
                                                    ? i + 2
                                                    : currentPage >= totalPages - 2
                                                        ? totalPages - 4 + i
                                                        : currentPage - 1 + i;
                                                if (page <= 1 || page >= totalPages) return null;
                                                return (
                                                    <Button
                                                        key={page}
                                                        variant={currentPage === page ? "default" : "outline"}
                                                        size="sm"
                                                        className="w-8 h-8 p-0"
                                                        onClick={() => setCurrentPage(page)}
                                                    >
                                                        {page}
                                                    </Button>
                                                );
                                            })}
                                            {currentPage < totalPages - 2 && <span className="px-1">...</span>}
                                            <Button
                                                variant={currentPage === totalPages ? "default" : "outline"}
                                                size="sm"
                                                className="w-8 h-8 p-0"
                                                onClick={() => setCurrentPage(totalPages)}
                                            >
                                                {totalPages}
                                            </Button>
                                        </>
                                    )}
                                </div>
                                <Button
                                    variant="outline"
                                    size="sm"
                                    onClick={() => setCurrentPage(p => Math.min(totalPages, p + 1))}
                                    disabled={currentPage === totalPages}
                                >
                                    التالي
                                    <ChevronLeft className="h-4 w-4" />
                                </Button>
                            </div>
                        </div>
                    )}
                </Card>
            </div>

            {/* Invoice Details Dialog */}
            <Dialog open={isDetailsOpen} onOpenChange={setIsDetailsOpen}>
                <DialogContent className="max-w-3xl max-h-[90vh] overflow-y-auto" dir="rtl">
                    <DialogHeader>
                        <DialogTitle className="flex items-center gap-2 text-2xl">
                            <FileText className="h-6 w-6 text-primary" />
                            تفاصيل الفاتورة #{selectedInvoice?.id}
                        </DialogTitle>
                    </DialogHeader>

                    {selectedInvoice && (
                        <div className="space-y-6">
                            {/* Invoice Info */}
                            <div className="grid grid-cols-2 md:grid-cols-4 gap-4 p-4 bg-muted/30 rounded-lg">
                                <div>
                                    <p className="text-sm text-muted-foreground">التاريخ</p>
                                    <p className="font-semibold">{formatDate(selectedInvoice.createdAt)}</p>
                                </div>
                                <div>
                                    <p className="text-sm text-muted-foreground">العميل</p>
                                    <p className="font-semibold flex items-center gap-1">
                                        <User className="h-4 w-4" />
                                        {getCustomerName(selectedInvoice.customerId)}
                                    </p>
                                </div>
                                <div>
                                    <p className="text-sm text-muted-foreground">نوع الدفع</p>
                                    <div className="mt-1">{getPaymentTypeBadge(selectedInvoice)}</div>
                                </div>
                                <div>
                                    <p className="text-sm text-muted-foreground">الحالة</p>
                                    <div className="mt-1">{getStatusBadge(selectedInvoice)}</div>
                                </div>
                            </div>

                            {/* Products */}
                            <div>
                                <h3 className="font-semibold mb-3 flex items-center gap-2">
                                    <Package className="h-5 w-5" />
                                    المنتجات ({selectedInvoice.items?.length || 0})
                                </h3>
                                <Table>
                                    <TableHeader>
                                        <TableRow>
                                            <TableHead>المنتج</TableHead>
                                            <TableHead>الكمية</TableHead>
                                            <TableHead>المرتجع</TableHead>
                                            <TableHead>المتبقي</TableHead>
                                            <TableHead>السعر</TableHead>
                                            <TableHead>الإجمالي</TableHead>
                                        </TableRow>
                                    </TableHeader>
                                    <TableBody>
                                        {selectedInvoice.items?.map((item, idx) => {
                                            const returnedQty = item.returnedQuantity || 0;
                                            const remainingQty = item.quantity - returnedQty;
                                            const isFullyReturned = remainingQty === 0;
                                            const isPartiallyReturned = returnedQty > 0 && remainingQty > 0;

                                            return (
                                                <TableRow
                                                    key={idx}
                                                    className={`${isFullyReturned
                                                        ? 'bg-red-50 dark:bg-red-950/30 line-through opacity-60'
                                                        : isPartiallyReturned
                                                            ? 'bg-yellow-50 dark:bg-yellow-950/30'
                                                            : ''
                                                        }`}
                                                >
                                                    <TableCell>
                                                        {item.productName}
                                                        {isFullyReturned && (
                                                            <span className="text-xs text-red-500 mr-2">(مرتجع بالكامل)</span>
                                                        )}
                                                    </TableCell>
                                                    <TableCell>{item.quantity}</TableCell>
                                                    <TableCell>
                                                        {returnedQty > 0 ? (
                                                            <span className="text-red-600 font-medium">-{returnedQty}</span>
                                                        ) : (
                                                            <span className="text-muted-foreground">-</span>
                                                        )}
                                                    </TableCell>
                                                    <TableCell>
                                                        <span className={remainingQty === 0 ? 'text-red-500' : 'text-green-600 font-medium'}>
                                                            {remainingQty}
                                                        </span>
                                                    </TableCell>
                                                    <TableCell>
                                                        {item.price?.toFixed(2)} {currency}
                                                    </TableCell>
                                                    <TableCell className="font-semibold">
                                                        {item.total?.toFixed(2)} {currency}
                                                    </TableCell>
                                                </TableRow>
                                            );
                                        })}
                                    </TableBody>
                                </Table>

                                {/* إجماليات المرتجعات */}
                                {selectedInvoice.items?.some(item => (item.returnedQuantity || 0) > 0) && (
                                    <div className="mt-4 p-3 bg-orange-50 dark:bg-orange-950/30 rounded-lg border border-orange-200 dark:border-orange-800">
                                        <div className="flex justify-between items-center">
                                            <span className="font-medium text-orange-700 dark:text-orange-300">إجمالي المرتجعات:</span>
                                            <span className="font-bold text-orange-700 dark:text-orange-300">
                                                {selectedInvoice.items.reduce((sum, item) => {
                                                    const returnedQty = item.returnedQuantity || 0;
                                                    return sum + (returnedQty * item.price);
                                                }, 0).toFixed(2)} {currency}
                                            </span>
                                        </div>
                                        <div className="flex justify-between items-center mt-2 pt-2 border-t border-orange-200 dark:border-orange-800">
                                            <span className="font-semibold text-green-700 dark:text-green-300">الصافي بعد المرتجعات:</span>
                                            <span className="font-bold text-green-700 dark:text-green-300">
                                                {(selectedInvoice.total - selectedInvoice.items.reduce((sum, item) => {
                                                    const returnedQty = item.returnedQuantity || 0;
                                                    return sum + (returnedQty * item.price);
                                                }, 0)).toFixed(2)} {currency}
                                            </span>
                                        </div>
                                    </div>
                                )}
                            </div>

                            {/* Payment Methods */}
                            {selectedInvoice.paymentMethodAmounts &&
                                Object.keys(selectedInvoice.paymentMethodAmounts).length > 0 && (
                                    <div>
                                        <h3 className="font-semibold mb-3 flex items-center gap-2">
                                            <CreditCard className="h-5 w-5" />
                                            طرق الدفع
                                        </h3>
                                        <div className="space-y-2">
                                            {Object.entries(selectedInvoice.paymentMethodAmounts).map(
                                                ([methodId, amount]: [string, any]) => {
                                                    // معالجة الداتا القديمة: لو الفاتورة نقدية والمبلغ = 0، نعرض الإجمالي
                                                    let displayAmount = parseFloat(amount) || 0;
                                                    if (displayAmount === 0 && selectedInvoice.paymentType === "cash") {
                                                        displayAmount = selectedInvoice.total || 0;
                                                    }

                                                    return displayAmount > 0 ? (
                                                        <div
                                                            key={methodId}
                                                            className="flex justify-between p-3 bg-green-50 rounded-lg"
                                                        >
                                                            <span className="font-medium">
                                                                {getPaymentMethodName(methodId)}
                                                            </span>
                                                            <span className="font-bold text-green-600">
                                                                {displayAmount.toFixed(2)} {currency}
                                                            </span>
                                                        </div>
                                                    ) : null;
                                                }
                                            )}
                                        </div>
                                    </div>
                                )}

                            {/* Totals */}
                            <div className="border-t pt-4 space-y-2">
                                <div className="flex justify-between text-lg">
                                    <span>المجموع الفرعي</span>
                                    <span>{selectedInvoice.subtotal?.toFixed(2)} {currency}</span>
                                </div>
                                {selectedInvoice.discount > 0 && (
                                    <div className="flex justify-between text-red-600">
                                        <span>الخصم</span>
                                        <span>-{selectedInvoice.discount?.toFixed(2)} {currency}</span>
                                    </div>
                                )}
                                {selectedInvoice.tax > 0 && (
                                    <div className="flex justify-between">
                                        <span>الضريبة</span>
                                        <span>{selectedInvoice.tax?.toFixed(2)} {currency}</span>
                                    </div>
                                )}
                                <div className="flex justify-between text-xl font-bold border-t pt-2">
                                    <span>الإجمالي</span>
                                    <span>{selectedInvoice.total?.toFixed(2)} {currency}</span>
                                </div>
                                <div className="flex justify-between text-green-600">
                                    <span>المدفوع</span>
                                    <span>{getActualPaidAmount(selectedInvoice).toFixed(2)} {currency}</span>
                                </div>
                                {getActualRemainingAmount(selectedInvoice) > 0 && (
                                    <div className="flex justify-between text-red-600 font-bold">
                                        <span>المتبقي</span>
                                        <span>{getActualRemainingAmount(selectedInvoice).toFixed(2)} {currency}</span>
                                    </div>
                                )}
                            </div>

                            {/* Actions */}
                            <div className="flex gap-2 justify-end border-t pt-4">
                                <Button variant="outline" onClick={() => setIsDetailsOpen(false)}>
                                    إغلاق
                                </Button>
                                <Button
                                    variant="outline"
                                    onClick={() => selectedInvoice && handleOpenReturnDialog(selectedInvoice)}
                                >
                                    <RotateCcw className="h-4 w-4 ml-2" />
                                    مرتجع
                                </Button>
                            </div>
                        </div>
                    )}
                </DialogContent>
            </Dialog>

            {/* Return Dialog */}
            <Dialog open={isReturnDialogOpen} onOpenChange={setIsReturnDialogOpen}>
                <DialogContent className="max-w-4xl max-h-[90vh] overflow-y-auto" dir="rtl">
                    <DialogHeader>
                        <DialogTitle className="flex items-center gap-2 text-2xl">
                            <RotateCcw className="h-6 w-6 text-orange-500" />
                            إنشاء مرتجع للفاتورة #{returnInvoice?.id}
                        </DialogTitle>
                    </DialogHeader>

                    {returnInvoice && (
                        <div className="space-y-6">
                            {/* Invoice Info */}
                            <div className="grid grid-cols-2 gap-4 p-4 bg-muted rounded-lg">
                                <div>
                                    <span className="text-muted-foreground">العميل: </span>
                                    <span className="font-medium">{returnInvoice.customerName || "عميل نقدي"}</span>
                                </div>
                                <div>
                                    <span className="text-muted-foreground">إجمالي الفاتورة: </span>
                                    <span className="font-medium">{formatCurrency(returnInvoice.total)}</span>
                                </div>
                            </div>

                            {/* Products Table */}
                            <div>
                                <Label className="text-lg mb-2 block">اختر المنتجات للإرجاع</Label>
                                <Table>
                                    <TableHeader>
                                        <TableRow>
                                            <TableHead>المنتج</TableHead>
                                            <TableHead>السعر</TableHead>
                                            <TableHead>الكمية الأصلية</TableHead>
                                            <TableHead>المرتجع سابقاً</TableHead>
                                            <TableHead>كمية الإرجاع</TableHead>
                                            <TableHead>الإجمالي</TableHead>
                                        </TableRow>
                                    </TableHeader>
                                    <TableBody>
                                        {returnItems.map((item, index) => (
                                            <TableRow key={index}>
                                                <TableCell>{item.productName}</TableCell>
                                                <TableCell>{formatCurrency(item.price)}</TableCell>
                                                <TableCell>
                                                    {returnInvoice.items[index]?.quantity || 0}
                                                </TableCell>
                                                <TableCell className="text-orange-600">
                                                    {returnInvoice.items[index]?.returnedQuantity || 0}
                                                </TableCell>
                                                <TableCell>
                                                    <Input
                                                        type="number"
                                                        min={0}
                                                        max={item.maxQuantity}
                                                        value={item.quantity}
                                                        onChange={(e) => updateReturnQuantity(index, parseInt(e.target.value) || 0)}
                                                        className="w-24"
                                                    />
                                                    <span className="text-xs text-muted-foreground mr-2">
                                                        (الحد الأقصى: {item.maxQuantity})
                                                    </span>
                                                </TableCell>
                                                <TableCell className="font-medium">
                                                    {formatCurrency(item.total)}
                                                </TableCell>
                                            </TableRow>
                                        ))}
                                    </TableBody>
                                </Table>
                            </div>

                            {/* Return Total */}
                            <div className="p-4 bg-orange-50 rounded-lg border border-orange-200">
                                <div className="flex justify-between text-lg font-bold">
                                    <span>إجمالي المرتجع</span>
                                    <span className="text-orange-600">
                                        {formatCurrency(returnItems.reduce((sum, item) => sum + item.total, 0))}
                                    </span>
                                </div>
                            </div>

                            {/* Reason */}
                            <div>
                                <Label>سبب الإرجاع *</Label>
                                <Textarea
                                    value={returnReason}
                                    onChange={(e) => setReturnReason(e.target.value)}
                                    placeholder="أدخل سبب إرجاع المنتجات..."
                                    className="mt-2"
                                />
                            </div>

                            {/* Refund Method */}
                            <div>
                                <Label>طريقة الاسترداد</Label>
                                {returnInvoice.paymentType === "credit" ? (
                                    <>
                                        <div className="mt-2 p-3 bg-amber-50 dark:bg-amber-900/20 rounded-lg border border-amber-200 dark:border-amber-800">
                                            <p className="text-sm text-amber-700 dark:text-amber-300">
                                                ⚠️ <strong>فاتورة آجلة</strong> - سيتم خصم قيمة المرتجع من مديونية العميل تلقائياً (لأن العميل لم يسدد قيمة الفاتورة بعد)
                                            </p>
                                        </div>
                                    </>
                                ) : (
                                    <>
                                        <Select
                                            value={refundMethod}
                                            onValueChange={(value: "cash" | "credit" | "balance") => setRefundMethod(value)}
                                        >
                                            <SelectTrigger className="mt-2">
                                                <SelectValue />
                                            </SelectTrigger>
                                            <SelectContent>
                                                <SelectItem value="cash">💵 نقداً</SelectItem>
                                                {returnInvoice.customerId && (
                                                    <>
                                                        <SelectItem value="credit">
                                                            📈 رصيد للعميل - إضافة المبلغ إلى رصيد العميل
                                                        </SelectItem>
                                                        <SelectItem value="balance">
                                                            📉 خصم من رصيد العميل
                                                        </SelectItem>
                                                    </>
                                                )}
                                            </SelectContent>
                                        </Select>
                                        {refundMethod === "credit" && (
                                            <p className="text-sm text-green-600 mt-2">
                                                💡 سيتم إضافة المبلغ إلى رصيد العميل ليستخدمه في مشتريات مستقبلية
                                            </p>
                                        )}
                                        {refundMethod === "balance" && (
                                            <p className="text-sm text-orange-600 mt-2">
                                                ⚠️ سيتم خصم المبلغ من رصيد العميل الحالي
                                            </p>
                                        )}
                                    </>
                                )}
                            </div>
                        </div>
                    )}

                    <DialogFooter className="gap-2">
                        <Button variant="outline" onClick={() => setIsReturnDialogOpen(false)}>
                            إلغاء
                        </Button>
                        <Button
                            onClick={handleCreateReturn}
                            className="bg-orange-500 hover:bg-orange-600"
                            disabled={returnItems.filter(i => i.quantity > 0).length === 0}
                        >
                            <RotateCcw className="h-4 w-4 ml-2" />
                            إنشاء المرتجع
                        </Button>
                    </DialogFooter>
                </DialogContent>
            </Dialog>
        </div>
    );
}
