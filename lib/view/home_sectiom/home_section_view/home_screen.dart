import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http_task/core/route/app_route.dart';
import 'package:http_task/core/constant/app_links.dart';
import 'package:http_task/view/create_product/view_new_products/new_products_screen.dart';
import 'package:http_task/view/home_sectiom/home_section_view/widget_home_screen/widget_filter.dart';
import 'package:http_task/view/home_sectiom/home_section_view/widget_home_screen/widget_grid.dart';
import 'package:http_task/view/home_sectiom/home_section_view/widget_home_screen/widget_header.dart';
import 'package:http_task/view/home_sectiom/home_section_view/widget_home_screen/wiget_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed(AppRoute.addproduct);
        },
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Header(),
            SizedBox(height: 40),
            CategoryTabs(selected: 0, onChanged: (index) {}),
            SizedBox(height: 35),
            Filter(),
            SizedBox(height: 20),
            Expanded(child: GridProduct()),
          ],
        ),
      ),
    );
  }
}
