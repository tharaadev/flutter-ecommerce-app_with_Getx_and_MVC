import 'package:flutter/material.dart';
import 'package:http_task/view/favorite_section/favorite_section_view/widget_favorite/products_image.dart';
import 'package:http_task/view/favorite_section/favorite_section_view/widget_favorite/products_info.dart';
import 'package:http_task/modle/products_modle.dart';

class FavoriteItem extends StatelessWidget {
  final ProductsModel product;

  const FavoriteItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 124,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xffF3F5FC),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        children: [
          ProductImage(product: product),

          const SizedBox(width: 16),

          ProductInfo(product: product),
        ],
      ),
    );
  }
}
