import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:http_task/core/route/app_route.dart';
import 'package:http_task/core/constant/app_color.dart';
import 'package:http_task/core/constant/app_images.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:http_task/core/constant/app_style.dart';
import 'package:http_task/core/responsive_ui/app_spacing.dart';
import 'package:http_task/widgets/custom_button.dart';
import 'package:http_task/widgets/custom_text.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // صورة البنت بخفة في الخلفية حتى لا تنافس محتوى الشاشة.
          Opacity(
            opacity: 0.20,
            child: Image.asset(AppImages.onboarding, fit: BoxFit.cover),
          ),

          // طبقة بيضاء خفيفة تزيد نعومة الصورة.
          // Container(color: Colors.white.withOpacity(0.28)),
          Opacity(
            opacity: 0.70,
            child: Image.asset(
              "assets/images/design_background.png",
              fit: BoxFit.cover,
            ),
          ),

          // Positioned(
          //   left: 0,
          //   top: 0,
          //   width: 145,
          //   height: 95,
          //   child: SvgPicture.asset(
          //     'assets/vactor/Vector_7.svg',
          //     fit: BoxFit.fill,
          //   ),
          // ),

          // Positioned(
          //   left: 6,
          //   top: 0,
          //   width: 130,
          //   height: 105,
          //   child: SvgPicture.asset(
          //     'assets/vactor/Vector_5.svg',
          //     fit: BoxFit.fill,
          //   ),
          // ),

          // Positioned(
          //   left: 0,
          //   top: 20,
          //   width: 115,
          //   height: 90,
          //   child: SvgPicture.asset(
          //     'assets/vactor/Vector_6.svg',
          //     fit: BoxFit.fill,
          //   ),
          // ),

          // // =========================
          // // الأشكال البنفسجية السفلية
          // // =========================
          // Positioned(
          //   right: 0,
          //   bottom: 0,
          //   width: 250,
          //   height: 190,
          //   child: SvgPicture.asset(
          //     'assets/vactor/Vector_9.svg',
          //     fit: BoxFit.fill,
          //   ),
          // ),

          // Positioned(
          //   right: 0,
          //   bottom: 0,
          //   width: 230,
          //   height: 165,
          //   child: SvgPicture.asset(
          //     'assets/vactor/Vector_8.svg',
          //     fit: BoxFit.fill,
          //   ),
          // ),

          // Positioned(
          //   right: 0,
          //   bottom: 0,
          //   width: 210,
          //   height: 145,
          //   child: SvgPicture.asset(
          //     'assets/vactor/Vector_3.svg',
          //     fit: BoxFit.fill,
          //   ),
          // ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              SizedBox(height: 117.h),
              CustomText(
                text: "Geeta.",
                fontSize: 44.sp,
                fontWeight: FontWeight.w900,
              ),
              SizedBox(height: 120.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 50.w),
                child: Column(
                  children: [
                    Text(
                      "Create your fashion      \n   in your own way",
                      style: AppTextStyle.semiBold24,
                    ),
                    SizedBox(height: AppSpacing.xl),
                    Text(
                      "Each men and women has their own style Geeta help you to create your unique style. ",
                      style: AppTextStyle.semiBold14,
                    ),
                    SizedBox(height: 49.h),
                    CustomButton(
                      text: 'LOGIN',
                      width: 220.w,
                      backgroundColor: Colors.transparent,
                      borderColor: AppColor.black,
                      borderRadius: 56,
                      textColor: AppColor.black,

                      onPressed: () => Get.toNamed(AppRoute.login),
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Divider(color: AppColor.black, height: 2, thickness: 3),
                        Text("OR"),
                        Divider(color: Colors.black26, thickness: 3),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    CustomButton(
                      text: 'REGISTER',
                      width: 220.w,
                      borderColor: AppColor.border,
                      onPressed: () => Get.toNamed(AppRoute.register),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
