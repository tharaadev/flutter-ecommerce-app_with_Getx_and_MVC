import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:http_task/core/constant/app_color.dart';

class Header extends StatelessWidget {
  const Header({super.key, required this.text, this.colorText});
  final String text;
  final Color? colorText;
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: EdgeInsets.only(top: 40.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: () => Get.back(),
              icon: Icon(
                Icons.arrow_back_rounded,
                color: Colors.black,
                size: 26,
              ),
            ),
            Text(
              text,
              style: TextStyle(
                color: colorText ?? AppColor.black,
                fontSize: 16.sp,
                fontWeight: FontWeight.w900,
              ),
            ),

            SizedBox(),
            SizedBox(),
          ],
        ),
      ),
    );
  }
}
