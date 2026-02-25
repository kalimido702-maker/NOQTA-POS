/// ==================== Get Products UseCase ====================

import '../../../../core/network/api_result.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

class GetProductsUseCase {
  final ProductRepository _repository;

  GetProductsUseCase(this._repository);

  Future<ApiResult<List<Product>>> call() {
    return _repository.getAllProducts();
  }
}

class GetProductByIdUseCase {
  final ProductRepository _repository;

  GetProductByIdUseCase(this._repository);

  Future<ApiResult<Product>> call(String id) {
    return _repository.getProductById(id);
  }
}

class GetProductByBarcodeUseCase {
  final ProductRepository _repository;

  GetProductByBarcodeUseCase(this._repository);

  Future<ApiResult<Product>> call(String barcode) {
    return _repository.getProductByBarcode(barcode);
  }
}

class SearchProductsUseCase {
  final ProductRepository _repository;

  SearchProductsUseCase(this._repository);

  Future<ApiResult<List<Product>>> call(String query) {
    return _repository.searchProducts(query);
  }
}

class CreateProductUseCase {
  final ProductRepository _repository;

  CreateProductUseCase(this._repository);

  Future<ApiResult<Product>> call(Product product) {
    return _repository.createProduct(product);
  }
}

class UpdateProductUseCase {
  final ProductRepository _repository;

  UpdateProductUseCase(this._repository);

  Future<ApiResult<Product>> call(Product product) {
    return _repository.updateProduct(product);
  }
}

class DeleteProductUseCase {
  final ProductRepository _repository;

  DeleteProductUseCase(this._repository);

  Future<ApiResult<void>> call(String id) {
    return _repository.deleteProduct(id);
  }
}
