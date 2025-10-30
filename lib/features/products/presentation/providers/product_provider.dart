import 'package:product/core/di.dart';
import 'package:product/features/products/domain/entities/product.dart';
import 'package:product/features/products/domain/repositories/product_repository.dart';
import 'package:riverpod/riverpod.dart';

final productNotifierProvider =
    AsyncNotifierProvider<ProductNotifier, List<Product>>(
      () => ProductNotifier(),
    );

class ProductNotifier extends AsyncNotifier<List<Product>> {
  late final ProductRepository _repo;
  @override
  Future<List<Product>> build() async {
    _repo = ref.read(productRepositoryProvider);
    return _repo.getProducts();
  }

  Future<void> refreshProducts() async {
    state = const AsyncValue.loading();
    try {
      final products = await _repo.getProducts();
      state = AsyncValue.data(products);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
