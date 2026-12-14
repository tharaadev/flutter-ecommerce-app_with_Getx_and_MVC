import 'package:flutter/material.dart';
import 'package:http_task/core/constant/app_style.dart';
import 'package:http_task/view/favorite_section/favorite_section_view/favorite_screen.dart';
import 'package:http_task/view/home_sectiom/home_section_view/drawer_section/drawer_view_section/drawer_view.dart';

class Header extends StatelessWidget {
  const Header({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text('Geeta.', style: AppTextStyle.logoBlack30),

        Spacer(),

        // IconButton(
        //   padding: EdgeInsets.zero,
        //   constraints: const BoxConstraints(),
        //   onPressed: () {},
        //   icon: const Icon(Icons.alarm_on, size: 27),
        // ),
        IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          onPressed: () {},
          icon: const Icon(Icons.shopping_bag_outlined, size: 26),
        ),
        IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => FavoriteScreen()),
            );
          },
          icon: const Icon(Icons.favorite_border, size: 26),
        ),

        IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          onPressed: () {},
          icon: const Icon(Icons.search, size: 26),
        ),

        IconButton(
          padding: EdgeInsets.zero,
          // constraints: const BoxConstraints(),
          onPressed: () {
            showAppDrawer(context);
          },
          icon: const Icon(Icons.menu, size: 26),
        ),
      ],
    );
  }
}
