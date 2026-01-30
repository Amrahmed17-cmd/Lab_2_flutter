import 'package:flutter/material.dart';
import '/core/common_widget/app_text_field.dart';
import '/core/resources/app_colors.dart';
import '/core/resources/app_text_styles.dart';
import '/core/resources/app_buttons_styles.dart';

class LavenderSignupForm extends StatefulWidget {
  const LavenderSignupForm({super.key});

  @override
  State<LavenderSignupForm> createState() => _LavenderSignupFormState();
}

class _LavenderSignupFormState extends State<LavenderSignupForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  
  String _selectedCountryCode = '+1';

  bool _hasMinLength = false;
  bool _hasNumber = false;
  bool _hasUppercase = false;
  bool _hasSpecialChar = false;

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(_validatePassword);
  }

  void _validatePassword() {
    final password = _passwordController.text;

    setState(() {
      _hasMinLength = password.length >= 8;
      _hasNumber = password.contains(RegExp(r'[0-9]'));
      _hasUppercase = password.contains(RegExp(r'[A-Z]'));
      _hasSpecialChar = password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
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
            hint: 'e.g. name@email.com',
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 20),
          AppTextField(
            label: 'Password',
            hint: 'Enter your password',
            controller: _passwordController,
            isPassword: true,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildValidationBox(
                  isValid: _hasMinLength,
                  text: '8+ characters',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildValidationBox(
                  isValid: _hasNumber,
                  text: '1 Number',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildValidationBox(
                  isValid: _hasUppercase,
                  text: 'Uppercase',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildValidationBox(
                  isValid: _hasSpecialChar,
                  text: 'Special char',
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          AppTextField(
            label: 'Confirm Password',
            hint: 'Repeat password',
            controller: _confirmPasswordController,
            isPassword: true,
          ),
          const SizedBox(height: 20),
          const Text(
            'Phone Number',
            style: AppTextStyles.blackColor16Medium,
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppColors.darkPurple,
                    width: 1.0,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedCountryCode,
                    icon: const Icon(
                      Icons.keyboard_arrow_down,
                      color: AppColors.blackColor,
                    ),
                    items: ['+1', '+44', '+91', '+20']
                        .map((code) => DropdownMenuItem(
                              value: code,
                              child: Text(
                                code,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: AppColors.blackColor,
                                ),
                              ),
                            ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedCountryCode = value!;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: TextFormField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    style: const TextStyle(
                      fontSize: 16,
                      color: AppColors.blackColor,
                    ),
                    decoration: InputDecoration(
                      hintText: '(555) 000-0000',
                      hintStyle: const TextStyle(
                        color: AppColors.darkPurple,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                      filled: true,
                      fillColor: AppColors.whiteColor,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                          color: AppColors.darkPurple,
                          width: 1.0,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                          color: AppColors.darkPurple,
                          width: 1.0,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                          color: AppColors.primaryPurple,
                          width: 1.0,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          Container(
            decoration: AppButtonStyles.lavenderButtonShadow,
            child: ElevatedButton(
              onPressed: () {},
              style: AppButtonStyles.lavenderSignupButton,
              child: const Text(
                'Create Account',
                style: AppTextStyles.whiteColor16SemiBold,
              ),
            ),
          ),
          const SizedBox(height: 30),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 1,
                  color: AppColors.darkPurple.withOpacity(0.3),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'OR SIGN UP WITH',
                  style: AppTextStyles.grey14Regular.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  height: 1,
                  color: AppColors.darkPurple.withOpacity(0.3),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {},
            style: AppButtonStyles.socialLoginButton,
            icon: const Text(
              '🚴',
              style: TextStyle(fontSize: 20),
            ),
            label: const Text(
              'Continue with Google',
              style: TextStyle(
                color: AppColors.primaryPurple,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: () {},
            style: AppButtonStyles.socialLoginButton,
            icon: const Icon(
              Icons.apple,
              color: AppColors.primaryPurple,
              size: 24,
            ),
            label: const Text(
              'Continue with Apple',
              style: TextStyle(
                color: AppColors.primaryPurple,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: Text.rich(
              TextSpan(
                text: 'Already have an account? ',
                style: AppTextStyles.grey14Regular.copyWith(
                  color: AppColors.blackColor,
                ),
                children: [
                  TextSpan(
                    text: 'Log In',
                    style: AppTextStyles.purpleColor16Regular.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildValidationBox({required bool isValid, required String text}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: isValid ? AppColors.lightGreen : AppColors.lightRed,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isValid ? AppColors.greenColor : AppColors.redColor,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: isValid ? AppColors.greenColor : AppColors.redColor,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isValid ? Icons.check : Icons.close,
              color: Colors.white,
              size: 12,
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              text,
              style: TextStyle(
                color: isValid ? AppColors.greenColor : AppColors.redColor,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
