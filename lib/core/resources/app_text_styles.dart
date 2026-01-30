import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const String fontFamily ='Inter';

  static const TextStyle blackColor24Bold = TextStyle(
    color: AppColors.blackColor,
    fontSize: 24,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle blackColor32Bold = TextStyle(
    color: AppColors.blackColor,
    fontSize: 32,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle blackColor18Medium = TextStyle(
    color: AppColors.blackColor,
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle blackColor16Medium = TextStyle(
    color: AppColors.blackColor,
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle purpleColor15Regular = TextStyle(
    color: AppColors.primaryPurple,
    fontSize: 15,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle purpleColor16Regular = TextStyle(
    color: AppColors.primaryPurple,
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle whiteColor16SemiBold = TextStyle(
    color: AppColors.whiteColor,
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle greenColor13Regular = TextStyle(
    color: AppColors.greenColor,
    fontSize: 13,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle redColor13Regular = TextStyle(
    color: AppColors.redColor,
    fontSize: 13,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle grey14Regular = TextStyle(
    color: AppColors.grey62Color,
    fontSize: 14,
    fontWeight: FontWeight.w400,
  );
}