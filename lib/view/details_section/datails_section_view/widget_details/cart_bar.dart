import 'package:flutter/material.dart';
import 'package:http_task/core/constant/app_color.dart';

class AddToCartBar extends StatelessWidget {
  final double bottomInset;
  final int quantity;
  final String selectedSize;
  final VoidCallback onPressed;

  const AddToCartBar({
    super.key,
    required this.bottomInset,
    required this.quantity,
    required this.selectedSize,
    required this.onPressed,
  });

  static const purple = Color(0xFF6337E8);

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 29,
      right: 29,
      bottom: 25 + bottomInset,
      child: SizedBox(
        height: 56,
        child: FilledButton.icon(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: AppColor.purple,
            foregroundColor: AppColor.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          icon: const Icon(Icons.shopping_bag_outlined, size: 23),
          label: const Text(
            'ADD TO CART',
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}
