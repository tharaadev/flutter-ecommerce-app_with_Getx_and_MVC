import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:http_task/core/constant/app_color.dart';
import 'package:http_task/core/constant/app_style.dart';

import 'package:http_task/widgets/custom_button.dart';
import 'package:http_task/widgets/custom_text.dart';
import 'package:http_task/widgets/header_credits.dart';

class ErrorOrder extends StatelessWidget {
  const ErrorOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: Column(
          children: [
            Header(text: ""),
            SizedBox(height: 70.h),
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(150),
                color: const Color(0xFFFFADAD),
              ),
              child: Container(
                padding: EdgeInsets.all(30),
                child: SvgPicture.asset("assets/vactor/alert-circle-1.svg"),
              ),
            ),
            SizedBox(height: 20.h),
            Text(' Oh Snap! Order Failed', style: AppTextStyle.semiBold24),
            SizedBox(height: 15.h),

            Text(
              " Looks like something went wrong \n  while processing your request.    ",
              style: AppTextStyle.semismall12,
            ),
            SizedBox(height: 30.h),
            CustomButton(
              text: "TRAKEORDER",
              onPressed: () {},
              backgroundColor: AppColor.purple,
            ),

            SizedBox(height: 20.h),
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
