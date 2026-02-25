/// POS Product - Product model adapted for POS operations.
/// Maps from Product entity with additional POS-specific fields.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'pos_product.freezed.dart';
part 'pos_product.g.dart';

@freezed
class POSProduct with _$POSProduct {
  const factory POSProduct({
    required String id,
    required String name,
    required String nameAr,
    required double price,
    @Default(0) int stock,
    String? barcode,
    String? categoryId,
    String? categoryName,
    String? image,
    Map<String, double>? prices,
  }) = _POSProduct;

  factory POSProduct.fromJson(Map<String, dynamic> json) =>
      _$POSProductFromJson(json);
}
