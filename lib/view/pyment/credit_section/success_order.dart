import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:http_task/core/route/app_route.dart';
import 'package:http_task/core/constant/app_color.dart';
import 'package:http_task/core/constant/app_images.dart';
import 'package:http_task/core/constant/app_style.dart';
import 'package:http_task/widgets/custom_button.dart';
import 'package:http_task/widgets/custom_text.dart';
import 'package:http_task/widgets/header_credits.dart';

class SuccessOrder extends StatefulWidget {
  const SuccessOrder({super.key});

  @override
  State<SuccessOrder> createState() => _SuccessOrder();
}

class _SuccessOrder extends State<SuccessOrder> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: Column(
          children: [
            Header(text: ""),
            Container(
              height: 300,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    AppImages.clibtate,
                    fit: BoxFit.contain,
                    alignment: Alignment.bottomRight,
                  ),
                  // Positioned(
                  //   right: 95.w,
                  //   top: 80.h,
                  //   child: Container(
                  //     width: 140,
                  //     height: 140,
                  //     child: Icon(
                  //       Icons.check_sharp,
                  //       size: 40,
                  //       color: Colors.green,
                  //     ),
                  //     decoration: BoxDecoration(
                  //       borderRadius: BorderRadius.circular(150),
                  //       color: Color.fromARGB(255, 137, 196, 161),
                  //     ),
                  //   ),
                  // ),
                  Container(
                    width: 140,
                    height: 140,
                    child: Icon(
                      Icons.check_sharp,
                      size: 40,
                      color: Colors.green,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(150),
                      color: Color.fromARGB(255, 137, 196, 161),
                    ),
                  ),
                ],
              ),
            ),

            Text(
              '  congrats! your order          \n   has been placed',
              style: AppTextStyle.semiBold24,
            ),
            SizedBox(height: 18.h),

            Text(
              "your item has been placed it alawys to being processed",
              style: AppTextStyle.semismall12,
            ),
            SizedBox(height: 30.h),
            CustomButton(
              onPressed: () => Get.toNamed(AppRoute.errorsOrder),
              text: "TRAKEORDER",
              backgroundColor: AppColor.purple,
            ),
            SizedBox(height: 15.h),
            CustomButton(
              onPressed: () {},
              text: "Countinus Shopping",
              backgroundColor: AppColor.purple,
            ),
            SizedBox(height: 30.h),
            Center(
              child: Row(
                children: [
                  Spacer(),
                  Icon(Icons.arrow_back_rounded, color: Colors.black, size: 26),
                  CustomText(
                    text: "back to home",
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                  Spacer(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
