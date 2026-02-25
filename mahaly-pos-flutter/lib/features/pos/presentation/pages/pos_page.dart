/// POS Page - Main Point of Sale screen.
/// Matches Electron POSv2.tsx layout.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/dimensions.dart';
import '../../../../core/localization/arb/app_localizations.dart';
import '../../domain/entities/pos_product.dart';
import '../../domain/repositories/pos_repository.dart';
import '../providers/cart_state.dart';
import '../providers/pos_data_provider.dart';
import '../widgets/product_card.dart';
import '../widgets/cart_panel.dart';
import '../widgets/checkout_dialog.dart';
import '../widgets/pending_orders_strip.dart';

/// POS Page - Point of Sale interface
class POSPage extends ConsumerStatefulWidget {
  const POSPage({super.key});

  @override
  ConsumerState<POSPage> createState() => _POSPageState();
}

class _POSPageState extends ConsumerState<POSPage> {
  final _searchController = TextEditingController();
  String _selectedCategory = 'all';
  String _searchQuery = '';

  // Settings (TODO: replace with SettingsProvider)
  final double _taxRate = 14.0;
  final String _currency = 'ج.م';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<POSProduct> _filterProducts(
    List<POSProduct> products,
    List<ProductCategory> categories,
  ) {
    return products.where((p) {
      final matchSearch =
          p.nameAr.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          p.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          (p.barcode?.contains(_searchQuery) ?? false);

      final matchCategory =
          _selectedCategory == 'all' ||
          (_selectedCategory == 'no-category'
              ? p.categoryName == null
              : p.categoryId == _selectedCategory);

      return matchSearch && matchCategory;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final posData = ref.watch(posDataProvider);

    // Show loading state
    if (posData.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // Show error state
    if (posData.error != null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text('Error: ${posData.error}'),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => ref.read(posDataProvider.notifier).refresh(),
                child: const Text('إعادة المحاولة'),
              ),
            ],
          ),
        ),
      );
    }

    final filteredProducts = _filterProducts(
      posData.products,
      posData.categories,
    );

    return Scaffold(
      body: Row(
        children: [
          // Products Section (left)
          Expanded(
            flex: 2,
            child: Column(
              children: [
                // Search and Categories
                _buildHeader(l10n, posData.categories),

                // Pending Orders Strip
                const PendingOrdersStrip(),

                // Products Grid
                Expanded(child: _buildProductsGrid(l10n, filteredProducts)),
              ],
            ),
          ),

          // Cart Section (right)
          SizedBox(
            width: 380,
            child: CartPanel(
              currency: _currency,
              taxRate: _taxRate,
              onCheckout: _handleCheckout,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(AppLocalizations l10n, List<ProductCategory> categories) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      child: Column(
        children: [
          // Search Bar
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: l10n.pos_searchProducts,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              ),
              filled: true,
            ),
            onChanged: (value) => setState(() => _searchQuery = value),
          ),

          const SizedBox(height: AppDimensions.spacingM),

          // Category Chips
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildCategoryChip('all', l10n.pos_allCategories, theme),
                const SizedBox(width: AppDimensions.spacingS),
                ...categories.map(
                  (cat) => Padding(
                    padding: const EdgeInsets.only(
                      right: AppDimensions.spacingS,
                    ),
                    child: _buildCategoryChip(cat.id, cat.nameAr, theme),
                  ),
                ),
                _buildCategoryChip('no-category', l10n.pos_noCategory, theme),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String id, String label, ThemeData theme) {
    final isSelected = _selectedCategory == id;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => setState(() => _selectedCategory = id),
      backgroundColor: theme.colorScheme.surface,
      selectedColor: theme.colorScheme.primaryContainer,
      labelStyle: TextStyle(
        color: isSelected
            ? theme.colorScheme.onPrimaryContainer
            : theme.colorScheme.onSurface,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }

  Widget _buildProductsGrid(AppLocalizations l10n, List<POSProduct> products) {
    if (products.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 64,
              color: Theme.of(
                context,
              ).colorScheme.outline.withValues(alpha: 0.3),
            ),
            const SizedBox(height: AppDimensions.spacingM),
            Text(
              l10n.pos_noProducts,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).colorScheme.outline,
              ),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 200,
        childAspectRatio: 0.75,
        crossAxisSpacing: AppDimensions.spacingM,
        mainAxisSpacing: AppDimensions.spacingM,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return ProductCard(
          product: product,
          currency: _currency,
          onAddToCart: () => _addToCart(product),
        );
      },
    );
  }

  void _addToCart(POSProduct product) {
    ref.read(cartStateProvider.notifier).addToCart(product);
  }

  void _handleCheckout() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) =>
          CheckoutDialog(currency: _currency, taxRate: _taxRate),
    );
  }
}
