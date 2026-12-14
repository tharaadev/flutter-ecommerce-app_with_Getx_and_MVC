import 'package:flutter/material.dart';
import 'package:http_task/core/class/save_favotite.dart';
import 'package:http_task/view/details_section/datails_section_view/widget_details/cart_bar.dart';
import 'package:http_task/view/details_section/datails_section_view/widget_details/product_content.dart';
import 'package:http_task/view/details_section/datails_section_view/widget_details/product_hero.dart';
import 'package:http_task/modle/products_modle.dart';

class ProductDetailsPage extends StatefulWidget {
  final ProductsModel product;

  const ProductDetailsPage({super.key, required this.product});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int quantity = 1;
  String selectedSize = 'S';
  bool isFavorite = false;
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: ProductHero(
                  product: widget.product,
                  isFavorite: isFavorite,
                  onFavoriteChanged: () {
                    FavoritesService.toggleFavorite(widget.product).then((_) {
                      setState(() {
                        isFavorite = !isFavorite;
                      });
                    });
                  },
                ),
              ),

              SliverToBoxAdapter(
                child: ProductContent(
                  product: widget.product,
                  quantity: quantity,
                  selectedSize: selectedSize,
                  isExpanded: isExpanded,
                  onQuantityChanged: (value) {
                    setState(() {
                      quantity = value;
                    });
                  },
                  onSizeChanged: (size) {
                    setState(() {
                      selectedSize = size;
                    });
                  },
                  onDescriptionChanged: () {
                    setState(() {
                      isExpanded = !isExpanded;
                    });
                  },
                ),
              ),

              SliverToBoxAdapter(child: SizedBox(height: 106 + bottomInset)),
            ],
          ),

          AddToCartBar(
            bottomInset: bottomInset,
            quantity: quantity,
            selectedSize: selectedSize,
            onPressed: () {
              _showMessage(
                '$quantity × $selectedSize Purple Hoodie added to cart',
              );
            },
          ),
        ],
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }
}
