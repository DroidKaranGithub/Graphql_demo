import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/progress_bar.dart';
import 'package:flutter_avatar_connex/features/signup/signup_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class SignupPage extends ConsumerWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final signupState = ref.watch(signupViewModelProvider);

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0A0118),
            Color(0xFF2A0E60),
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          automaticallyImplyLeading: false,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Progress bar
                const ProgressBar(
                  currentStep: 1,
                  totalSteps: 5,
                ),
                
                const SizedBox(height: 30),
                const Center(
                  child: Text(
                    'Create a Free Account',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF8B5CF6),
                    ),
                  ),
                ),
                
                const SizedBox(height: 24),
                const Text(
                  'Email*',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                _buildTextField(
                  'Enter your email address',
                  key: const Key('email_field'),
                  onChanged: (value) => ref
                      .read(signupViewModelProvider.notifier)
                      .updateEmail(value),
                  hasError: signupState.hasEmailValidationError,
                  errorText: signupState.emailError,
                ),

                const SizedBox(height: 16),
                const Text(
                  'Password*',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                _buildTextField(
                  'Enter your password',
                  isPassword: true,
                  key: const Key('password_field'),
                  onChanged: (value) => ref
                      .read(signupViewModelProvider.notifier)
                      .updatePassword(value),
                  hasError: signupState.hasPasswordValidationError,
                  errorText: signupState.passwordError,
                ),

                const SizedBox(height: 16),
                const Text(
                  'Confirm Password*',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                _buildTextField(
                  'Confirm your password',
                  isPassword: true,
                  key: const Key('confirm_password_field'),
                  onChanged: (value) => ref
                      .read(signupViewModelProvider.notifier)
                      .updateConfirmPassword(value),
                  hasError: signupState.hasConfirmPasswordValidationError,
                  errorText: signupState.confirmPasswordError,
                ),

                const SizedBox(height: 24),
                _buildButton(
                  text: signupState.isLoading ? 'Signing up...' : 'Sign Up',
                  onPressed: signupState.isLoading
                      ? () {}
                      : () async {
                          final viewModel =
                              ref.read(signupViewModelProvider.notifier);
                          final result = await viewModel.signup(context);

                          // Handle successful signup
                          if (result && context.mounted) {
                            // (signup): Navigate to next step or show 
                            // success
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                behavior: SnackBarBehavior.floating,
                                content: Text('Signup successful!'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        },
                  buttonKey: const Key('signup_button'),
                ),

                const SizedBox(height: 8),
                _buildButton(
                  text: 'Cancel',
                  onPressed: () => context.go('/login'),
                  backgroundColor: Colors.transparent,
                  buttonKey: const Key('cancel_button'),
                ),

                const SizedBox(height: 24),
                const Row(
                  children: [
                    Expanded(child: Divider(color: Color(0xFF663CA6))),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text('OR',
                          style: TextStyle(color: Color(0xFF663CA6)),),
                    ),
                    Expanded(child: Divider(color: Color(0xFF663CA6))),
                  ],
                ),

                const SizedBox(height: 24),
                _buildButton(
                  text: 'Sign In with Google',
                  onPressed: () {},
                  svgIconPath: 'assets/images/icons/google_Icon.svg',
                ),

                const SizedBox(height: 16),
                _buildButton(
                  text: 'Sign In with Apple',
                  onPressed: () {},
                  svgIconPath: 'assets/images/icons/apple_lcon.svg',
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    String hint, {
    bool isPassword = false,
    void Function(String)? onChanged,
    Key? key,
    bool hasError = false,
    String? errorText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          key: key,
          obscureText: isPassword,
          style: const TextStyle(color: Colors.white),
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey.shade400),
            filled: true,
            fillColor: const Color(0xFF1E1433),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: hasError
                  ? BorderSide(color: Colors.red.shade400)
                  : BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: hasError
                  ? BorderSide(color: Colors.red.shade400)
                  : const BorderSide(color: Color(0xFF8B5CF6)),
            ),
            suffixIcon: hasError
                ? Icon(Icons.error_outline, color: Colors.red.shade400)
                : null,
          ),
        ),
        if (hasError && errorText != null && errorText.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4, left: 12),
            child: Text(
              errorText,
              style: TextStyle(
                color: Colors.red.shade400,
                fontSize: 12,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildButton({
    required String text,
    required VoidCallback onPressed,
    Color backgroundColor = const Color(0xFF250F4D),
    Color textColor = Colors.white,
    String? svgIconPath,
    IconData? icon,
    Key? buttonKey,
  }) {
    // For regular buttons (without icons), use ElevatedButton
    // instead of CommonButton
    if (svgIconPath == null && icon == null) {
      return ElevatedButton(
        key: buttonKey,
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          elevation: 0, // Remove shadow
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      );
    }
    
    // For buttons with icons, use ElevatedButton with custom layout
    return ElevatedButton(
      key: buttonKey,
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
        elevation: 0, // 移除陰影
        shadowColor: Colors.transparent,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (svgIconPath != null)
            SvgPicture.asset(
              svgIconPath,
              width: 24,
              height: 24,
            )
          else if (icon != null)
            Icon(icon),
          const SizedBox(width: 12),
          Text(text, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
