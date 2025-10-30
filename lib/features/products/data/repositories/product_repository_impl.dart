import 'package:product/features/products/data/data_sources/product_remote_data_source.dart';
import 'package:product/features/products/domain/entities/product.dart';
import 'package:product/features/products/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;
  ProductRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Product>> getProducts() async {
    final productmodels = await remoteDataSource.getProducts();
    return productmodels;
  }
}
