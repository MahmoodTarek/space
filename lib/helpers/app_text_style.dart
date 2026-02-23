import 'package:flutter/material.dart';
import 'colors_manager.dart';

class AppTextStyles {
  static const TextStyle headingLarge = TextStyle(
    fontFamily: 'Inter',
    fontSize: 48,
    fontWeight: FontWeight.w900,
    color: ColorsManager.white,
  );

  static const TextStyle headingMedium = TextStyle(
    fontWeight: FontWeight.w700,
    fontSize: 24,
    height: 36 / 24,
    letterSpacing: -0.72,
    color: ColorsManager.white,
  );

  static const TextStyle subtitle = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 20,
    color: ColorsManager.white,
  );

  static const TextStyle bodySmall = TextStyle(
    fontWeight: FontWeight.w300,
    fontSize: 16,
    height: 22 / 16,
    color: ColorsManager.white,
  );
}
