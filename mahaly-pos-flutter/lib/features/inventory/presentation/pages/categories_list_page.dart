/// Categories List Page - Manage product categories.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart' as drift;

import '../../../../core/constants/dimensions.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/localization/arb/app_localizations.dart';

/// Categories Provider
final categoriesProvider = FutureProvider<List<ProductCategoryEntity>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.productsDao.getAllCategories();
});

class CategoriesListPage extends ConsumerWidget {
  const CategoriesListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final categoriesAsync = ref.watch(categoriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.categories_title),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddCategory(context, ref),
          ),
        ],
      ),
      body: categoriesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('خطأ: $e')),
        data: (categories) {
          if (categories.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.category_outlined,
                    size: 64,
                    color: theme.colorScheme.outline,
                  ),
                  const SizedBox(height: AppDimensions.spacingM),
                  Text(
                    l10n.categories_noCategories,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.spacingL),
                  FilledButton.icon(
                    onPressed: () => _showAddCategory(context, ref),
                    icon: const Icon(Icons.add),
                    label: Text(l10n.categories_addCategory),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(AppDimensions.paddingM),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              return _buildCategoryCard(context, ref, category, theme, l10n);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddCategory(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildCategoryCard(
    BuildContext context,
    WidgetRef ref,
    ProductCategoryEntity category,
    ThemeData theme,
    AppLocalizations l10n,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppDimensions.spacingS),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primaryContainer,
          child: Icon(
            Icons.category,
            color: theme.colorScheme.onPrimaryContainer,
          ),
        ),
        title: Text(
          category.nameAr.isNotEmpty ? category.nameAr : category.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(category.name),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => _showEditCategory(context, ref, category),
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => _confirmDelete(context, ref, category, l10n),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddCategory(BuildContext context, WidgetRef ref) {
    _showCategoryDialog(context, ref, null);
  }

  void _showEditCategory(
    BuildContext context,
    WidgetRef ref,
    ProductCategoryEntity category,
  ) {
    _showCategoryDialog(context, ref, category);
  }

  void _showCategoryDialog(
    BuildContext context,
    WidgetRef ref,
    ProductCategoryEntity? category,
  ) {
    final nameController = TextEditingController(text: category?.name ?? '');
    final nameArController = TextEditingController(
      text: category?.nameAr ?? '',
    );
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          category == null
              ? l10n.categories_addCategory
              : l10n.categories_editCategory,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: l10n.categories_name,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: AppDimensions.spacingM),
            TextField(
              controller: nameArController,
              decoration: InputDecoration(
                labelText: l10n.categories_nameAr,
                border: const OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.general_cancel),
          ),
          FilledButton(
            onPressed: () async {
              final db = ref.read(appDatabaseProvider);
              if (category == null) {
                // Add new
                await db.productsDao.insertCategory(
                  ProductCategoriesCompanion.insert(
                    id: const Uuid().v4(),
                    name: nameController.text.trim(),
                    nameAr: nameArController.text.trim(),
                  ),
                );
              } else {
                // Update
                await (db.update(
                  db.productCategories,
                )..where((c) => c.id.equals(category.id))).write(
                  ProductCategoriesCompanion(
                    name: drift.Value(nameController.text.trim()),
                    nameAr: drift.Value(nameArController.text.trim()),
                  ),
                );
              }
              ref.invalidate(categoriesProvider);
              Navigator.pop(ctx);
            },
            child: Text(l10n.general_save),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    ProductCategoryEntity category,
    AppLocalizations l10n,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.categories_deleteCategory),
        content: Text(l10n.general_confirmDelete),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.general_cancel),
          ),
          TextButton(
            onPressed: () async {
              final db = ref.read(appDatabaseProvider);
              await db.productsDao.deleteCategory(category.id);
              ref.invalidate(categoriesProvider);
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
}
