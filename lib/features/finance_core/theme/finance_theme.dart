import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FinanceColors {
  FinanceColors._();

  static const Color background = Color(0xFF0F172A);
  static const Color primary = Color(0xFF4F46E5);
  static const Color income = Color(0xFF22C55E);
  static const Color expense = Color(0xFFEF4444);

  static const Color cardSurface = Color(0xFF1E293B);
  static const Color textMain = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color borderLight = Color(0x33FFFFFF);
}

class FinanceTextStyles {
  FinanceTextStyles._();

  static final TextStyle heading1 = TextStyle(
    fontFamily: "Inter",
    fontFamilyFallback: const ['SF Pro', 'Roboto'],
    color: FinanceColors.textMain,
    fontSize: 28.sp,
    fontWeight: FontWeight.w700,
  );

  static final TextStyle heading2 = TextStyle(
    fontFamily: "Inter",
    fontFamilyFallback: const ['SF Pro', 'Roboto'],
    color: FinanceColors.textMain,
    fontSize: 24.sp,
    fontWeight: FontWeight.bold,
  );

  static final TextStyle title = TextStyle(
    fontFamily: "Inter",
    fontFamilyFallback: const ['SF Pro', 'Roboto'],
    color: FinanceColors.textMain,
    fontSize: 18.sp,
    fontWeight: FontWeight.w600,
  );

  static final TextStyle bodyNorm = TextStyle(
    fontFamily: "Inter",
    fontFamilyFallback: const ['SF Pro', 'Roboto'],
    color: FinanceColors.textMain,
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle bodySmall = TextStyle(
    fontFamily: "Inter",
    fontFamilyFallback: const ['SF Pro', 'Roboto'],
    color: FinanceColors.textSecondary,
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle buttonText = TextStyle(
    fontFamily: "Inter",
    fontFamilyFallback: const ['SF Pro', 'Roboto'],
    color: FinanceColors.textMain,
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
  );
}
