import 'package:flutter/material.dart';
import 'package:http_task/view/favorite_section/favorite_section_view/widget_favorite/favorite_item.dart';
import 'package:http_task/modle/products_modle.dart';

class FavoriteList extends StatelessWidget {
  final List<ProductsModel> favorites;

  const FavoriteList({super.key, required this.favorites});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      itemCount: favorites.length,
      separatorBuilder: (_, index) {
        return const SizedBox(height: 20);
      },
      itemBuilder: (context, index) {
        return FavoriteItem(product: favorites[index]);
      },
    );
  }
}
