import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http_task/core/class/status_class.dart';
import 'package:http_task/view/details_section/datails_section_view/details_screen.dart';
import 'package:http_task/view/home_sectiom/home_section_controller/home_controller.dart';
import 'package:http_task/view/home_sectiom/home_section_view/widget_home_screen/widget_product_card.dart';

class GridProduct extends StatefulWidget {
  const GridProduct({super.key});

  @override
  State<GridProduct> createState() => _GridProductState();
}

class _GridProductState extends State<GridProduct> {
  final ProductController controller = Get.find<ProductController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductController>(
      builder: (controller) {
        return _buildContent();
      },
    );
  }

  Widget _buildContent() {
    final status = controller.status;
    final products = controller.products;

    if (status == StatusClasses.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (status == StatusClasses.noInternet) {
      return const Center(child: Text("No Internet"));
    }

    if (status == StatusClasses.noData) {
      return const Center(child: Text("No Data"));
    }

    if (status == StatusClasses.serverError) {
      return const Center(child: Text("Server Error"));
    }

    if (status == StatusClasses.anotherError) {
      return const Center(child: Text("Another Error"));
    }

    if (status == StatusClasses.success && products.isNotEmpty) {
      return RefreshIndicator(
        onRefresh: controller.getData,
        child: GridView.builder(
          padding: const EdgeInsets.all(2),
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 30,
            childAspectRatio: 0.68,
          ),
          itemBuilder: (context, index) {
            final product = products[index];

            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetailsPage(product: product),
                  ),
                );
              },
              child: ProductCard(product: product),
            );
          },
        ),
      );
    }

    return const Center(child: Text("No Data"));
  }
}
