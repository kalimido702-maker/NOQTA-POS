/// Add/Edit Product Dialog - Matches Electron with 3 tabs.
/// Tab 1: Basic Info (Name, Category, Unit, Stock, Barcode)
/// Tab 2: Pricing (Cost, Sale Price, Image)
/// Tab 3: Multiple Units (ProductUnits with conversions)

import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import '../../../../core/constants/dimensions.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/localization/arb/app_localizations.dart';
import '../../domain/entities/product.dart';
import '../providers/product_provider.dart';

class AddProductDialog extends ConsumerStatefulWidget {
  final Product? product;
  const AddProductDialog({super.key, this.product});

  @override
  ConsumerState<AddProductDialog> createState() => _AddProductDialogState();
}

class _AddProductDialogState extends ConsumerState<AddProductDialog>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _formKey = GlobalKey<FormState>();

  // Form fields
  late TextEditingController _nameController;
  late TextEditingController _barcodeController;
  late TextEditingController _skuController;
  late TextEditingController _stockController;
  late TextEditingController _minStockController;
  late TextEditingController _costPriceController;
  late TextEditingController _salePriceController;
  late TextEditingController _descriptionController;

  String? _selectedCategoryId;
  String? _selectedUnitId;
  bool _trackStock = true;
  bool _isActive = true;
  bool _isLoading = false;

  // Image
  String? _imagePath;

  // Price Types
  Map<String, TextEditingController> _priceControllers = {};
  List<PriceTypeEntity> _priceTypes = [];

  // Product Units (for editing existing products)
  List<ProductUnitEntity> _productUnits = [];
  List<UnitEntity> _units = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);

    final p = widget.product;
    _nameController = TextEditingController(text: p?.name ?? '');
    _barcodeController = TextEditingController(text: p?.barcode ?? '');
    _skuController = TextEditingController(text: p?.sku ?? '');
    _stockController = TextEditingController(text: '0');
    _minStockController = TextEditingController(text: '${p?.minStock ?? 10}');
    _costPriceController = TextEditingController(text: '${p?.costPrice ?? 0}');
    _salePriceController = TextEditingController(text: '${p?.salePrice ?? 0}');
    _descriptionController = TextEditingController(text: p?.description ?? '');
    _selectedCategoryId = p?.categoryId;
    _selectedUnitId = p?.unitId;
    _trackStock = p?.trackStock ?? true;
    _isActive = p?.isActive ?? true;
    _imagePath = p?.image;

    _loadData();
  }

  Future<void> _loadData() async {
    final db = ref.read(appDatabaseProvider);

    // Load price types
    final priceTypes = await db.select(db.priceTypes).get();

    // Load units
    final units = await db.select(db.units).get();

    setState(() {
      _priceTypes = priceTypes;
      _units = units;
      for (final pt in priceTypes) {
        _priceControllers[pt.id] = TextEditingController(text: '0');
      }
    });

    if (widget.product != null) {
      await _loadProductUnits();
    }
  }

  Future<void> _loadProductUnits() async {
    if (widget.product == null) return;
    final db = ref.read(appDatabaseProvider);
    final units = await (db.select(
      db.productUnits,
    )..where((u) => u.productId.equals(widget.product!.id))).get();
    setState(() => _productUnits = units);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _nameController.dispose();
    _barcodeController.dispose();
    _skuController.dispose();
    _stockController.dispose();
    _minStockController.dispose();
    _costPriceController.dispose();
    _salePriceController.dispose();
    _descriptionController.dispose();
    for (final c in _priceControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  /// Pick image from file system
  Future<void> _pickImage() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: false,
      );

      if (result != null && result.files.single.path != null) {
        final originalPath = result.files.single.path!;
        final file = File(originalPath);

        // Check file size (max 2MB)
        final fileSize = await file.length();
        if (fileSize > 2 * 1024 * 1024) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('الصورة كبيرة جداً. الحد الأقصى 2 ميجابايت'),
                backgroundColor: Colors.red,
              ),
            );
          }
          return;
        }

        // Copy to app documents directory
        final appDir = await getApplicationDocumentsDirectory();
        final imagesDir = Directory('${appDir.path}/product_images');
        if (!await imagesDir.exists()) {
          await imagesDir.create(recursive: true);
        }

        final fileName = '${const Uuid().v4()}${p.extension(originalPath)}';
        final newPath = '${imagesDir.path}/$fileName';
        await file.copy(newPath);

        setState(() {
          _imagePath = newPath;
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('تم اختيار الصورة بنجاح'),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('خطأ: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  /// Remove selected image
  void _removeImage() {
    setState(() {
      _imagePath = null;
    });
  }

  /// Generate EAN-13 barcode
  void _generateBarcode() {
    // Prefix: 200 for internal products
    const prefix = '200';
    final random = Random();
    final randomPart = List.generate(9, (_) => random.nextInt(10)).join();
    final barcodeWithoutCheck = prefix + randomPart;

    // Calculate check digit for EAN-13
    int sum = 0;
    for (int i = 0; i < 12; i++) {
      final digit = int.parse(barcodeWithoutCheck[i]);
      sum += digit * (i % 2 == 0 ? 1 : 3);
    }
    final checkDigit = (10 - (sum % 10)) % 10;
    final fullBarcode = barcodeWithoutCheck + checkDigit.toString();

    setState(() {
      _barcodeController.text = fullBarcode;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('تم توليد الباركود: $fullBarcode')));
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final notifier = ref.read(productNotifierProvider.notifier);
      final isEditing = widget.product != null;

      final productData = Product(
        id: widget.product?.id ?? const Uuid().v4(),
        name: _nameController.text.trim(),
        barcode: _barcodeController.text.trim().isEmpty
            ? null
            : _barcodeController.text.trim(),
        sku: _skuController.text.trim().isEmpty
            ? null
            : _skuController.text.trim(),
        categoryId: _selectedCategoryId,
        unitId: _selectedUnitId,
        costPrice: double.tryParse(_costPriceController.text) ?? 0,
        salePrice: double.tryParse(_salePriceController.text) ?? 0,
        minStock: int.tryParse(_minStockController.text) ?? 10,
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        trackStock: _trackStock,
        isActive: _isActive,
        image: _imagePath,
        createdAt: widget.product?.createdAt ?? DateTime.now(),
        updatedAt: DateTime.now(),
      );

      if (isEditing) {
        await notifier.update(productData);
      } else {
        await notifier.create(productData);
      }

      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('خطأ: $e'), backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final categoriesAsync = ref.watch(activeCategoriesProvider);
    final isEditing = widget.product != null;

    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700, maxHeight: 700),
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              isEditing ? l10n.products_editProduct : l10n.products_addProduct,
            ),
            bottom: TabBar(
              controller: _tabController,
              tabs: [
                Tab(text: l10n.products_basicInfo),
                Tab(text: l10n.products_pricingTab),
                Tab(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(l10n.products_unitsTab),
                      if (!isEditing)
                        Padding(
                          padding: const EdgeInsets.only(right: 4),
                          child: Icon(
                            Icons.lock,
                            size: 14,
                            color: theme.colorScheme.outline,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          body: Form(
            key: _formKey,
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildBasicInfoTab(l10n, theme, categoriesAsync),
                _buildPricingTab(l10n, theme),
                _buildUnitsTab(l10n, theme),
              ],
            ),
          ),
          bottomNavigationBar: Container(
            padding: const EdgeInsets.all(AppDimensions.paddingM),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: theme.dividerColor)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(l10n.general_cancel),
                ),
                const SizedBox(width: AppDimensions.spacingM),
                FilledButton(
                  onPressed: _isLoading ? null : _save,
                  child: _isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(l10n.general_save),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Tab 1: Basic Info
  Widget _buildBasicInfoTab(
    AppLocalizations l10n,
    ThemeData theme,
    AsyncValue<List<Category>> categoriesAsync,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Name (required)
          TextFormField(
            controller: _nameController,
            decoration: InputDecoration(
              labelText: '${l10n.products_nameAr} *',
              border: const OutlineInputBorder(),
            ),
            validator: (v) =>
                v == null || v.isEmpty ? l10n.general_required : null,
          ),
          const SizedBox(height: AppDimensions.spacingM),

          // Category
          categoriesAsync.when(
            loading: () => const LinearProgressIndicator(),
            error: (_, __) => const SizedBox.shrink(),
            data: (categories) {
              return DropdownButtonFormField<String>(
                value: _selectedCategoryId,
                decoration: InputDecoration(
                  labelText: l10n.products_category,
                  border: const OutlineInputBorder(),
                ),
                items: [
                  DropdownMenuItem<String>(
                    value: null,
                    child: Text(l10n.products_noCategory),
                  ),
                  ...categories.map((c) {
                    return DropdownMenuItem(
                      value: c.id,
                      child: Text(c.nameAr ?? c.name),
                    );
                  }),
                ],
                onChanged: (v) => setState(() => _selectedCategoryId = v),
              );
            },
          ),
          const SizedBox(height: AppDimensions.spacingM),

          // Unit
          DropdownButtonFormField<String>(
            value: _selectedUnitId,
            decoration: InputDecoration(
              labelText: '${l10n.products_unit} *',
              border: const OutlineInputBorder(),
            ),
            items: _units.map((u) {
              return DropdownMenuItem(
                value: u.id,
                child: Text('${u.name} (${u.symbol ?? ""})'),
              );
            }).toList(),
            onChanged: (v) => setState(() => _selectedUnitId = v),
            validator: (v) => v == null ? l10n.general_required : null,
          ),
          const SizedBox(height: AppDimensions.spacingM),

          // Stock & Min Stock
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _stockController,
                  decoration: InputDecoration(
                    labelText: '${l10n.products_stock} *',
                    border: const OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: AppDimensions.spacingM),
              Expanded(
                child: TextFormField(
                  controller: _minStockController,
                  decoration: InputDecoration(
                    labelText: l10n.products_minStock,
                    border: const OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingM),

          // Barcode with Generate button
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _barcodeController,
                  decoration: InputDecoration(
                    labelText: l10n.products_barcode,
                    border: const OutlineInputBorder(),
                    hintText: 'أدخل الباركود أو ولّد واحد',
                  ),
                ),
              ),
              const SizedBox(width: AppDimensions.spacingS),
              FilledButton.icon(
                onPressed: _generateBarcode,
                icon: const Icon(Icons.qr_code, size: 18),
                label: Text(l10n.inventory_generateBarcode),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingM),

          // SKU
          TextFormField(
            controller: _skuController,
            decoration: InputDecoration(
              labelText: l10n.products_sku,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: AppDimensions.spacingM),

          // Description
          TextFormField(
            controller: _descriptionController,
            decoration: InputDecoration(
              labelText: l10n.products_description,
              border: const OutlineInputBorder(),
            ),
            maxLines: 2,
          ),
          const SizedBox(height: AppDimensions.spacingM),

          // Switches
          SwitchListTile(
            title: Text(l10n.products_trackStock),
            value: _trackStock,
            onChanged: (v) => setState(() => _trackStock = v),
          ),
          SwitchListTile(
            title: Text(l10n.products_isActive),
            value: _isActive,
            onChanged: (v) => setState(() => _isActive = v),
          ),
        ],
      ),
    );
  }

  /// Tab 2: Pricing & Image
  Widget _buildPricingTab(AppLocalizations l10n, ThemeData theme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cost Price
          TextFormField(
            controller: _costPriceController,
            decoration: InputDecoration(
              labelText: '${l10n.products_costPrice} *',
              border: const OutlineInputBorder(),
              helperText: 'مهم لحساب جرد المخزون والأرباح',
              suffixText: 'ج.م',
            ),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            validator: (v) {
              if (v == null || v.isEmpty) return l10n.general_required;
              if (double.tryParse(v) == null) return l10n.products_invalidPrice;
              return null;
            },
          ),
          const SizedBox(height: AppDimensions.spacingL),

          // Sale Price
          TextFormField(
            controller: _salePriceController,
            decoration: InputDecoration(
              labelText: '${l10n.products_salePrice} *',
              border: const OutlineInputBorder(),
              suffixText: 'ج.م',
            ),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            validator: (v) {
              if (v == null || v.isEmpty) return l10n.general_required;
              if (double.tryParse(v) == null) return l10n.products_invalidPrice;
              return null;
            },
          ),
          const SizedBox(height: AppDimensions.spacingL),

          // Price Types (if available)
          if (_priceTypes.isNotEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.paddingM),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'أسعار إضافية (جملة، قطاعي، ...)',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spacingM),
                    ..._priceTypes.map((pt) {
                      return Padding(
                        padding: const EdgeInsets.only(
                          bottom: AppDimensions.spacingS,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Row(
                                children: [
                                  Text(pt.name),
                                  if (pt.isDefault)
                                    Container(
                                      margin: const EdgeInsets.only(right: 8),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color:
                                            theme.colorScheme.primaryContainer,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text(
                                        'افتراضي',
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: theme
                                              .colorScheme
                                              .onPrimaryContainer,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: TextField(
                                controller: _priceControllers[pt.id],
                                decoration: const InputDecoration(
                                  border: OutlineInputBorder(),
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  suffixText: 'ج.م',
                                ),
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                      decimal: true,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          const SizedBox(height: AppDimensions.spacingL),

          // Image Section with working picker
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.inventory_productImage,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (_imagePath != null)
                        TextButton.icon(
                          onPressed: _removeImage,
                          icon: const Icon(
                            Icons.delete,
                            size: 16,
                            color: Colors.red,
                          ),
                          label: const Text(
                            'إزالة',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.spacingM),
                  InkWell(
                    onTap: _pickImage,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                    child: Container(
                      height: 150,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: _imagePath != null
                              ? theme.colorScheme.primary
                              : theme.colorScheme.outline.withValues(
                                  alpha: 0.5,
                                ),
                          width: _imagePath != null ? 2 : 1,
                        ),
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusM,
                        ),
                        color: _imagePath != null
                            ? theme.colorScheme.primaryContainer.withValues(
                                alpha: 0.1,
                              )
                            : null,
                      ),
                      child: _imagePath != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusM - 1,
                              ),
                              child: Image.file(
                                File(_imagePath!),
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) =>
                                    _buildImagePlaceholder(theme),
                              ),
                            )
                          : _buildImagePlaceholder(theme),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImagePlaceholder(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.add_photo_alternate,
            size: 48,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(height: 8),
          Text(
            'اضغط لاختيار صورة',
            style: TextStyle(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'الحد الأقصى: 2 ميجابايت',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.outline,
            ),
          ),
        ],
      ),
    );
  }

  /// Tab 3: Multiple Units
  Widget _buildUnitsTab(AppLocalizations l10n, ThemeData theme) {
    final isEditing = widget.product != null;

    if (!isEditing) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock, size: 64, color: theme.colorScheme.outline),
            const SizedBox(height: AppDimensions.spacingM),
            Text(
              'احفظ المنتج أولاً',
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'يجب حفظ المنتج قبل إضافة وحدات متعددة',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        // Header with Add button
        Container(
          padding: const EdgeInsets.all(AppDimensions.paddingM),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'وحدات المنتج',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              FilledButton.icon(
                onPressed: _showAddUnitDialog,
                icon: const Icon(Icons.add, size: 18),
                label: const Text('إضافة وحدة'),
              ),
            ],
          ),
        ),

        // Units List
        Expanded(
          child: _productUnits.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.inventory_2,
                        size: 64,
                        color: theme.colorScheme.outline,
                      ),
                      const SizedBox(height: AppDimensions.spacingM),
                      Text(
                        'لا توجد وحدات مضافة',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.outline,
                        ),
                      ),
                      Text(
                        'اضغط "إضافة وحدة" لإضافة وحدة جديدة',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.outline,
                        ),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingM,
                  ),
                  itemCount: _productUnits.length,
                  itemBuilder: (context, index) {
                    final productUnit = _productUnits[index];
                    // Find unit name
                    final unit = _units.firstWhere(
                      (u) => u.id == productUnit.unitId,
                      orElse: () => _units.isNotEmpty
                          ? _units.first
                          : UnitEntity(
                              id: '',
                              name: 'وحدة',
                              symbol: null,
                              isDefault: false,
                              createdAt: DateTime.now(),
                              syncStatus: 'pending',
                            ),
                    );
                    return Card(
                      margin: const EdgeInsets.only(
                        bottom: AppDimensions.spacingS,
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: theme.colorScheme.primaryContainer,
                          child: Text(
                            '${productUnit.conversionFactor.toInt()}',
                          ),
                        ),
                        title: Text(unit.name),
                        subtitle: Text(
                          'معامل التحويل: ${productUnit.conversionFactor} - السعر: ${productUnit.salePrice} ج.م',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () => _showEditUnitDialog(productUnit),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _deleteUnit(productUnit),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  void _showAddUnitDialog() {
    // TODO: Implement add unit dialog
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('قريباً - إضافة وحدة')));
  }

  void _showEditUnitDialog(ProductUnitEntity unit) {
    // TODO: Implement edit unit dialog
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('قريباً - تعديل وحدة')));
  }

  Future<void> _deleteUnit(ProductUnitEntity unit) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('حذف الوحدة'),
        content: const Text('هل أنت متأكد من حذف هذه الوحدة؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('حذف', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final db = ref.read(appDatabaseProvider);
      await (db.delete(
        db.productUnits,
      )..where((u) => u.id.equals(unit.id))).go();
      await _loadProductUnits();
    }
  }
}
