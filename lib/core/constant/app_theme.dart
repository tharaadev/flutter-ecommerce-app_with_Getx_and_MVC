import 'package:flutter/material.dart';
import 'package:http_task/core/constant/app_color.dart';
import 'package:http_task/core/constant/app_style.dart';

abstract final class AppTheme {
  static final ThemeData light = ThemeData(
    useMaterial3: true,
    fontFamily: 'Roboto',
    scaffoldBackgroundColor: AppColor.white,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColor.purple,
      primary: AppColor.purple,
      surface: AppColor.white,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColor.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: AppColor.black),
      titleTextStyle: AppTextStyle.appBarBlack20,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColor.purpleSoft,
      foregroundColor: AppColor.purple,
      elevation: 3,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.purple,
        foregroundColor: AppColor.white,
        minimumSize: const Size.fromHeight(56),
        shape: const StadiumBorder(),
        textStyle: AppTextStyle.buttonWhite18,
      ),
    ),
  );
}
