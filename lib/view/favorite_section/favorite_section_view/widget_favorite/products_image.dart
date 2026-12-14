import 'package:flutter/material.dart';
import 'package:http_task/modle/products_modle.dart';

class ProductImage extends StatelessWidget {
  final ProductsModel product;

  const ProductImage({required this.product});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      height: 100,
      child: Image.network('${product.category?.image}', fit: BoxFit.cover),
    );
  }
}
