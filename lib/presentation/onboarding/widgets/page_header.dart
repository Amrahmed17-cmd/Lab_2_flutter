import 'package:flutter/material.dart';
import '/core/common_widget/app_rich_text.dart';
import '/core/constants/app_ui_constants.dart';
import '/core/resources/app_colors.dart';
import '/core/resources/app_text_styles.dart';

class PageHeader extends StatelessWidget {
  const PageHeader({super.key, required this.pageIndex});

  final int pageIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppRichText(
          originalText: '${pageIndex + 1}',
          highlightedText: '/${AppUiConstants.onboardingPages.length}',
          originalTextStyle: AppTextStyles.blackColor24Bold,
          highlightedTextStyle: AppTextStyles.purpleColor15Regular.copyWith(
            color: AppColors.grey62Color,
          ),
        ),
        TextButton(
          onPressed: () {},
          child: Text('Skip', style: AppTextStyles.blackColor24Bold),
        ),
      ],
    );
  }
}
