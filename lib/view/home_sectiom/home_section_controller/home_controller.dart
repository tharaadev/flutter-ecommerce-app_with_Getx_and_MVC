import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import 'package:http_task/core/class/status_class.dart';

import 'package:http_task/core/services/product_firestore_services.dart';
import 'package:http_task/modle/products_modle.dart';

class ProductController extends GetxController {
  @override
  void onInit() {
    getData();
    super.onInit();
  }

  ProductController(this._productService);

  final ProductFirestoreService _productService;

  StatusClasses status = StatusClasses.isLoading;
  List<ProductsModel> products = [];

  Future<void> getData() async {
    status = StatusClasses.isLoading;
    update();

    try {
      products = await _productService.getProducts();
      debugPrint('Products count: ${products.length}');
      debugPrint('Products data: ${products.map((e) => e.title).toList()}');
      status = products.isEmpty ? StatusClasses.noData : StatusClasses.success;
    } catch (e, stackTrace) {
      debugPrint('Firestore products error: $e');
      debugPrintStack(stackTrace: stackTrace);

      status = StatusClasses.getAnotherError(message: 'تعذّر تحميل المنتجات');
    }

    update();
  }
}
