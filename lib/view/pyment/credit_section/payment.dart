import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http_task/core/constant/app_color.dart';
import 'package:http_task/core/constant/app_images.dart';
import 'package:http_task/view/pyment/credit_section/widgets/form_card.dart';
import 'package:http_task/widgets/header_credits.dart';

class Payment extends StatelessWidget {
  const Payment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: ListView(
          children: [
            Header(
              text: "Credit / Debit card",
              colorText: Color.fromARGB(255, 40, 7, 83),
            ),
            SizedBox(height: 15.h),
            Container(
              alignment: Alignment.center,
              child: Stack(
                children: [
                  Image.asset(
                    AppImages.base,
                    fit: BoxFit.cover,
                    alignment: Alignment.bottomRight,
                  ),

                  Positioned(
                    right: 20,
                    top: 20,
                    child: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        color: Color(0XFFFFD25F),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 40,
                    top: 20,
                    child: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        color: Color(0XFFF24E1E),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 10,
                    top: 80,
                    child: Text(
                      "5757  4747  5757  4747",
                      style: TextStyle(color: Colors.white, fontSize: 25),
                    ),
                  ),
                  Positioned(
                    left: 10,
                    bottom: 15,
                    child: Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          "Varat Singh Sharma",
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                        SizedBox(width: 59),
                        Text(
                          "07/21",
                          style: TextStyle(color: Colors.white, fontSize: 17),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25.h),
            Center(child: Image.asset(AppImages.camera)),
            SizedBox(height: 10.h),
            FormCard(),
          ],
        ),
      ),
    );
  }
}
