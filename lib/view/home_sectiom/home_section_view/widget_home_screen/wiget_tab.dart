import 'package:flutter/material.dart';
import 'package:http_task/core/constant/app_color.dart';

class CategoryTabs extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onChanged;

  CategoryTabs({required this.selected, required this.onChanged});
  List<String> categories = ["Popular", "Mens", "Womens", "Sales"];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 47,
      child: Row(
        children: List.generate(categories.length, (index) {
          final active = index == selected;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(index),
              child: Column(
                children: [
                  Text(
                    categories[index],
                    style: TextStyle(
                      color: active ? AppColor.purple : AppColor.grey,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Spacer(),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    height: 3,
                    width: active ? 20 : 0,
                    color: AppColor.purple,
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
