import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppButtonStyles {
  AppButtonStyles._();

  static final ButtonStyle purpleSignupButton = ElevatedButton.styleFrom(
    backgroundColor: AppColors.primaryPurple,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
    elevation: 0,
    minimumSize: const Size(double.infinity, 56),
  );

  static final ButtonStyle lavenderSignupButton = ElevatedButton.styleFrom(
    backgroundColor: AppColors.primaryPurple,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
    elevation: 0,
    minimumSize: const Size(double.infinity, 56),
  );

  static final ButtonStyle socialLoginButton = ElevatedButton.styleFrom(
    backgroundColor: AppColors.lightLavender,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
    elevation: 0,
    minimumSize: const Size(double.infinity, 56),
  );

  static BoxDecoration lavenderButtonShadow = BoxDecoration(
    borderRadius: BorderRadius.circular(8),
    boxShadow: [
      BoxShadow(
        color: AppColors.primaryPurple.withOpacity(0.4),
        blurRadius: 12,
        offset: const Offset(0, 4),
      ),
    ],
  );
}
