import 'package:flutter/material.dart';
import 'package:http_task/core/constant/app_color.dart';

class FavoriteHeader extends StatelessWidget {
  const FavoriteHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(30, 25, 30, 15),
      child: Row(
        children: [
          InkWell(
            onTap: () => Navigator.pop(context),
            child: const Icon(
              Icons.arrow_back,
              size: 25,
              color: AppColor.black,
            ),
          ),

          const Expanded(
            child: Center(
              child: Text(
                'Favorite',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          const SizedBox(width: 25),
        ],
      ),
    );
  }
}
