import 'package:flutter/material.dart';
import 'package:http_task/core/constant/app_color.dart';
import 'package:http_task/core/constant/app_style.dart';
import 'package:http_task/view/details_section/datails_section_view/widget_details/live_price_widget.dart';
import 'package:http_task/view/details_section/datails_section_view/widget_details/product_discription.dart';
import 'package:http_task/view/details_section/datails_section_view/widget_details/quantity.dart';
import 'package:http_task/view/details_section/datails_section_view/widget_details/round_button.dart';
import 'package:http_task/view/details_section/datails_section_view/widget_details/size_srlector.dart';
import 'package:http_task/modle/products_modle.dart';

class ProductContent extends StatelessWidget {
  final ProductsModel product;
  final int quantity;
  final String selectedSize;
  final bool isExpanded;

  final ValueChanged<int> onQuantityChanged;
  final ValueChanged<String> onSizeChanged;
  final VoidCallback onDescriptionChanged;

  const ProductContent({
    super.key,
    required this.product,
    required this.quantity,
    required this.selectedSize,
    required this.isExpanded,
    required this.onQuantityChanged,
    required this.onSizeChanged,
    required this.onDescriptionChanged,
  });

  static const paleBlue = Color(0xFFF1F4FC);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(29, 31, 29, 0),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(31)),
      ),
      transform: Matrix4.translationValues(0, -1, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product.category?.name ?? '',
            style: AppTextStyle.bodyBlack14,
            // style: const TextStyle(fontSize: 12, color: Colors.black87),
          ),

          const SizedBox(height: 1),

          Row(
            children: [
              Expanded(
                child: Text(
                  product.title ?? '',
                  style: AppTextStyle.headlineBlack23,
                  // style: const TextStyle(
                  //   fontSize: 23,
                  //   fontWeight: FontWeight.w700,
                  // ),
                ),
              ),

              RichText(
                text: TextSpan(
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                  ),
                  children: [
                    TextSpan(
                      text: '${product.price}',
                      style: AppTextStyle.priceBlack,
                      // style: const TextStyle(fontSize: 20),
                    ),
                    const TextSpan(
                      text: '.00 USD',
                      style: TextStyle(fontSize: 11),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          const LivePriceWidget(),

          const SizedBox(height: 12),

          Row(
            children: [
              ...List.generate(
                5,
                (index) => Icon(
                  index == 4 ? Icons.star_border : Icons.star,
                  size: 17,
                  color: AppColor.star,
                ),
              ),

              const SizedBox(width: 8),

              const Text(
                '(4.5)',
                style: AppTextStyle.ratingGrey11,
                // style: TextStyle(fontSize: 11, color: Colors.black26),
              ),
            ],
          ),

          const SizedBox(height: 26),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              QuantityStepper(quantity: quantity, onChanged: onQuantityChanged),

              RoundButton(
                icon: Icons.ios_share_outlined,
                onPressed: () {},
                background: paleBlue,
                iconSize: 21,
              ),
            ],
          ),

          const SizedBox(height: 32),

          const Text(
            'DESCRIPTION',
            style: AppTextStyle.sectionBlack16,
            // style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
          ),

          const SizedBox(height: 10),

          ProductDescription(
            description: product.description,
            isExpanded: isExpanded,
            onChanged: onDescriptionChanged,
          ),

          const SizedBox(height: 35),

          const Text(
            'SELECT SIZE',
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
          ),

          const SizedBox(height: 11),

          SizeSelector(selectedSize: selectedSize, onChanged: onSizeChanged),
        ],
      ),
    );
  }
}
