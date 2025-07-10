import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LocalizationService {
  static const List<Locale> supportedLocales = [
    Locale('en', 'US'),
  ];

  static Map<String, String> _localizedStrings = {};

  static Future<void> load(Locale locale) async {
    try {
      // debugPrint('LOCALE -> ${locale.countryCode}');
      // final countryCode = locale.languageCode == 'en' ? 'US' : 'IN';
      final jsonString = await rootBundle.loadString(
        'assets/lang/en_US.json',
        // 'assets/lang/${locale.languageCode}_US.json',
      );
      debugPrint('LOCALE -> $jsonString');
      final jsonMap = json.decode(jsonString) as Map<String, dynamic>;
      _localizedStrings =
          jsonMap.map((key, value) => MapEntry(key, value.toString()));
      debugPrint('Localization loaded successfully');
    } catch (e) {
      debugPrint('Error loading localization: $e');
      rethrow;
    }
  }

  static String translate(String key) {
    if (_localizedStrings.isEmpty) {
      debugPrint('Localization not initialized. Returning key: $key');
      return key;
    }
    return _localizedStrings[key] ?? key;
  }
}
