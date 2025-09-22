import 'dart:async';
import 'dart:developer';
import 'dart:ui';
import 'package:bloc/bloc.dart';
import 'package:descope/descope.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_avatar_connex/config/app_config.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/firebase_options.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/services/firebase_messaging_service.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:flutter_windowmanager_plus/flutter_windowmanager_plus.dart';
import 'package:screen_protector/screen_protector.dart';

class AppBlocObserver extends BlocObserver {
  const AppBlocObserver();

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    log('onChange(${bloc.runtimeType}, $change)');
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    log('onError(${bloc.runtimeType}, $error, $stackTrace)');
    super.onError(bloc, error, stackTrace);
  }
}

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  WidgetsFlutterBinding.ensureInitialized();

  // Prevent screenshots/recordings globally
  // await ScreenProtector.preventScreenshotOn();
  await FlutterWindowManagerPlus.addFlags(FlutterWindowManagerPlus.FLAG_SECURE);

  FlutterError.onError = (details) {
    log(details.exceptionAsString(), stackTrace: details.stack);
  };

  Bloc.observer = const AppBlocObserver();
  // Load the device locale
  final deviceLocale = PlatformDispatcher.instance.locale;
  await LocalizationService.load(deviceLocale);

  // Add cross-flavor configuration here
  Descope.setup(AppConfig.instance.descopeProjectId);
  await Descope.sessionManager.loadSession();
  Stripe.publishableKey = RoutePath.stripePublishableKey;
  await Stripe.instance.applySettings();
  // Initialize Firebase Messaging
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await FirebaseMessagingService.initialize();
  final fcmToken = await FirebaseMessagingService.getCurrentToken();
  AppLogger.info('FCM TOKEN -> $fcmToken');
  // Store FCM token securely
  if (fcmToken != null) {
    const secureStorage = FlutterSecureStorage(
      aOptions: AndroidOptions(
        encryptedSharedPreferences: true,
      ),
      iOptions: IOSOptions(
        accessibility: KeychainAccessibility.first_unlock_this_device,
      ),
    );
    final tokenStorage = SecureTokenStorageService(secureStorage);

    await tokenStorage.storeFcmToken(fcmToken: fcmToken);
  }
  runApp(await builder());
}
