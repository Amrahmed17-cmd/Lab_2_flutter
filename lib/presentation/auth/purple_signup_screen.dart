import 'package:flutter/material.dart';
import '/core/resources/app_text_styles.dart';
import '/presentation/auth/widgets/purple_signup_form.dart';
import '/presentation/auth/lavender_signup_screen.dart';

class PurpleSignupScreen extends StatelessWidget {
  const PurpleSignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
            size: 24,
          ),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const LavenderSignupScreen()),
            );
          },
        ),
        title: const Text(
          'Create Account',
          style: AppTextStyles.blackColor18Medium,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Join the community',
                  style: AppTextStyles.blackColor32Bold,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Enter your details to get started.',
                  style: AppTextStyles.purpleColor16Regular,
                ),
                const SizedBox(height: 30),
                const PurpleSignupForm(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
