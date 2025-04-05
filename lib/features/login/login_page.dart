import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/app_bar.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/features/login/login_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 監聽 LoginViewModel 的狀態
    final loginState = ref.watch(loginViewModelProvider);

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
        appBar: CommonAppBar(
          showBackButton: true,
          onBackPressed: () => context.go('/'),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
        
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20),
                const Text(
                  'Log in to AvatarConnex',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF8B5CF6),
                  ),
                ),
                const SizedBox(height: 28),
                
                // 顯示帳戶鎖定錯誤
                if (loginState.isAccountLocked)
                  _buildErrorBox(
                    'Login Failed',
                    loginState.errorMessage,
                    'Reset your Password',
                    () => ref.read(loginViewModelProvider.notifier).forgotPassword(context),
                  ),
                
                const Text(
                  'Username or Email',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                _buildTextField(
                  'Username or Email',
                  onChanged: (value) => ref.read(loginViewModelProvider.notifier).updateUsername(value),
                  key: const Key('username_field'),
                ),
                
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Password',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    if (loginState.hasPasswordError)
                      Text(
                        'Incorrect Password',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.red.shade400,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                _buildTextField(
                  'Password', 
                  isPassword: true,
                  onChanged: (value) => ref.read(loginViewModelProvider.notifier).updatePassword(value),
                  key: const Key('password_field'),
                  errorIcon: loginState.hasPasswordError,
                ),
                
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => ref.read(loginViewModelProvider.notifier).forgotPassword(context),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      'Forgot Password?',
                      style: TextStyle(color: Color(0xFF8B5CF6)),
                    ),
                  ),
                ),
                
                const SizedBox(height: 24),
                CommonButton(
                  text: loginState.isLoading ? 'Logging in...' : 'Log In',
                  onPressed: loginState.isLoading 
                      ? () {} // 禁用狀態下的空操作
                      : () => ref.read(loginViewModelProvider.notifier).login(context),
                  backgroundColor: const Color(0xFF250F4D),
                  buttonKey: const Key('login_button'),
                ),
                
                const SizedBox(height: 24),
                const Row(
                  children: [
                    Expanded(child: Divider(color: Color(0xFF663CA6))),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text('OR', style: TextStyle(color: Color(0xFF663CA6))),
                    ),
                    Expanded(child: Divider(color: Color(0xFF663CA6))),
                  ],
                ),
                
                const SizedBox(height: 24),
                _buildSocialLoginButton(
                  'Sign In with Google',
                  '',
                  const Color(0xFF250F4D),
                  Colors.white,
                  svgIconPath: 'assets/images/icons/google_Icon.svg',
                  onPressed: () { ref.read(loginViewModelProvider.notifier).signInWithGoogle(context); },
                ),

                const SizedBox(height: 16),
                _buildSocialLoginButton(
                  'Sign In with Apple',
                  '',
                  const Color(0xFF250F4D),
                  Colors.white,
                  svgIconPath: 'assets/images/icons/apple_lcon.svg',
                  onPressed: () { ref.read(loginViewModelProvider.notifier).signInWithApple(context); },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildErrorBox(String title, String message, String actionText, VoidCallback onAction) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E0A3C),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.purple.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.shield, color: Colors.purple.shade300),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(color: Colors.purple.shade300, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: const TextStyle(color: Colors.white),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: onAction,
            child: Text(
              actionText,
              style: TextStyle(color: Colors.purple.shade300, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(String hint, {
    bool isPassword = false, 
    void Function(String)? onChanged,
    Key? key,
    bool errorIcon = false,
  }) {
    return TextField(
      key: key,
      obscureText: isPassword,
      style: const TextStyle(color: Colors.white),
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: 'Enter your ${hint.toLowerCase()}',
        hintStyle: TextStyle(color: Colors.grey.shade400),
        filled: true,
        fillColor: const Color(0xFF1E1433),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: errorIcon ? BorderSide(color: Colors.red.shade400) : BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: errorIcon 
              ? BorderSide(color: Colors.red.shade400) 
              : const BorderSide(color: Color(0xFF8B5CF6)),
        ),
        suffixIcon: errorIcon 
            ? Icon(Icons.error_outline, color: Colors.red.shade400) 
            : null,
      ),
    );
  }

  Widget _buildSocialLoginButton(
    String text,
    String logo,
    Color backgroundColor,
    Color textColor, {
    IconData? icon,
    String? svgIconPath,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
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
            Icon(icon)
          else if (logo.isNotEmpty)
            Container(
              width: 24,
              height: 24,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFF4C1D95),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                logo,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          const SizedBox(width: 12),
          Text(text, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
