import 'package:flutter/material.dart';
import 'package:http_task/core/constant/app_style.dart';

class ProductDescription extends StatelessWidget {
  final String? description;
  final bool isExpanded;
  final VoidCallback onChanged;

  const ProductDescription({
    super.key,
    required this.description,
    required this.isExpanded,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: AppTextStyle.bodyGrey16,
        children: [
          TextSpan(text: '${description ?? ''}${isExpanded ? ' ' : '...'}'),

          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: GestureDetector(
              onTap: onChanged,
              child: Text(
                isExpanded ? 'less' : 'detail',
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 12,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
