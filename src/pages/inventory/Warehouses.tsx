import { useState, useEffect } from "react";
import { POSHeader } from "@/components/POS/POSHeader";
import { Card } from "@/components/ui/card";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import {
    Dialog,
    DialogContent,
    DialogHeader,
    DialogTitle,
    DialogFooter,
} from "@/components/ui/dialog";
import {
    Table,
    TableBody,
    TableCell,
    TableHead,
    TableHeader,
    TableRow,
} from "@/components/ui/table";
import { Textarea } from "@/components/ui/textarea";
import { Switch } from "@/components/ui/switch";
import { Warehouse, MapPin, Edit, Trash2, Plus, Building2 } from "lucide-react";
import { db } from "@/shared/lib/indexedDB";
import { useAuth } from "@/contexts/AuthContext";
import { toast } from "sonner";

interface WarehouseType {
    id: string;
    name: string;
    location: string;
    description: string;
    isDefault: boolean;
    isActive: boolean;
    createdAt: string;
    updatedAt: string;
}

const Warehouses = () => {
    const { can } = useAuth();
    const [warehouses, setWarehouses] = useState<WarehouseType[]>([]);
    const [isDialogOpen, setIsDialogOpen] = useState(false);
    const [editingWarehouse, setEditingWarehouse] = useState<WarehouseType | null>(null);
    const [formData, setFormData] = useState({
        name: "",
        location: "",
        description: "",
        isDefault: false,
        isActive: true,
    });

    useEffect(() => {
        loadWarehouses();
    }, []);

    const loadWarehouses = async () => {
        try {
            await db.init();
            const data = await db.getAll<WarehouseType>("warehouses");
            setWarehouses(data.sort((a, b) =>
                new Date(b.createdAt).getTime() - new Date(a.createdAt).getTime()
            ));
        } catch (error) {
            console.error("Error loading warehouses:", error);
        }
    };

    const handleSubmit = async (e: React.FormEvent) => {
        e.preventDefault();

        if (!formData.name.trim()) {
            toast.error("يرجى إدخال اسم المخزن");
            return;
        }

        try {
            if (editingWarehouse) {
                // Edit existing warehouse
                const updatedWarehouse: WarehouseType = {
                    ...editingWarehouse,
                    name: formData.name.trim(),
                    location: formData.location.trim(),
                    description: formData.description.trim(),
                    isDefault: formData.isDefault,
                    isActive: formData.isActive,
                    updatedAt: new Date().toISOString(),
                };

                // If setting as default, unset other defaults
                if (formData.isDefault) {
                    const otherWarehouses = warehouses.filter(w => w.id !== editingWarehouse.id);
                    for (const wh of otherWarehouses) {
                        if (wh.isDefault) {
                            wh.isDefault = false;
                            await db.update("warehouses", wh);
                        }
                    }
                }

                await db.update("warehouses", updatedWarehouse);
                toast.success("تم تحديث المخزن بنجاح");
            } else {
                // Create new warehouse
                const newWarehouse: WarehouseType = {
                    id: `warehouse_${Date.now()}`,
                    name: formData.name.trim(),
                    location: formData.location.trim(),
                    description: formData.description.trim(),
                    isDefault: formData.isDefault,
                    isActive: formData.isActive,
                    createdAt: new Date().toISOString(),
                    updatedAt: new Date().toISOString(),
                };

                // If this is the first warehouse or set as default, make it default
                if (warehouses.length === 0 || formData.isDefault) {
                    // Unset other defaults
                    for (const wh of warehouses) {
                        if (wh.isDefault) {
                            wh.isDefault = false;
                            await db.update("warehouses", wh);
                        }
                    }
                    newWarehouse.isDefault = true;
                }

                await db.add("warehouses", newWarehouse);
                toast.success("تم إضافة المخزن بنجاح");
            }

            loadWarehouses();
            handleCloseDialog();
        } catch (error) {
            console.error("Error saving warehouse:", error);
            toast.error("حدث خطأ أثناء حفظ المخزن");
        }
    };

    const handleEdit = (warehouse: WarehouseType) => {
        setEditingWarehouse(warehouse);
        setFormData({
            name: warehouse.name,
            location: warehouse.location,
            description: warehouse.description,
            isDefault: warehouse.isDefault,
            isActive: warehouse.isActive,
        });
        setIsDialogOpen(true);
    };

    const handleDelete = async (warehouse: WarehouseType) => {
        if (warehouse.isDefault) {
            toast.error("لا يمكن حذف المخزن الافتراضي");
            return;
        }

        if (!window.confirm(`هل أنت متأكد من حذف المخزن: ${warehouse.name}؟`)) {
            return;
        }

        try {
            await db.delete("warehouses", warehouse.id);
            toast.success("تم حذف المخزن بنجاح");
            loadWarehouses();
        } catch (error) {
            console.error("Error deleting warehouse:", error);
            toast.error("حدث خطأ أثناء حذف المخزن");
        }
    };

    const handleSetDefault = async (warehouse: WarehouseType) => {
        try {
            // Unset all other defaults
            for (const wh of warehouses) {
                if (wh.isDefault && wh.id !== warehouse.id) {
                    wh.isDefault = false;
                    await db.update("warehouses", wh);
                }
            }

            // Set this one as default
            warehouse.isDefault = true;
            warehouse.updatedAt = new Date().toISOString();
            await db.update("warehouses", warehouse);

            toast.success("تم تعيين المخزن كافتراضي");
            loadWarehouses();
        } catch (error) {
            console.error("Error setting default warehouse:", error);
            toast.error("حدث خطأ أثناء تعيين المخزن الافتراضي");
        }
    };

    const handleCloseDialog = () => {
        setIsDialogOpen(false);
        setEditingWarehouse(null);
        setFormData({
            name: "",
            location: "",
            description: "",
            isDefault: false,
            isActive: true,
        });
    };

    if (!can("warehouses", "view")) {
        return (
            <div className="min-h-screen bg-background" dir="rtl">
                <POSHeader />
                <div className="container mx-auto p-6">
                    <Card className="p-8 text-center">
                        <h2 className="text-2xl font-bold mb-4">غير مصرح</h2>
                        <p className="text-muted-foreground">
                            ليس لديك صلاحية عرض المخازن
                        </p>
                    </Card>
                </div>
            </div>
        );
    }

    return (
        <div className="min-h-screen bg-background" dir="rtl">
            <POSHeader />
            <div className="container mx-auto p-6">
                <div className="flex items-center justify-between mb-6">
                    <div className="flex items-center gap-3">
                        <Building2 className="h-8 w-8 text-primary" />
                        <h1 className="text-3xl font-bold">إدارة المخازن</h1>
                    </div>
                    {can("warehouses", "create") && (
                        <Button onClick={() => setIsDialogOpen(true)} size="lg" className="gap-2">
                            <Plus className="h-5 w-5" />
                            مخزن جديد
                        </Button>
                    )}
                </div>

                {/* Stats */}
                <div className="grid grid-cols-1 md:grid-cols-3 gap-4 mb-6">
                    <Card className="p-6">
                        <div className="flex items-center justify-between">
                            <div>
                                <p className="text-sm text-muted-foreground">إجمالي المخازن</p>
                                <p className="text-2xl font-bold">{warehouses.length}</p>
                            </div>
                            <Warehouse className="h-8 w-8 text-blue-600" />
                        </div>
                    </Card>
                    <Card className="p-6">
                        <div className="flex items-center justify-between">
                            <div>
                                <p className="text-sm text-muted-foreground">المخازن النشطة</p>
                                <p className="text-2xl font-bold text-green-600">
                                    {warehouses.filter(w => w.isActive).length}
                                </p>
                            </div>
                            <Warehouse className="h-8 w-8 text-green-600" />
                        </div>
                    </Card>
                    <Card className="p-6">
                        <div className="flex items-center justify-between">
                            <div>
                                <p className="text-sm text-muted-foreground">المخزن الافتراضي</p>
                                <p className="text-lg font-semibold">
                                    {warehouses.find(w => w.isDefault)?.name || "-"}
                                </p>
                            </div>
                            <MapPin className="h-8 w-8 text-yellow-600" />
                        </div>
                    </Card>
                </div>

                {/* Warehouses Table */}
                <Card>
                    <div className="p-6">
                        <h2 className="text-xl font-bold mb-4">قائمة المخازن</h2>
                        <Table>
                            <TableHeader>
                                <TableRow>
                                    <TableHead className="text-right">اسم المخزن</TableHead>
                                    <TableHead className="text-right">الموقع</TableHead>
                                    <TableHead className="text-right">الوصف</TableHead>
                                    <TableHead className="text-right">الحالة</TableHead>
                                    <TableHead className="text-right">افتراضي</TableHead>
                                    <TableHead className="text-right">إجراءات</TableHead>
                                </TableRow>
                            </TableHeader>
                            <TableBody>
                                {warehouses.length === 0 ? (
                                    <TableRow>
                                        <TableCell colSpan={6} className="text-center text-gray-500 py-8">
                                            لا توجد مخازن
                                        </TableCell>
                                    </TableRow>
                                ) : (
                                    warehouses.map((warehouse) => (
                                        <TableRow key={warehouse.id}>
                                            <TableCell className="font-medium">{warehouse.name}</TableCell>
                                            <TableCell>{warehouse.location || "-"}</TableCell>
                                            <TableCell className="max-w-xs truncate">
                                                {warehouse.description || "-"}
                                            </TableCell>
                                            <TableCell>
                                                <span
                                                    className={`inline-block px-2 py-1 rounded text-sm ${warehouse.isActive
                                                            ? "bg-green-100 text-green-700 dark:bg-green-900 dark:text-green-300"
                                                            : "bg-gray-100 text-gray-700 dark:bg-gray-800 dark:text-gray-300"
                                                        }`}
                                                >
                                                    {warehouse.isActive ? "نشط" : "غير نشط"}
                                                </span>
                                            </TableCell>
                                            <TableCell>
                                                {warehouse.isDefault ? (
                                                    <span className="inline-block px-2 py-1 bg-yellow-100 text-yellow-700 dark:bg-yellow-900 dark:text-yellow-300 rounded text-sm">
                                                        افتراضي
                                                    </span>
                                                ) : (
                                                    <Button
                                                        size="sm"
                                                        variant="outline"
                                                        onClick={() => handleSetDefault(warehouse)}
                                                    >
                                                        تعيين كافتراضي
                                                    </Button>
                                                )}
                                            </TableCell>
                                            <TableCell>
                                                <div className="flex gap-2">
                                                    {can("warehouses", "edit") && (
                                                        <Button
                                                            size="sm"
                                                            variant="ghost"
                                                            onClick={() => handleEdit(warehouse)}
                                                        >
                                                            <Edit className="h-4 w-4" />
                                                        </Button>
                                                    )}
                                                    {can("warehouses", "delete") && !warehouse.isDefault && (
                                                        <Button
                                                            size="sm"
                                                            variant="ghost"
                                                            onClick={() => handleDelete(warehouse)}
                                                            className="text-red-600 hover:text-red-700"
                                                        >
                                                            <Trash2 className="h-4 w-4" />
                                                        </Button>
                                                    )}
                                                </div>
                                            </TableCell>
                                        </TableRow>
                                    ))
                                )}
                            </TableBody>
                        </Table>
                    </div>
                </Card>

                {/* Add/Edit Dialog */}
                <Dialog open={isDialogOpen} onOpenChange={handleCloseDialog}>
                    <DialogContent dir="rtl">
                        <DialogHeader>
                            <DialogTitle>
                                {editingWarehouse ? "تعديل المخزن" : "مخزن جديد"}
                            </DialogTitle>
                        </DialogHeader>
                        <form onSubmit={handleSubmit} className="space-y-4">
                            <div className="space-y-2">
                                <Label htmlFor="name">اسم المخزن *</Label>
                                <Input
                                    id="name"
                                    value={formData.name}
                                    onChange={(e) =>
                                        setFormData({ ...formData, name: e.target.value })
                                    }
                                    placeholder="مثال: المخزن الرئيسي"
                                    required
                                />
                            </div>

                            <div className="space-y-2">
                                <Label htmlFor="location">الموقع</Label>
                                <Input
                                    id="location"
                                    value={formData.location}
                                    onChange={(e) =>
                                        setFormData({ ...formData, location: e.target.value })
                                    }
                                    placeholder="مثال: الطابق الأول"
                                />
                            </div>

                            <div className="space-y-2">
                                <Label htmlFor="description">الوصف</Label>
                                <Textarea
                                    id="description"
                                    value={formData.description}
                                    onChange={(e) =>
                                        setFormData({ ...formData, description: e.target.value })
                                    }
                                    placeholder="وصف المخزن..."
                                    rows={3}
                                />
                            </div>

                            <div className="flex items-center justify-between">
                                <Label htmlFor="isActive">مخزن نشط</Label>
                                <Switch
                                    id="isActive"
                                    checked={formData.isActive}
                                    onCheckedChange={(checked) =>
                                        setFormData({ ...formData, isActive: checked })
                                    }
                                />
                            </div>

                            <div className="flex items-center justify-between">
                                <Label htmlFor="isDefault">تعيين كمخزن افتراضي</Label>
                                <Switch
                                    id="isDefault"
                                    checked={formData.isDefault}
                                    onCheckedChange={(checked) =>
                                        setFormData({ ...formData, isDefault: checked })
                                    }
                                />
                            </div>

                            <DialogFooter>
                                <Button type="button" variant="outline" onClick={handleCloseDialog}>
                                    إلغاء
                                </Button>
                                <Button type="submit">
                                    {editingWarehouse ? "حفظ التعديلات" : "إضافة المخزن"}
                                </Button>
                            </DialogFooter>
                        </form>
                    </DialogContent>
                </Dialog>
            </div>
        </div>
    );
};

export default Warehouses;
