import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:http_task/core/class/crud_class.dart';
import 'package:http_task/core/class/status_class.dart';
import 'package:http_task/view/home_sectiom/home_section_view/drawer_section/drawer_controoler/drawer_controller.dart';
import 'package:http_task/view/home_sectiom/home_section_view/drawer_section/drawer_view_section/widgets_drawer/header_drawer.dart';
import 'package:http_task/view/home_sectiom/home_section_view/drawer_section/drawer_view_section/widgets_drawer/item_drawer.dart';

void showAppDrawer(BuildContext context) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Drawer',
    barrierColor: Colors.transparent,
    transitionDuration: const Duration(milliseconds: 350),
    pageBuilder: (context, animation, secondaryAnimation) {
      return const AppDrawer();
    },
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      final slideAnimation = Tween<Offset>(
        begin: const Offset(1, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));

      return FadeTransition(
        opacity: animation,
        child: SlideTransition(position: slideAnimation, child: child),
      );
    },
  );
}

class AppDrawer extends StatelessWidget {
  const AppDrawer();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // الخلفية
          Positioned.fill(
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                child: Container(color: Colors.black.withOpacity(0.18)),
              ),
            ),
          ),

          // Drawer
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              width: size.width * 0.71,
              height: size.height,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF7569F5), Color(0xFF9B68F4)],
                ),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 20,
                  ),
                  child: GetBuilder<DrawersController>(
                    init: DrawersController(crud: Crud()),
                    builder: (controller) {
                      final user = controller.user;
                      if (controller.status == StatusClasses.isLoading ||
                          user == null) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (controller.status == StatusClasses.anotherError) {
                        return const Center(
                          child: Text("حدث خطا اعد المحاولة لاحقا"),
                        );
                      }
                      return Column(
                        children: [
                          // Header
                          DrawerHeaderItem(user: user),

                          SizedBox(height: 60.h),

                          // Items
                          Expanded(
                            child: ListView(
                              padding: EdgeInsets.zero,
                              children: [
                                DrawerItem(
                                  fontSize: 14,
                                  icon: Icons.shopping_bag_outlined,
                                  title: 'Orders',
                                  onTap: () {},
                                ),

                                DrawerItem(
                                  icon: Icons.favorite_border,
                                  title: 'Wishlist',
                                  onTap: () {},
                                ),

                                DrawerItem(
                                  icon: Icons.location_on_outlined,
                                  title: 'Delivery Address',
                                  onTap: () {},
                                ),

                                DrawerItem(
                                  icon: Icons.credit_card_outlined,
                                  title: 'Payment Methods',
                                  onTap: () {},
                                ),

                                DrawerItem(
                                  icon: Icons.local_offer_outlined,
                                  title: 'Promo Cord',
                                  onTap: () {},
                                ),

                                DrawerItem(
                                  icon: Icons.notifications_none,
                                  title: 'Notifications',
                                  onTap: () {},
                                ),

                                DrawerItem(
                                  icon: Icons.help_outline,
                                  title: 'Help',
                                  onTap: () {},
                                ),

                                DrawerItem(
                                  icon: Icons.info_outline,
                                  title: 'About',
                                  onTap: () {},
                                ),
                              ],
                            ),
                          ),

                          // Logout
                          DrawerItem(
                            icon: Icons.logout,
                            title: 'LOG OUT',
                            fontSize: 11,
                            onTap: () {
                              Navigator.of(context).pop();
                            },
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
