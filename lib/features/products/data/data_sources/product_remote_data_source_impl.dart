import 'package:dio/dio.dart';
import 'package:product/features/products/data/data_sources/product_remote_data_source.dart';
import 'package:product/features/products/data/models/product_model.dart';

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final Dio client;
  ProductRemoteDataSourceImpl(this.client);

  @override
  Future<List<ProductModel>> getProducts() async {
    final response = await client.get('/products');
    final dataList = response.data as List;
    return dataList
        .map((data) => ProductModel.fromJson(data as Map<String, dynamic>))
        .toList();
  }
}
