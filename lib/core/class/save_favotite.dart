import 'dart:convert';

import 'package:http_task/modle/products_modle.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService {
  static const String favoritesKey = 'favorite_products';

  static Future<List<ProductsModel>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final favoriteProducts = prefs.getStringList(favoritesKey) ?? [];

    return favoriteProducts.map((productJson) {
      final productMap = jsonDecode(productJson);

      return ProductsModel.fromJson(Map<String, dynamic>.from(productMap));
    }).toList();
  }

  static Future<bool> isFavorite(ProductsModel product) async {
    final favorites = await getFavorites();

    return favorites.any((favoriteProduct) => favoriteProduct.id == product.id);
  }

  static Future<void> toggleFavorite(ProductsModel product) async {
    final prefs = await SharedPreferences.getInstance();

    final favoriteProducts = prefs.getStringList(favoritesKey) ?? [];

    final productJson = jsonEncode(product.toJson());

    final productIndex = favoriteProducts.indexWhere((item) {
      final savedProduct = ProductsModel.fromJson(
        Map<String, dynamic>.from(jsonDecode(item)),
      );

      return savedProduct.id == product.id;
    });

    if (productIndex != -1) {
      // المنتج موجود، احذفه
      favoriteProducts.removeAt(productIndex);
    } else {
      // المنتج غير موجود، أضفه
      favoriteProducts.add(productJson);
    }

    await prefs.setStringList(favoritesKey, favoriteProducts);
  }
}
