import 'package:product/features/products/domain/entities/product.dart';

class ProductModel extends Product {
  ProductModel({
    required int id,
    required String name,
    required String description,
    required double price,
    required String imageUrl,
  }) : super(
         id: id,
         name: name,
         description: description,
         price: price,
         imageUrl: imageUrl,
       );

  // factory ProductModel.fromJson(Map<String, dynamic> json) {
  //   return ProductModel(
  //     id: json['id'],
  //     name: json['title'],
  //     description: json['description'],
  //     price: (json['price'] as num).toDouble(),
  //     imageUrl: json['imageUrl'],
  //   );
  // }

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    // --- Safe Parsing for All Fields ---

    // 1. ID: Safely read as int. If null or wrong type, default to 0.
    final id = json['id'] is int ? json['id'] as int : 0;

    // 2. TITLE: Safely read as String. If null, use a default value.
    final title = json['title'] is String
        ? json['title'] as String
        : 'No Title';

    // 3. PRICE: Safely read as num (to handle both int and double), then convert to double.
    // If null or wrong type, default to 0.0.
    final price = json['price'] is num
        ? (json['price'] as num).toDouble()
        : 0.0;

    // 4. DESCRIPTION: Most likely culprit! Safely check type, then provide a default if null.
    final description = json['description'] is String
        ? json['description'] as String
        : 'No description available.';

    // 5. IMAGE: Safely check type, then provide a default if null.
    final image = json['image'] is String
        ? json['image'] as String
        : 'https://via.placeholder.com/150'; // Use a placeholder image if the URL is missing.

    return ProductModel(
      id: id,
      name: title,
      price: price,
      description: description,
      imageUrl: image,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
    };
  }
}
