import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:http_task/core/route/app_route.dart';
import 'package:http_task/core/constant/app_images.dart';
import 'package:http_task/view/splash_section/widgets_splash_screen/active_indicator.dart';
import 'package:http_task/view/splash_section/widgets_splash_screen/indicatoe.dart';
import 'package:http_task/widgets/custom_button.dart';
import 'package:http_task/widgets/custom_text.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ClipRRect(
        // borderRadius: BorderRadius.circular(32),
        child: Stack(
          fit: StackFit.expand,

          children: [
            Image.asset(
              AppImages.splash,
              fit: BoxFit.cover,
              alignment: Alignment.center,
            ),

            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.deepPurple.withValues(alpha: 0.65),
                  ],
                ),
              ),
            ),
            Container(
              child: Column(
                children: [
                  Spacer(flex: 3),
                  CustomText(
                    text: 'Geeta.',
                    fontSize: 104.sp,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),

                  // SizedBox(height: 55.h),
                  CustomButton(
                    text: 'SHOP NOW',
                    width: 220.w,

                    backgroundColor: Colors.transparent,
                    borderColor: Colors.white,
                    borderRadius: 56,
                    textColor: Colors.white,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    onPressed: () {
                      Future.delayed(const Duration(seconds: 2), () {
                        if (!mounted) return;

                        final user = FirebaseAuth.instance.currentUser;

                        if (user != null) {
                          Get.offAllNamed('/home');
                        } else {
                          Get.offAllNamed('/login');
                        }
                      });
                    },
                    //=> Get.toNamed(AppRoute.onboardingRoute),
                  ),

                  const SizedBox(height: 70),

                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Dot(),
                      const SizedBox(width: 6),
                      Dot(),
                      const SizedBox(width: 6),
                      ActiveIndicator(),
                    ],
                  ),

                  SizedBox(height: 49.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
