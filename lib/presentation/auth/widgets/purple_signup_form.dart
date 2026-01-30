import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '/core/common_widget/app_text_field.dart';
import '/core/resources/app_colors.dart';
import '/core/resources/app_text_styles.dart';
import '/core/resources/app_buttons_styles.dart';

class PurpleSignupForm extends StatefulWidget {
  const PurpleSignupForm({super.key});

  @override
  State<PurpleSignupForm> createState() => _PurpleSignupFormState();
}

class _PurpleSignupFormState extends State<PurpleSignupForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  bool _hasMinLength = false;
  bool _hasNumber = false;
  bool _passwordsMatch = false;

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(_validatePassword);
    _confirmPasswordController.addListener(_validatePassword);
  }

  void _validatePassword() {
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    setState(() {
      _hasMinLength = password.length >= 8;
      _hasNumber = password.contains(RegExp(r'[0-9]'));
      _passwordsMatch = password.isNotEmpty && 
                       confirmPassword.isNotEmpty && 
                       password == confirmPassword;
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTextField(
            label: 'Email Address',
            hint: 'alex@example.com',
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 20),
          AppTextField(
            label: 'Phone Number',
            hint: '+1 (555) 000-0000',
            controller: _phoneController,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 20),
          AppTextField(
            label: 'Password',
            hint: '••••••••',
            controller: _passwordController,
            isPassword: true,
          ),
          const SizedBox(height: 20),
          AppTextField(
            label: 'Confirm Password',
            hint: '••••••••',
            controller: _confirmPasswordController,
            isPassword: true,
          ),
          const SizedBox(height: 16),
          _buildValidationRow(
            isValid: _hasMinLength,
            text: 'At least 8 characters',
          ),
          const SizedBox(height: 8),
          _buildValidationRow(
            isValid: _hasNumber,
            text: 'Contains a number',
          ),
          const SizedBox(height: 8),
          _buildValidationRow(
            isValid: _passwordsMatch,
            text: 'Passwords match',
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {},
            style: AppButtonStyles.purpleSignupButton,
            child: const Text(
              'Sign Up',
              style: AppTextStyles.whiteColor16SemiBold,
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: Text.rich(
              TextSpan(
                text: 'Already have an account? ',
                style: AppTextStyles.grey14Regular,
                children: [
                  TextSpan(
                    text: 'Log In',
                    style: AppTextStyles.purpleColor15Regular.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {},
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 30),
          Center(
            child: Text.rich(
              TextSpan(
                text: 'By signing up, you are agreeing to our ',
                style: AppTextStyles.grey14Regular.copyWith(fontSize: 12),
                children: [
                  TextSpan(
                    text: 'Terms of Service',
                    style: AppTextStyles.grey14Regular.copyWith(
                      fontSize: 12,
                      decoration: TextDecoration.underline,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {},
                  ),
                  TextSpan(
                    text: ' and ',
                    style: AppTextStyles.grey14Regular.copyWith(fontSize: 12),
                  ),
                  TextSpan(
                    text: 'Privacy Policy',
                    style: AppTextStyles.grey14Regular.copyWith(
                      fontSize: 12,
                      decoration: TextDecoration.underline,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {},
                  ),
                  TextSpan(
                    text: '.',
                    style: AppTextStyles.grey14Regular.copyWith(fontSize: 12),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildValidationRow({required bool isValid, required String text}) {
    return Row(
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: isValid ? AppColors.greenColor : AppColors.redColor,
            shape: BoxShape.circle,
          ),
          child: Icon(
            isValid ? Icons.check : Icons.close,
            color: Colors.white,
            size: 14,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: isValid 
              ? AppTextStyles.greenColor13Regular 
              : AppTextStyles.redColor13Regular,
        ),
      ],
    );
  }
}
