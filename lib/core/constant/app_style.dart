import 'package:flutter/material.dart';
import 'package:http_task/core/constant/app_color.dart';

/// Naming: `<role><Color><size>` -> weight is decided by the role.
/// No `fontFamily` here on purpose: it lives once in [ThemeData] (Roboto).
abstract final class AppTextStyle {
  // ---- Titles ----
  static const TextStyle logoBlack30 = TextStyle(
    color: AppColor.black,
    fontSize: 30,
    fontWeight: FontWeight.w900,
    letterSpacing: -0.5,
  );

  static const TextStyle titlesBlack24 = TextStyle(
    color: AppColor.black,
    fontSize: 24,
    fontWeight: FontWeight.w900,
  );

  static const TextStyle appBarBlack20 = TextStyle(
    color: AppColor.black,
    fontSize: 20,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle headlineBlack23 = TextStyle(
    color: AppColor.black,
    fontSize: 23,
    fontWeight: FontWeight.w700,
    height: 1.25,
  );

  // ---- Tabs & labels ----
  static const TextStyle tabPurple20 = TextStyle(
    color: AppColor.purple,
    fontSize: 20,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle tabGrey20 = TextStyle(
    color: AppColor.grey,
    fontSize: 20,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle labelBlack18 = TextStyle(
    color: AppColor.black,
    fontSize: 18,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle sectionBlack16 = TextStyle(
    color: AppColor.black,
    fontSize: 11,
    fontWeight: FontWeight.w800,
    letterSpacing: 0.5,
  );

  // ---- Product cards ----
  static const TextStyle productNameBlack15 = TextStyle(
    color: AppColor.black,
    fontSize: 15,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle cardTitlePurple14 = TextStyle(
    color: AppColor.purple,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle captionGrey9 = TextStyle(
    color: AppColor.grey,
    fontSize: 9,
    fontWeight: FontWeight.w400,
    letterSpacing: 1.2,
  );

  // ---- Prices ----
  static const TextStyle priceGrey14 = TextStyle(
    color: AppColor.grey,
    fontSize: 14,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle priceBlack15 = TextStyle(
    color: AppColor.black,
    fontSize: 15,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle priceBlack = TextStyle(
    color: AppColor.black,
    fontSize: 18,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle priceUnitBlack16 = TextStyle(
    color: AppColor.black,
    fontSize: 16,
    fontWeight: FontWeight.w700,
  );

  // ---- Body ----
  static const TextStyle bodyBlack14 = TextStyle(
    color: AppColor.black,
    fontSize: 14,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle bodyGrey16 = TextStyle(
    color: Colors.black38,
    fontSize: 12,
    height: 1.58,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle ratingGrey11 = TextStyle(
    color: AppColor.grey,
    fontSize: 11,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle linkBlack16 = TextStyle(
    color: AppColor.black,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    decoration: TextDecoration.underline,
  );

  // ---- Buttons & chips ----
  static const TextStyle buttonWhite18 = TextStyle(
    color: AppColor.white,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.5,
  );

  static const TextStyle chipBlack18 = TextStyle(
    color: AppColor.black,
    fontSize: 18,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle chipWhite18 = TextStyle(
    color: AppColor.white,
    fontSize: 18,
    fontWeight: FontWeight.w700,
  ); ////////************** */
  //  static final TextStyle? bold13 = TextStyle(
  //   fontWeight: FontWeight.bold,
  //   fontSize: 13,
  // );
  // static TextStyle? bold23 = TextStyle(
  //   fontWeight: FontWeight.bold,
  //   fontSize: 23,
  // );
  //titlesblash2 */

  static TextStyle semiBold24 = TextStyle(
    fontWeight: FontWeight.w900,
    fontSize: 24,

    //font
    //color
  );
  //subtitle sblash
  static TextStyle semiBold14 = TextStyle(
    fontWeight: FontWeight.w700,
    fontSize: 14,

    //font
    //color
  );
  //hint text above textField
  static TextStyle regularHintText = TextStyle(
    fontWeight: FontWeight.w900,
    fontSize: 14,
  );
  //hint text inside text field
  static TextStyle regular12 = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 12,
    color: AppColor.grey,
  );

  //text LOGIN && REGESTER

  static TextStyle semiBold18 = TextStyle(
    fontWeight: FontWeight.w900,
    fontSize: 18,
  );
  //semi small lasttext &&create count?

  static TextStyle semismall12 = TextStyle(
    color: AppColor.grey,
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );

  // static TextStyle regular22 = TextStyle(
  //   fontWeight: FontWeight.normal,
  //   fontSize: 22,
  // );

  // static TextStyle semiBold11 = TextStyle(
  //   fontWeight: FontWeight.w600,
  //   fontSize: 11,
  // );

  // static TextStyle medium15 = TextStyle(
  //   fontWeight: FontWeight.w500,
  //   fontSize: 15,
  // );

  // static TextStyle regular26 = TextStyle(
  //   fontWeight: FontWeight.normal,
  //   fontSize: 26,
  // );

  // static TextStyle regular16 = TextStyle(
  //   fontWeight: FontWeight.normal,
  //   fontSize: 16,
  // );

  // static TextStyle regular11 = TextStyle(
  //   fontWeight: FontWeight.normal,
  //   fontSize: 11,
  // );
}
