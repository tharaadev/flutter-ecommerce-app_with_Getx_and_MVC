import 'package:flutter/material.dart';

abstract final class AppColor {
  // Brand
  static const Color purple = Color(0xFF6337E8);
  static const Color purpleSoft = Color(0xFFE9DEFF); // FAB background

  // Backgrounds
  static const Color white = Color(0xFFFFFFFF);
  static const Color paleBlue = Color(0xFFF1F4FC); // cards, chips, share button
  static const Color pageBlue = Color(0xFFF0F3FB); // product-details header

  // Text
  static const Color black = Color(0xFF111111);
  static const Color grey = Color(0xFF9E9E9E);

  // Lines / borders
  static const Color border = Color(0xFFE4E7EF);

  // Semantic
  static const Color red = Color(0xFFE53935); // delete
  static const Color star = Color(0xFFFFCB47); // rating
}
