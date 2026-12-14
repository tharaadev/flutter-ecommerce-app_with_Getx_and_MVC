import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:http_task/core/constant/app_color.dart';
import 'package:http_task/core/constant/app_images.dart';
import 'package:http_task/core/constant/app_style.dart';

import 'package:http_task/view/auth/sign_in_section/sign_in_scetion_view/widgets/form_sign_in.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: MediaQuery.sizeOf(context).height / 2,

              child: Stack(
                fit: StackFit.expand,
                children: [
                  SizedBox(height: 10.h),
                  Image.asset(
                    AppImages.siggnInImage,
                    fit: BoxFit.fitHeight,
                    alignment: Alignment.bottomRight,
                  ),
                  Image.asset(
                    AppImages.shadow,
                    fit: BoxFit.contain,
                    alignment: Alignment.centerRight,
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomLeft,
                        colors: [
                          Color(0xFF7F77FE).withValues(alpha: 0.8),
                          Color(0xFFA573FF).withValues(alpha: 0.5),
                        ],
                      ),
                    ),
                  ),
                  // SizedBox(height: 66.h),
                  Positioned(
                    left: 30.w,
                    top: 50.h,

                    child: IconButton(
                      onPressed: () => Get.back(),
                      icon: Icon(
                        Icons.arrow_back_rounded,
                        color: Colors.white,
                        size: 26,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 44.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Spacer(),
                        Text(
                          'Welcome Back!',
                          style: AppTextStyle.semiBold24.copyWith(
                            color: AppColor.white,
                          ),
                        ),
                        SizedBox(height: 30.h),

                        Text(
                          "Yay! You're back! Thanks for shopping with us.\nWe have excited deals and promotions going\non, grab your pick now!",
                          style: AppTextStyle.semiBold14.copyWith(
                            color: AppColor.white,
                          ),
                        ),

                        const Spacer(),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 51.h,
                    left: 44.w,
                    child: Text(
                      'LOG IN',
                      style: AppTextStyle.semiBold18.copyWith(
                        color: AppColor.white,
                      ),
                    ),
                  ),
                ],
                // ),
              ),
            ),

            /*** */
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.w),
              child: FormSignIn(),
            ),
          ],
        ),
      ),
    );
  }
}
