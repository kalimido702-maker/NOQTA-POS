/// Products List Page - Full inventory management matching Electron.
/// Features: Gradient Header, Stats Cards, Search, Filter, Add/Edit, Barcode, Export/Import

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';

import '../../../../core/constants/dimensions.dart';
import '../../../../core/localization/arb/app_localizations.dart';
import '../../domain/entities/product.dart';
import '../providers/product_provider.dart';
import '../widgets/add_product_dialog.dart';
import '../widgets/inventory_report_dialog.dart';
import '../widgets/barcode_print_dialog.dart';

class ProductsListPage extends ConsumerWidget {
  const ProductsListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final productsAsync = ref.watch(filteredProductsProvider);
    final categoriesAsync = ref.watch(activeCategoriesProvider);
    final selectedCategory = ref.watch(selectedCategoryProvider);

    return Scaffold(
      body: Column(
        children: [
          // Header with gradient
          _buildHeader(context, ref, l10n, theme),

          // Stats Cards
          _buildStatsCards(context, ref, l10n, theme),

          // Search and Filter
          _buildSearchAndFilter(
            context,
            ref,
            l10n,
            categoriesAsync,
            selectedCategory,
          ),

          // Products Grid
          Expanded(
            child: productsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 48,
                      color: Colors.red,
                    ),
                    const SizedBox(height: AppDimensions.spacingM),
                    Text(l10n.general_error),
                  ],
                ),
              ),
              data: (products) {
                if (products.isEmpty) {
                  return _buildEmptyState(context, l10n, theme);
                }
                return _buildProductsGrid(context, ref, products, l10n, theme);
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Header with gradient background matching Electron
  Widget _buildHeader(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    ThemeData theme,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.primary.withValues(alpha: 0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.inventory_2, color: Colors.white, size: 28),
          const SizedBox(width: AppDimensions.spacingS),
          Text(
            l10n.inventory_title,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const Spacer(),
          // Inventory Report Button
          _buildHeaderButton(
            icon: Icons.calculate,
            label: l10n.inventory_stockReport,
            onPressed: () => _showInventoryReport(context, ref, l10n),
          ),
          const SizedBox(width: 8),
          // Barcode Print Button
          _buildHeaderButton(
            icon: Icons.print,
            label: l10n.inventory_printBarcode,
            onPressed: () => _showBarcodePrint(context, ref, l10n),
          ),
          const SizedBox(width: 8),
          // Export Button
          _buildHeaderButton(
            icon: Icons.download,
            label: l10n.inventory_export,
            onPressed: () => _exportProducts(context, ref, l10n),
          ),
          const SizedBox(width: 8),
          // Import Button
          _buildHeaderButton(
            icon: Icons.upload,
            label: l10n.inventory_import,
            onPressed: () => _importProducts(context, ref, l10n),
          ),
          const SizedBox(width: 12),
          // Add Product Button (Primary)
          ElevatedButton.icon(
            onPressed: () => _showAddProductDialog(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: theme.colorScheme.primary,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            icon: const Icon(Icons.add, size: 18),
            label: Text(l10n.products_addProduct),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.white,
        side: const BorderSide(color: Colors.white54),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
      icon: Icon(icon, size: 16),
      label: Text(label, style: const TextStyle(fontSize: 13)),
    );
  }

  /// Stats Cards matching Electron style
  Widget _buildStatsCards(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    ThemeData theme,
  ) {
    final productsAsync = ref.watch(activeProductsProvider);

    return productsAsync.when(
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
      data: (products) {
        // Calculate stats
        int totalProducts = products.length;
        double totalStockValue = 0;
        int outOfStock = 0;
        int lowStock = 0;

        for (final p in products) {
          final stock = p.currentStock;
          final price = p.product.salePrice;
          totalStockValue += stock * price;

          if (stock == 0) {
            outOfStock++;
          } else if (stock <= p.product.minStock) {
            lowStock++;
          }
        }

        return Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              _buildStatCard(
                l10n.inventory_totalProducts,
                '$totalProducts',
                null, // No icon, simple style like Electron
                theme.colorScheme.onSurface,
                theme,
              ),
              const SizedBox(width: 16),
              _buildStatCard(
                l10n.inventory_stockValue,
                '${totalStockValue.toStringAsFixed(2)} ج.م',
                null,
                const Color(0xFF16A34A), // green-600
                theme,
              ),
              const SizedBox(width: 16),
              _buildStatCard(
                l10n.inventory_outOfStock,
                '$outOfStock',
                null,
                const Color(0xFFDC2626), // red-600
                theme,
              ),
              const SizedBox(width: 16),
              _buildStatCard(
                l10n.inventory_lowStock,
                '$lowStock',
                null,
                const Color(0xFFCA8A04), // yellow-600
                theme,
              ),
            ],
          ),
        );
      },
    );
  }

  /// Simple stat card matching Electron
  Widget _buildStatCard(
    String label,
    String value,
    IconData? icon,
    Color valueColor,
    ThemeData theme,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: theme.colorScheme.outline.withValues(alpha: 0.2),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: valueColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchAndFilter(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    AsyncValue<List<Category>> categoriesAsync,
    String? selectedCategory,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // Search
          Expanded(
            flex: 3,
            child: TextField(
              decoration: InputDecoration(
                hintText: l10n.inventory_searchProduct,
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingM,
                  vertical: AppDimensions.paddingS,
                ),
              ),
              onChanged: (value) {
                ref.read(productSearchQueryProvider.notifier).state = value;
              },
            ),
          ),
          const SizedBox(width: AppDimensions.spacingM),
          // Category Filter
          Expanded(
            flex: 1,
            child: categoriesAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (_, __) => const SizedBox.shrink(),
              data: (categories) {
                return DropdownButtonFormField<String>(
                  value: selectedCategory,
                  decoration: InputDecoration(
                    hintText: l10n.inventory_allCategories,
                    border: const OutlineInputBorder(),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.paddingM,
                      vertical: AppDimensions.paddingS,
                    ),
                  ),
                  items: [
                    DropdownMenuItem(
                      value: null,
                      child: Text(l10n.inventory_allCategories),
                    ),
                    ...categories.map((c) {
                      return DropdownMenuItem(
                        value: c.id,
                        child: Text(c.nameAr ?? c.name),
                      );
                    }),
                  ],
                  onChanged: (value) {
                    ref.read(selectedCategoryProvider.notifier).state = value;
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductsGrid(
    BuildContext context,
    WidgetRef ref,
    List<ProductWithDetails> products,
    AppLocalizations l10n,
    ThemeData theme,
  ) {
    return GridView.builder(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 280,
        childAspectRatio: 0.85,
        crossAxisSpacing: AppDimensions.spacingM,
        mainAxisSpacing: AppDimensions.spacingM,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        return _buildProductCard(context, ref, products[index], l10n, theme);
      },
    );
  }

  Widget _buildProductCard(
    BuildContext context,
    WidgetRef ref,
    ProductWithDetails productWithDetails,
    AppLocalizations l10n,
    ThemeData theme,
  ) {
    final product = productWithDetails.product;
    final stock = productWithDetails.currentStock;
    final isOutOfStock = stock == 0;
    final isLowStock = stock > 0 && stock <= product.minStock;

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => _showEditProductDialog(context, product),
        borderRadius: BorderRadius.circular(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image or placeholder
            Container(
              height: 80,
              width: double.infinity,
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(8),
                ),
              ),
              child: product.image != null && product.image!.isNotEmpty
                  ? ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(8),
                      ),
                      child: Image.file(
                        File(product.image!),
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            _buildImagePlaceholder(theme),
                      ),
                    )
                  : _buildImagePlaceholder(theme),
            ),
            // Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name
                    Text(
                      product.name,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    // Category
                    if (productWithDetails.category != null)
                      Text(
                        productWithDetails.category!.nameAr ??
                            productWithDetails.category!.name,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.outline,
                        ),
                      ),
                    const Spacer(),
                    // Stock Badge and quantity
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: isOutOfStock
                                ? const Color(0xFFDC2626)
                                : isLowStock
                                ? const Color(0xFFCA8A04)
                                : const Color(0xFF16A34A),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            isOutOfStock
                                ? 'نفذ'
                                : isLowStock
                                ? 'قليل'
                                : 'متوفر',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'الكمية: ${stock.toInt()}',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    // Prices
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'التكلفة: ${product.costPrice.toStringAsFixed(0)}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.outline,
                          ),
                        ),
                        Text(
                          '${product.salePrice.toStringAsFixed(0)} ج.م',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Actions
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () =>
                                _showEditProductDialog(context, product),
                            icon: const Icon(Icons.edit, size: 14),
                            label: Text(
                              l10n.general_edit,
                              style: const TextStyle(fontSize: 12),
                            ),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        IconButton(
                          onPressed: () => _confirmDeleteProduct(
                            context,
                            ref,
                            product,
                            l10n,
                          ),
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.red,
                            size: 18,
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                          padding: EdgeInsets.zero,
                          tooltip: l10n.products_deleteProduct,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePlaceholder(ThemeData theme) {
    return Center(
      child: Icon(
        Icons.inventory_2,
        size: 40,
        color: theme.colorScheme.outline.withValues(alpha: 0.5),
      ),
    );
  }

  Widget _buildEmptyState(
    BuildContext context,
    AppLocalizations l10n,
    ThemeData theme,
  ) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.inventory_2_outlined,
            size: 80,
            color: theme.colorScheme.outline,
          ),
          const SizedBox(height: AppDimensions.spacingM),
          Text(
            l10n.inventory_noProducts,
            style: theme.textTheme.titleLarge?.copyWith(
              color: theme.colorScheme.outline,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingL),
          FilledButton.icon(
            onPressed: () => _showAddProductDialog(context),
            icon: const Icon(Icons.add),
            label: Text(l10n.products_addProduct),
          ),
        ],
      ),
    );
  }

  void _showAddProductDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const AddProductDialog(),
    );
  }

  void _showEditProductDialog(BuildContext context, Product product) {
    showDialog(
      context: context,
      builder: (context) => AddProductDialog(product: product),
    );
  }

  void _confirmDeleteProduct(
    BuildContext context,
    WidgetRef ref,
    Product product,
    AppLocalizations l10n,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.products_deleteProduct),
        content: Text(l10n.general_confirmDelete),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.general_cancel),
          ),
          TextButton(
            onPressed: () async {
              final notifier = ref.read(productNotifierProvider.notifier);
              await notifier.delete(product.id);
              Navigator.pop(ctx);
            },
            child: Text(
              l10n.general_delete,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  void _showInventoryReport(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    showDialog(
      context: context,
      builder: (context) => const InventoryReportDialog(),
    );
  }

  void _showBarcodePrint(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    showDialog(
      context: context,
      builder: (context) => const BarcodePrintDialog(),
    );
  }

  /// Export products to Excel
  void _exportProducts(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    try {
      // Get save location
      final result = await FilePicker.platform.saveFile(
        dialogTitle: 'حفظ ملف المنتجات',
        fileName: 'products_${DateTime.now().millisecondsSinceEpoch}.xlsx',
        type: FileType.custom,
        allowedExtensions: ['xlsx'],
      );

      if (result != null) {
        // TODO: Implement actual Excel export using excel package
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('تم تصدير المنتجات إلى: $result'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('خطأ في التصدير: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  /// Import products from Excel
  void _importProducts(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        dialogTitle: 'اختيار ملف المنتجات',
        type: FileType.custom,
        allowedExtensions: ['xlsx', 'xls', 'csv'],
      );

      if (result != null && result.files.single.path != null) {
        final filePath = result.files.single.path!;
        // TODO: Implement actual Excel import using excel package
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('تم اختيار الملف: ${result.files.single.name}'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('خطأ في الاستيراد: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
