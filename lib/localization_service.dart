import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';

class LocalizationService {
  static const List<Locale> supportedLocales = [
    Locale('en', 'US'),
  ];

  static Map<String, String> _localizedStrings = {};

  static Future<void> load(Locale locale) async {
    try {
      // Locale debug removed for production
      // final countryCode = locale.languageCode == 'en' ? 'US' : 'IN';
      final jsonString = await rootBundle.loadString(
        'assets/lang/en_US.json',
        // 'assets/lang/${locale.languageCode}_US.json',
      );
      AppLogger.debug('Localization data loaded', 'LOCALE');
      final jsonMap = json.decode(jsonString) as Map<String, dynamic>;
      _localizedStrings =
          jsonMap.map((key, value) => MapEntry(key, value.toString()));
      AppLogger.info('Localization loaded successfully', 'LOCALE');
    } catch (e) {
      AppLogger.error('Error loading localization', 'LOCALE', e);
      rethrow;
    }
  }

  static String translate(String key) {
    if (_localizedStrings.isEmpty) {
      AppLogger.warning('Localization not initialized', 'LOCALE');
      return key;
    }
    return _localizedStrings[key] ?? key;
  }
}
