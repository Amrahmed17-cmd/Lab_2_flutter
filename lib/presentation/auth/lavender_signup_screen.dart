import 'package:flutter/material.dart';
import '/core/resources/app_colors.dart';
import '/core/resources/app_text_styles.dart';
import '/presentation/auth/widgets/lavender_signup_form.dart';
import '/presentation/auth/purple_signup_screen.dart';

class LavenderSignupScreen extends StatelessWidget {
  const LavenderSignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.whiteColor.withOpacity(0.8),
              AppColors.lavenderBackground.withOpacity(0.6),
              AppColors.lavenderBackground,
            ],
            stops: const [0.0, 0.3, 1.0],
          ),
        ),
        child: Column(
          children: [
            AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(
                  Icons.chevron_left,
                  color: AppColors.primaryPurple,
                  size: 32,
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const PurpleSignupScreen()),
                  );
                },
              ),
            ),
            Expanded(
              child: SafeArea(
                top: false,
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Create Your Account',
                          style: AppTextStyles.blackColor32Bold,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Join our lavender community today',
                          style: AppTextStyles.purpleColor16Regular,
                        ),
                        const SizedBox(height: 30),
                        const LavenderSignupForm(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
