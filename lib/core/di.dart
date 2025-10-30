import 'package:product/features/products/data/data_sources/product_remote_data_source.dart';
import 'package:product/features/products/data/data_sources/product_remote_data_source_impl.dart';
import 'package:product/features/products/data/repositories/product_repository_impl.dart';
import 'package:product/features/products/domain/repositories/product_repository.dart';
import 'package:riverpod/riverpod.dart';
import 'package:dio/dio.dart';

/// Provides the base URL string for all API calls.
final baseUrlProvider = Provider<String>((_) => 'https://fakestoreapi.com');

/// Provides the configured Dio instance, which we use for HTTP requests.
final apiClientProvider = Provider<Dio>((ref) {
  final baseUrl = ref.watch(baseUrlProvider);
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 10), // 10 seconds timeout
      receiveTimeout: const Duration(seconds: 10), // 10 seconds timeout
    ),
  );

  // In a real app, you might add interceptors here for logging or auth headers.
  return dio;
});

// --- 2. Feature Providers ---

final productRemoteDataSourceProvider = Provider<ProductRemoteDataSource>((
  ref,
) {
  final api = ref.watch(apiClientProvider);
  return ProductRemoteDataSourceImpl(api);
});

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  final ds = ref.watch(productRemoteDataSourceProvider);
  return ProductRepositoryImpl(ds);
});
