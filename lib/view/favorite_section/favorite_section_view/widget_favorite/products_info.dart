import 'package:flutter/material.dart';
import 'package:http_task/core/constant/app_color.dart';
import 'package:http_task/core/constant/app_style.dart';
import 'package:http_task/modle/products_modle.dart';

class ProductInfo extends StatelessWidget {
  final ProductsModel product;

  const ProductInfo({required this.product});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  product.title ?? '',
                  style: AppTextStyle.cardTitlePurple14,
                  //  const TextStyle(
                  //   color: Color(0xff6242D8),
                  //   fontSize: 14,
                  //   fontWeight: FontWeight.bold,
                  // ),
                ),
              ),
              Text(
                product.price?.toString() ?? '',
                style: AppTextStyle.priceBlack15,
                // style: const TextStyle(
                //   fontSize: 15,
                //   fontWeight: FontWeight.bold,
                // ),
              ),
            ],
          ),

          const SizedBox(height: 7),

          const Text(
            'GEETA COLLECTION',
            style: AppTextStyle.captionGrey9,
            // style: TextStyle(
            //   color: Color(0xff999999),
            //   fontSize: 9,
            //   letterSpacing: 1,
            // ),
          ),

          const SizedBox(height: 13),

          const Align(
            alignment: Alignment.centerRight,
            child: Icon(Icons.arrow_forward, size: 20, color: AppColor.black),
          ),
        ],
      ),
    );
  }
}
