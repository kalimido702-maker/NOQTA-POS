'use client';

import { useEffect, useState } from 'react';
import { Card, CardContent, CardHeader, CardTitle, CardDescription } from '@/components/ui/card';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Badge } from '@/components/ui/badge';
import { Label } from '@/components/ui/label';
import { Checkbox } from '@/components/ui/checkbox';
import { Textarea } from '@/components/ui/textarea';
import {
    Table,
    TableBody,
    TableCell,
    TableHead,
    TableHeader,
    TableRow,
} from '@/components/ui/table';
import {
    Dialog,
    DialogContent,
    DialogDescription,
    DialogFooter,
    DialogHeader,
    DialogTitle,
} from '@/components/ui/dialog';
import {
    Package,
    Plus,
    Edit,
    Trash2,
    Loader2,
    CheckCircle,
    XCircle,
    Crown,
    Star,
    Zap,
} from 'lucide-react';
import api from '@/lib/api';

interface Feature {
    id: string;
    name: string;
    path: string;
}

interface PackageType {
    id: string;
    name: string;
    name_ar: string;
    description: string | null;
    price: number;
    duration_months: number;
    max_products: number;
    max_users: number;
    max_branches: number;
    max_whatsapp_accounts: number;
    features: string[];
    is_active: boolean;
    created_at: string;
}

export default function PackagesPage() {
    const [packages, setPackages] = useState<PackageType[]>([]);
    const [features, setFeatures] = useState<Feature[]>([]);
    const [isLoading, setIsLoading] = useState(true);
    const [showDialog, setShowDialog] = useState(false);
    const [isSaving, setIsSaving] = useState(false);
    const [editingPackage, setEditingPackage] = useState<PackageType | null>(null);
    const [deleteConfirm, setDeleteConfirm] = useState<string | null>(null);

    const [formData, setFormData] = useState({
        name: '',
        name_ar: '',
        description: '',
        price: 0,
        duration_months: 12,
        max_products: 100,
        max_users: 1,
        max_branches: 1,
        max_whatsapp_accounts: 0,
        features: [] as string[],
        is_active: true,
    });

    useEffect(() => {
        fetchData();
    }, []);

    const fetchData = async () => {
        setIsLoading(true);
        try {
            const [packagesRes, featuresRes] = await Promise.all([
                api.get('/packages'),
                api.get('/packages/features'),
            ]);
            setPackages(packagesRes.data.data || []);
            setFeatures(featuresRes.data.data || []);
        } catch (error) {
            console.error('Error fetching packages:', error);
        } finally {
            setIsLoading(false);
        }
    };

    const resetForm = () => {
        setFormData({
            name: '',
            name_ar: '',
            description: '',
            price: 0,
            duration_months: 12,
            max_products: 100,
            max_users: 1,
            max_branches: 1,
            max_whatsapp_accounts: 0,
            features: [],
            is_active: true,
        });
        setEditingPackage(null);
    };

    const openCreateDialog = () => {
        resetForm();
        setShowDialog(true);
    };

    const openEditDialog = (pkg: PackageType) => {
        setEditingPackage(pkg);
        setFormData({
            name: pkg.name,
            name_ar: pkg.name_ar,
            description: pkg.description || '',
            price: pkg.price,
            duration_months: pkg.duration_months,
            max_products: pkg.max_products,
            max_users: pkg.max_users,
            max_branches: pkg.max_branches,
            max_whatsapp_accounts: pkg.max_whatsapp_accounts,
            features: pkg.features,
            is_active: pkg.is_active,
        });
        setShowDialog(true);
    };

    const handleSave = async () => {
        if (!formData.name || !formData.name_ar) {
            alert('يرجى ملء جميع الحقول المطلوبة');
            return;
        }

        setIsSaving(true);
        try {
            if (editingPackage) {
                await api.put(`/packages/${editingPackage.id}`, formData);
            } else {
                await api.post('/packages', formData);
            }
            setShowDialog(false);
            resetForm();
            fetchData();
        } catch (error) {
            console.error('Error saving package:', error);
            alert('حدث خطأ أثناء الحفظ');
        } finally {
            setIsSaving(false);
        }
    };

    const handleDelete = async (id: string) => {
        try {
            await api.delete(`/packages/${id}`);
            setDeleteConfirm(null);
            fetchData();
        } catch (error: any) {
            alert(error.response?.data?.message || 'فشل حذف الباقة');
        }
    };

    const toggleFeature = (featureId: string) => {
        setFormData((prev) => ({
            ...prev,
            features: prev.features.includes(featureId)
                ? prev.features.filter((f) => f !== featureId)
                : [...prev.features, featureId],
        }));
    };

    const selectAllFeatures = () => {
        setFormData((prev) => ({
            ...prev,
            features: features.map((f) => f.id),
        }));
    };

    const clearAllFeatures = () => {
        setFormData((prev) => ({
            ...prev,
            features: [],
        }));
    };

    const getPackageIcon = (name: string) => {
        if (name.toLowerCase().includes('enterprise')) return <Crown className="h-5 w-5 text-yellow-500" />;
        if (name.toLowerCase().includes('pro')) return <Star className="h-5 w-5 text-blue-500" />;
        return <Zap className="h-5 w-5 text-green-500" />;
    };

    if (isLoading) {
        return (
            <div className="flex items-center justify-center h-64">
                <Loader2 className="h-8 w-8 animate-spin text-primary" />
            </div>
        );
    }

    return (
        <div className="space-y-6">
            {/* Header */}
            <div className="flex items-center justify-between">
                <div>
                    <h1 className="text-3xl font-bold flex items-center gap-2">
                        <Package className="h-8 w-8" />
                        إدارة الباقات
                    </h1>
                    <p className="text-muted-foreground mt-1">
                        إنشاء وإدارة باقات الاشتراك والمميزات
                    </p>
                </div>
                <Button onClick={openCreateDialog}>
                    <Plus className="ml-2 h-4 w-4" />
                    باقة جديدة
                </Button>
            </div>

            {/* Stats */}
            <div className="grid gap-4 md:grid-cols-3">
                <Card>
                    <CardContent className="pt-6">
                        <div className="text-2xl font-bold">{packages.length}</div>
                        <p className="text-sm text-muted-foreground">إجمالي الباقات</p>
                    </CardContent>
                </Card>
                <Card>
                    <CardContent className="pt-6">
                        <div className="text-2xl font-bold text-green-500">
                            {packages.filter((p) => p.is_active).length}
                        </div>
                        <p className="text-sm text-muted-foreground">باقات نشطة</p>
                    </CardContent>
                </Card>
                <Card>
                    <CardContent className="pt-6">
                        <div className="text-2xl font-bold text-blue-500">{features.length}</div>
                        <p className="text-sm text-muted-foreground">ميزة متاحة</p>
                    </CardContent>
                </Card>
            </div>

            {/* Packages Grid */}
            <div className="grid gap-6 md:grid-cols-2 lg:grid-cols-3">
                {packages.map((pkg) => (
                    <Card key={pkg.id} className={`relative ${!pkg.is_active ? 'opacity-60' : ''}`}>
                        <CardHeader>
                            <div className="flex items-center justify-between">
                                <div className="flex items-center gap-2">
                                    {getPackageIcon(pkg.name)}
                                    <CardTitle>{pkg.name_ar}</CardTitle>
                                </div>
                                <Badge variant={pkg.is_active ? 'default' : 'secondary'}>
                                    {pkg.is_active ? 'نشط' : 'غير نشط'}
                                </Badge>
                            </div>
                            <CardDescription>{pkg.description}</CardDescription>
                        </CardHeader>
                        <CardContent>
                            <div className="space-y-4">
                                <div className="text-3xl font-bold">
                                    {pkg.price === 0 ? 'مجاني' : `${pkg.price} جنيه`}
                                    {pkg.price > 0 && (
                                        <span className="text-sm font-normal text-muted-foreground">
                                            /{pkg.duration_months} شهر
                                        </span>
                                    )}
                                </div>

                                <div className="space-y-2 text-sm">
                                    <div className="flex justify-between">
                                        <span>المنتجات:</span>
                                        <span className="font-medium">
                                            {pkg.max_products === -1 ? 'غير محدود' : pkg.max_products}
                                        </span>
                                    </div>
                                    <div className="flex justify-between">
                                        <span>المستخدمين:</span>
                                        <span className="font-medium">
                                            {pkg.max_users === -1 ? 'غير محدود' : pkg.max_users}
                                        </span>
                                    </div>
                                    <div className="flex justify-between">
                                        <span>الفروع:</span>
                                        <span className="font-medium">
                                            {pkg.max_branches === -1 ? 'غير محدود' : pkg.max_branches}
                                        </span>
                                    </div>
                                    <div className="flex justify-between">
                                        <span>حسابات واتساب:</span>
                                        <span className="font-medium">{pkg.max_whatsapp_accounts}</span>
                                    </div>
                                </div>

                                <div className="pt-2">
                                    <p className="text-xs text-muted-foreground mb-2">
                                        المميزات ({pkg.features.length}/{features.length}):
                                    </p>
                                    <div className="flex flex-wrap gap-1">
                                        {pkg.features.slice(0, 5).map((f) => (
                                            <Badge key={f} variant="outline" className="text-xs">
                                                {features.find((feat) => feat.id === f)?.name || f}
                                            </Badge>
                                        ))}
                                        {pkg.features.length > 5 && (
                                            <Badge variant="outline" className="text-xs">
                                                +{pkg.features.length - 5}
                                            </Badge>
                                        )}
                                    </div>
                                </div>

                                <div className="flex gap-2 pt-2">
                                    <Button
                                        variant="outline"
                                        size="sm"
                                        className="flex-1"
                                        onClick={() => openEditDialog(pkg)}
                                    >
                                        <Edit className="h-4 w-4 ml-1" />
                                        تعديل
                                    </Button>
                                    <Button
                                        variant="ghost"
                                        size="sm"
                                        className="text-destructive"
                                        onClick={() => setDeleteConfirm(pkg.id)}
                                    >
                                        <Trash2 className="h-4 w-4" />
                                    </Button>
                                </div>
                            </div>
                        </CardContent>
                    </Card>
                ))}
            </div>

            {/* Create/Edit Dialog */}
            <Dialog open={showDialog} onOpenChange={setShowDialog}>
                <DialogContent className="max-w-2xl max-h-[90vh] overflow-y-auto">
                    <DialogHeader>
                        <DialogTitle>
                            {editingPackage ? 'تعديل باقة' : 'إنشاء باقة جديدة'}
                        </DialogTitle>
                        <DialogDescription>
                            حدد تفاصيل الباقة والمميزات المتاحة
                        </DialogDescription>
                    </DialogHeader>

                    <div className="grid gap-4 py-4">
                        <div className="grid grid-cols-2 gap-4">
                            <div className="grid gap-2">
                                <Label>الاسم (إنجليزي) *</Label>
                                <Input
                                    value={formData.name}
                                    onChange={(e) => setFormData({ ...formData, name: e.target.value })}
                                    placeholder="Pro"
                                    dir="ltr"
                                />
                            </div>
                            <div className="grid gap-2">
                                <Label>الاسم (عربي) *</Label>
                                <Input
                                    value={formData.name_ar}
                                    onChange={(e) => setFormData({ ...formData, name_ar: e.target.value })}
                                    placeholder="الباقة الاحترافية"
                                />
                            </div>
                        </div>

                        <div className="grid gap-2">
                            <Label>الوصف</Label>
                            <Textarea
                                value={formData.description}
                                onChange={(e) => setFormData({ ...formData, description: e.target.value })}
                                placeholder="وصف مختصر للباقة..."
                            />
                        </div>

                        <div className="grid grid-cols-2 gap-4">
                            <div className="grid gap-2">
                                <Label>السعر (جنيه)</Label>
                                <Input
                                    type="number"
                                    value={formData.price}
                                    onChange={(e) =>
                                        setFormData({ ...formData, price: parseFloat(e.target.value) || 0 })
                                    }
                                />
                            </div>
                            <div className="grid gap-2">
                                <Label>المدة (شهر)</Label>
                                <Input
                                    type="number"
                                    value={formData.duration_months}
                                    onChange={(e) =>
                                        setFormData({ ...formData, duration_months: parseInt(e.target.value) || 12 })
                                    }
                                />
                            </div>
                        </div>

                        <div className="grid grid-cols-4 gap-4">
                            <div className="grid gap-2">
                                <Label>المنتجات</Label>
                                <Input
                                    type="number"
                                    value={formData.max_products}
                                    onChange={(e) =>
                                        setFormData({ ...formData, max_products: parseInt(e.target.value) || 0 })
                                    }
                                    placeholder="-1 = غير محدود"
                                />
                            </div>
                            <div className="grid gap-2">
                                <Label>المستخدمين</Label>
                                <Input
                                    type="number"
                                    value={formData.max_users}
                                    onChange={(e) =>
                                        setFormData({ ...formData, max_users: parseInt(e.target.value) || 0 })
                                    }
                                />
                            </div>
                            <div className="grid gap-2">
                                <Label>الفروع</Label>
                                <Input
                                    type="number"
                                    value={formData.max_branches}
                                    onChange={(e) =>
                                        setFormData({ ...formData, max_branches: parseInt(e.target.value) || 0 })
                                    }
                                />
                            </div>
                            <div className="grid gap-2">
                                <Label>واتساب</Label>
                                <Input
                                    type="number"
                                    value={formData.max_whatsapp_accounts}
                                    onChange={(e) =>
                                        setFormData({
                                            ...formData,
                                            max_whatsapp_accounts: parseInt(e.target.value) || 0,
                                        })
                                    }
                                />
                            </div>
                        </div>

                        <div className="space-y-3">
                            <div className="flex items-center justify-between">
                                <Label>المميزات المتاحة</Label>
                                <div className="flex gap-2">
                                    <Button variant="outline" size="sm" onClick={selectAllFeatures}>
                                        تحديد الكل
                                    </Button>
                                    <Button variant="outline" size="sm" onClick={clearAllFeatures}>
                                        إلغاء الكل
                                    </Button>
                                </div>
                            </div>
                            <div className="grid grid-cols-2 md:grid-cols-3 gap-2 max-h-[200px] overflow-y-auto border rounded-lg p-3">
                                {features.map((feature) => (
                                    <label
                                        key={feature.id}
                                        className="flex items-center gap-2 cursor-pointer hover:bg-muted p-1 rounded"
                                    >
                                        <Checkbox
                                            checked={formData.features.includes(feature.id)}
                                            onCheckedChange={() => toggleFeature(feature.id)}
                                        />
                                        <span className="text-sm">{feature.name}</span>
                                    </label>
                                ))}
                            </div>
                            <p className="text-xs text-muted-foreground">
                                تم تحديد {formData.features.length} من {features.length} ميزة
                            </p>
                        </div>

                        <div className="flex items-center gap-2">
                            <Checkbox
                                id="is_active"
                                checked={formData.is_active}
                                onCheckedChange={(checked) =>
                                    setFormData({ ...formData, is_active: checked as boolean })
                                }
                            />
                            <Label htmlFor="is_active">الباقة نشطة</Label>
                        </div>
                    </div>

                    <DialogFooter>
                        <Button variant="outline" onClick={() => setShowDialog(false)}>
                            إلغاء
                        </Button>
                        <Button onClick={handleSave} disabled={isSaving}>
                            {isSaving ? (
                                <>
                                    <Loader2 className="ml-2 h-4 w-4 animate-spin" />
                                    جاري الحفظ...
                                </>
                            ) : editingPackage ? (
                                'تحديث'
                            ) : (
                                'إنشاء'
                            )}
                        </Button>
                    </DialogFooter>
                </DialogContent>
            </Dialog>

            {/* Delete Confirmation */}
            <Dialog open={!!deleteConfirm} onOpenChange={() => setDeleteConfirm(null)}>
                <DialogContent>
                    <DialogHeader>
                        <DialogTitle>تأكيد الحذف</DialogTitle>
                        <DialogDescription>
                            هل أنت متأكد من حذف هذه الباقة؟ لا يمكن التراجع عن هذا الإجراء.
                        </DialogDescription>
                    </DialogHeader>
                    <DialogFooter>
                        <Button variant="outline" onClick={() => setDeleteConfirm(null)}>
                            إلغاء
                        </Button>
                        <Button
                            variant="destructive"
                            onClick={() => deleteConfirm && handleDelete(deleteConfirm)}
                        >
                            حذف
                        </Button>
                    </DialogFooter>
                </DialogContent>
            </Dialog>
        </div>
    );
}
