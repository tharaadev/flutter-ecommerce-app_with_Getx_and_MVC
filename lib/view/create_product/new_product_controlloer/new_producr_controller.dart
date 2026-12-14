import 'package:get/get.dart';

import 'package:http_task/core/services/product_firestore_services.dart';

class AddProductService extends GetxController {
  final ProductFirestoreService _productService;

  AddProductService({required ProductFirestoreService productService})
    : _productService = productService;

  Future<String> addProduct({
    required String title,
    required double price,
    required String description,
    required int categoryId,
    required String image,
  }) {
    final data = <String, dynamic>{
      'title': title,
      'price': price,
      'description': description,
      'categoryId': categoryId,
      'images': [image],
      'creationAt': DateTime.now().toIso8601String(),
      'updatedAt': DateTime.now().toIso8601String(),
    };

    return _productService.addProductData(data);
  }
}
