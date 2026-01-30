import 'package:flutter/material.dart';
import '/core/resources/app_colors.dart';
import '/core/resources/app_text_styles.dart';
import '/presentation/auth/lavender_signup_screen.dart';

class OnboardingApp extends StatelessWidget{
  const OnboardingApp({super.key});

@override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const LavenderSignupScreen(),
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.whiteColor,
        fontFamily: AppTextStyles.fontFamily
      )
    );
  }
}