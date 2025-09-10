import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/router/app_router.dart';
import 'package:flutter_avatar_connex/services/descope_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class AppInterceptor extends Interceptor {
  AppInterceptor(this.ref);

  final Ref ref;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppLogger.error('DioException occurred: ${err.type} - ${err.message}');

    // Handle 401 token expiration
    final data = err.response?.data as Map<String, dynamic>?;
    if (err.response?.statusCode == 401 &&
        data?['message'] == 'Token validation failed') {
      AppLogger.error('🔥 401 DETECTED - Calling _handleTokenExpired');
      showDialog<void>(
        context: navigatorKey.currentContext!,
        barrierDismissible: false,
        builder: (_) => AlertDialog.adaptive(
          backgroundColor: ColorConst.appBarBgColor,
          title: Text(
            LocalizationService.translate('session_expired'),
            style: size20W700(
              textColor: Colors.black,
              lineHeight: 1.28,
              letterSpacing: 0.27,
            ),
          ),
          content: Text(
            LocalizationService.translate('your_session_expired_login_again'),
            style: size18W700(
              textColor: Colors.black,
              lineHeight: 1.28,
              letterSpacing: 0.27,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                // _ref
                //     .read(descopeServiceProvider)
                //     .logout(navigatorKey.currentContext!);
                // Use a detached container to break circular link
                final container = ProviderScope.containerOf(
                  navigatorKey.currentContext!,
                  listen: false,
                );
                container
                    .read(descopeServiceProvider)
                    .logout(navigatorKey.currentContext!);
                navigatorKey.currentContext!.pop(); // Close the dialog
                // navigatorKey.currentContext!.push(RoutePath.onboarding);
                // Optionally, you can navigate to the login page
                // context.go(AppRouter.loginRoute);
              },
              child: Text(
                LocalizationService.translate('ok'),
                style: size18W700(
                  textColor: Colors.black,
                  lineHeight: 1.28,
                  letterSpacing: 0.27,
                ),
              ),
            ),
          ],
        ),
      );
    } else if (err.response?.statusCode == 500) {
      AppLogger.error('🔥 500 DETECTED -');
      showDialog<void>(
        context: navigatorKey.currentContext!,
        barrierDismissible: false,
        builder: (_) => AlertDialog.adaptive(
          backgroundColor: ColorConst.appBarBgColor,
          title: Text(
            LocalizationService.translate('500_error'),
            style: size20W700(
              textColor: Colors.black,
              lineHeight: 1.28,
              letterSpacing: 0.27,
            ),
          ),
          content: Text(
            LocalizationService.translate('500_system_error'),
            style: size18W700(
              textColor: Colors.black,
              lineHeight: 1.28,
              letterSpacing: 0.27,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                navigatorKey.currentContext!.pop(); // Close the dialog
              },
              child: Text(
                LocalizationService.translate('ok'),
                style: size18W700(
                  textColor: Colors.black,
                  lineHeight: 1.28,
                  letterSpacing: 0.27,
                ),
              ),
            ),
          ],
        ),
      );
    } else if (err.response?.statusCode == 502) {
      AppLogger.error('🔥 502 DETECTED - DATABASE_ERROR');
      showDialog<void>(
        context: navigatorKey.currentContext!,
        barrierDismissible: false,
        builder: (_) => AlertDialog.adaptive(
          backgroundColor: ColorConst.appBarBgColor,
          title: Text(
            LocalizationService.translate('502_error'),
            style: size20W700(
              textColor: Colors.black,
              lineHeight: 1.28,
              letterSpacing: 0.27,
            ),
          ),
          content: Text(
            LocalizationService.translate(
              'something_went_wrong_try_after_sometime',
            ),
            style: size18W700(
              textColor: Colors.black,
              lineHeight: 1.28,
              letterSpacing: 0.27,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                navigatorKey.currentContext!.pop(); // Close the dialog
              },
              child: Text(
                LocalizationService.translate('ok'),
                style: size18W700(
                  textColor: Colors.black,
                  lineHeight: 1.28,
                  letterSpacing: 0.27,
                ),
              ),
            ),
          ],
        ),
      );
    }

    super.onError(err, handler);
  }
}
