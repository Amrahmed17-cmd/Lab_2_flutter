import 'package:flutter/material.dart';
import '/core/resources/app_text_styles.dart';
import '/core/constants/app_ui_constants.dart';

class OnboardingPage extends StatelessWidget{
  const OnboardingPage({super.key, required this.pageIndex});

  final int pageIndex;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 30),
    Text(
    AppUiConstants.onboardingPages[pageIndex].title,
    style: AppTextStyles.blackColor24Bold,
    ),
    SizedBox(height: 10),
    Text(
    AppUiConstants.onboardingPages[pageIndex].description,
    style: AppTextStyles.purpleColor15Regular,
    )
      ],
    );
  }
}