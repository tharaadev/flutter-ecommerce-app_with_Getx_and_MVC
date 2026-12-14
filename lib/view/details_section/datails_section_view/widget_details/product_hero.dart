import 'package:flutter/material.dart';
import 'package:http_task/view/details_section/datails_section_view/widget_details/round_button.dart';
import 'package:http_task/modle/products_modle.dart';

class ProductHero extends StatelessWidget {
  final ProductsModel product;
  final bool isFavorite;
  final VoidCallback onFavoriteChanged;

  const ProductHero({
    super.key,
    required this.product,
    required this.isFavorite,
    required this.onFavoriteChanged,
  });

  static const pageBlue = Color(0xFFF0F3FB);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 320,
      color: pageBlue,
      child: Stack(
        children: [
          Positioned(
            top: 48,
            left: 22,
            child: RoundButton(
              icon: Icons.arrow_back,
              onPressed: () => Navigator.pop(context),
              background: Colors.transparent,
              iconSize: 27,
            ),
          ),

          Positioned(
            top: 54,
            right: 22,
            child: RoundButton(
              icon: isFavorite ? Icons.favorite : Icons.favorite_border,
              onPressed: onFavoriteChanged,
              background: Colors.white.withOpacity(.95),
              iconColor: isFavorite ? Colors.redAccent : Colors.black,
              iconSize: 27,
            ),
          ),

          // Positioned.fill(
          //   top: 62,
          //   bottom: 8,
          //   child: Padding(
          //     padding: const EdgeInsets.symmetric(horizontal: 68),
          //     child: Image.network(
          //       product.category?.image ?? "",
          //       fit: BoxFit.contain,
          //     ),
          //   ),
          // ),
          Positioned.fill(
            top: 62,
            bottom: 8,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 68),
              child: Center(
                child:
                    product.images != null &&
                        product.images!.isNotEmpty &&
                        product.images!.first.trim().isNotEmpty
                    ? Image.network(
                        product.images!.first,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.broken_image_outlined,
                            size: 80,
                            color: Colors.grey,
                          );
                        },
                      )
                    : const Icon(
                        Icons.image_not_supported_outlined,
                        size: 80,
                        color: Colors.grey,
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
