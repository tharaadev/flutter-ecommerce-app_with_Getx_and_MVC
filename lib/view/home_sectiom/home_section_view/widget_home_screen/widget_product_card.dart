import 'package:flutter/material.dart';
import 'package:http_task/core/class/crud_class.dart';
import 'package:http_task/core/constant/app_color.dart';
import 'package:http_task/core/constant/app_style.dart';
import 'package:http_task/core/services/product_firestore_services.dart';
import 'package:http_task/modle/products_modle.dart';

class ProductCard extends StatefulWidget {
  final ProductsModel product;

  const ProductCard({super.key, required this.product});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool isLoading = false;

  Future<void> deleteFavorite(ProductsModel product) async {
    final firestoreId = product.firestoreId;

    if (firestoreId == null || firestoreId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('معرّف المنتج في Firestore غير موجود')),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      await ProductFirestoreService().deleteProduct(firestoreId);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم حذف المنتج من Firestore')),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('فشل حذف المنتج: $e')));
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xffF1F3FA),
              borderRadius: BorderRadius.circular(27),
            ),
            child: Image.network(
              widget.product.images?.isNotEmpty == true
                  ? widget.product.images!.first
                  : '',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.image_not_supported);
              },
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          widget.product.category?.name ?? widget.product.title ?? '',
          style: AppTextStyle.productNameBlack15,
        ),
        const SizedBox(height: 3),
        Row(
          children: [
            IconButton(
              onPressed: isLoading
                  ? null
                  : () => deleteFavorite(widget.product),
              icon: isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Icon(Icons.delete, color: AppColor.red),
            ),
            Text(
              '\$${widget.product.price} USD',
              style: AppTextStyle.priceGrey14,
            ),
          ],
        ),
      ],
    );
  }
}
