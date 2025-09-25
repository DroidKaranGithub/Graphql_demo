import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/app_bar.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/features/login/login_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
          onBackPressed: () => context.go('/'),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20),
                Text(
                  LocalizationService.translate('log_in_to_avatarConnex'),
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF8B5CF6),
                  ),
                ),
                const SizedBox(height: 28),

                // Display account locked error
                if (loginState.isAccountLocked)
                  _buildErrorBox(
                    LocalizationService.translate(
                      'login_fail',
                    ),
                    loginState.errorMessage,
                    LocalizationService.translate('reset_your_password'),
                    () => ref
                        .read(loginViewModelProvider.notifier)
                        .forgotPassword(context),
                  ),

                Text(
                  LocalizationService.translate('user_name_email'),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                _buildTextField(
                  LocalizationService.translate('user_name_email'),
                  onChanged: (value) => ref
                      .read(loginViewModelProvider.notifier)
                      .updateUsername(value),
                  key: const Key('username_field'),
                  hasError: loginState.hasUsernameValidationError,
                  errorText: loginState.usernameError,
                ),

                const SizedBox(height: 16),
                Text(
                  LocalizationService.translate('password'),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                _buildTextField(
                  LocalizationService.translate('password'),
                  isPassword: true,
                  onChanged: (value) => ref
                      .read(loginViewModelProvider.notifier)
                      .updatePassword(value),
                  key: const Key('password_field'),
                  hasError: loginState.hasPasswordValidationError,
                  errorText: loginState.passwordError,
                ),

                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => ref
                        .read(loginViewModelProvider.notifier)
                        .forgotPassword(context),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      LocalizationService.translate('forgot_password'),
                      style: const TextStyle(color: Color(0xFF8B5CF6)),
                    ),
                  ),
                ),

                const SizedBox(height: 24),
                _buildButton(
                  text: loginState.isLoading
                      ? LocalizationService.translate('logging_in')
                      : LocalizationService.translate('log_in'),
                  onPressed: loginState.isLoading
                      ? () {}
                      : () async {
                          final viewModel =
                              ref.read(loginViewModelProvider.notifier);
                          final result = await viewModel.login(context);

                          // Only show error dialog if validation passed 
                          // but API failed
                          if (!result && context.mounted) {
                            final currentState = 
                                ref.read(loginViewModelProvider);
                            final hasValidationErrors = 
                                currentState.hasUsernameValidationError || 
                                currentState.hasPasswordValidationError;
                            
                            if (!hasValidationErrors) {
                              _showErrorDialog(context);
                            }
                          }
                        },
                  buttonKey: const Key('login_button'),
                ), // Login Button

                const SizedBox(height: 24),
                const Row(
                  children: [
                    Expanded(child: Divider(color: Color(0xFF663CA6))),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'OR',
                        style: TextStyle(color: Color(0xFF663CA6)),
                      ),
                    ),
                    Expanded(child: Divider(color: Color(0xFF663CA6))),
                  ],
                ),

                const SizedBox(height: 24),
                _buildButton(
                  text: LocalizationService.translate('sign_in_with_google'),
                  onPressed: () => ref
                      .read(loginViewModelProvider.notifier)
                      .signInWithGoogle(context),
                  svgIconPath: 'assets/images/icons/google_Icon.svg',
                ), // Google Login Button

                const SizedBox(height: 16),
                _buildButton(
                  text: LocalizationService.translate('sign_in_with_apple'),
                  onPressed: () => ref
                      .read(loginViewModelProvider.notifier)
                      .signInWithApple(context),
                  svgIconPath: 'assets/images/icons/apple_lcon.svg',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildErrorBox(
    String title,
    String message,
    String actionText,
    VoidCallback onAction,
  ) {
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
                style: TextStyle(
                  color: Colors.purple.shade300,
                  fontWeight: FontWeight.bold,
                ),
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
             behavior: HitTestBehavior.translucent,
            onTap: onAction,
            child: Text(
              actionText,
              style: TextStyle(
                color: Colors.purple.shade300,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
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
            hintText: '${LocalizationService.translate('enter_your')} '
                '${hint.toLowerCase()}',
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

  // Display login failure dialog
  void _showErrorDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(
          LocalizationService.translate(
            'sing_in_failed',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(LocalizationService.translate('ok')),
          ),
        ],
      ),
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
    // If it's a regular button (no icon), use CommonButton
    if (svgIconPath == null && icon == null) {
      return CommonButton(
        text: text,
        onPressed: onPressed,
        backgroundColor: backgroundColor,
        textColor: textColor,
        buttonKey: buttonKey,
      );
    }

    // If it's a button with icon, use ElevatedButton with custom layout
    return ElevatedButton(
      key: buttonKey,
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
            Icon(icon),
          const SizedBox(width: 12),
          Text(text, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
