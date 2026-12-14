import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http_task/core/route/app_route.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(30, 20, 30, 22),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton.icon(
          onPressed: () {
            // ScaffoldMessenger.of(context).showSnackBar(
            //   const SnackBar(content: Text('All products added to cart')),
            // );
            Get.toNamed(AppRoute.payment);
          },
          icon: const Icon(Icons.shopping_bag_outlined, color: Colors.white),
          label: InkWell(
            child: const Text(
              'ADD ALL TO CART',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xff6542E7),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            elevation: 0,
          ),
        ),
      ),
    );
  }
}
