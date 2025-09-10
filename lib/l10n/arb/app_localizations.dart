import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'arb/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es')
  ];

  /// Text shown in the AppBar of the Counter Page
  ///
  /// In en, this message translates to:
  /// **'Counter'**
  String get counterAppBarTitle;

  /// Title shown on the Age Confirmation Page
  ///
  /// In en, this message translates to:
  /// **'Welcome to'**
  String get ageConfirmationTitle;

  /// Subtitle shown on the Age Confirmation Page
  ///
  /// In en, this message translates to:
  /// **'AvatarConnex'**
  String get ageConfirmationSubtitle;

  /// Message shown on the Age Confirmation Page
  ///
  /// In en, this message translates to:
  /// **'Our content is meant for users age 18 and older.'**
  String get ageConfirmationMessage;

  /// Agreement text shown on the Age Confirmation Page
  ///
  /// In en, this message translates to:
  /// **'By continuing, you agree to our Terms of Use and acknowledge that you understand the Privacy Policy.'**
  String get ageConfirmationAgreement;

  /// Text for back button
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backButton;

  /// Text for accept button
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get acceptButton;

  /// Title for Terms of Use page
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get termsOfUseTitle;

  /// Main content for Terms of Use page
  ///
  /// In en, this message translates to:
  /// **'Welcome to AvatarConnex! We provide an online marketplace for users to discover and commission professional talent. And we\'re glad you\'re here to read these Talent Terms of Use. If you have \"any questions\" about any of this, you can contact us at: support@AvatarConnexapp.me, and we\'ll do our best to help. The AvatarConnex website is owned and provided by AvatarConnex. In these Talent Terms of Use, we won\'t use the full corporate name. Instead, we\'ll refer to the company as \"AvatarConnex.\" And when we say \"we,\" \"us,\" or \"our,\" that\'s also referring to the company. We encourage you to read these Talent Terms of Use (the \"Talent Terms\"), our Privacy Policy, Acceptable Use Policy and our Community Guidelines carefully because they - along with other posted policies, rules, and guidelines - govern your use of and interaction with our website (www.joinAvatarConnex.com) (the \"Site\"), the other features and software and technologies, including any web-based, computer or mobile application (collectively, the \"App\") we provide, and our communications with you. To make these Talent Terms easier to read, we use the word \"Services\" here to collectively describe and encompass our Site, the App, the other features and software and technologies we provide, and our communications with you. These Talent Terms apply solely to talent users (each a \"Talent User,\" collectively \"Talent Users\") use of our Services. By using the Services, you acknowledge that you have read and understood these Talent Terms and you accept and agree to be bound and abide by these Talent Terms. If you do not agree with any part of the Talent Terms, you must not use the Services.'**
  String get termsOfUseContent;

  /// Title for arbitration section
  ///
  /// In en, this message translates to:
  /// **'Important Notice Regarding Arbitration'**
  String get arbitrationTitle;

  /// Content for arbitration section
  ///
  /// In en, this message translates to:
  /// **'PLEASE READ THESE TALENT TERMS OF USE CAREFULLY, AS THEY CONTAIN AN AGREEMENT TO ARBITRATE AND OTHER IMPORTANT INFORMATION REGARDING YOUR LEGAL RIGHTS, REMEDIES, AND OBLIGATIONS. THE AGREEMENT TO ARBITRATE REQUIRES (WITH LIMITED EXCEPTION) THAT YOU SUBMIT CLAIMS YOU HAVE AGAINST US TO BINDING AND FINAL ARBITRATION, AND FURTHER THAT: (1) YOU WILL ONLY BE PERMITTED TO PURSUE CLAIMS AGAINST COMPANY ON AN INDIVIDUAL BASIS, NOT AS A PLAINTIFF OR CLASS MEMBER IN ANY CLASS OR REPRESENTATIVE ACTION OR PROCEEDING, (2) YOU WILL ONLY BE PERMITTED TO SEEK RELIEF (INCLUDING MONETARY, INJUNCTIVE, AND DECLARATORY RELIEF) ON AN INDIVIDUAL BASIS, AND (3) YOU MAY NOT BE ABLE TO HAVE ANY CLAIMS YOU HAVE AGAINST US RESOLVED BY A JURY OR IN A COURT OF LAW.'**
  String get arbitrationContent;

  /// Title for changes section
  ///
  /// In en, this message translates to:
  /// **'Changes to Talent Terms and Services'**
  String get changesTitle;

  /// Content for changes section
  ///
  /// In en, this message translates to:
  /// **'Our Services are evolving, and hence we may update them and the Talent Terms from time to time. If we modify the Talent Terms, we\'ll let you know either by posting the updated Talent Terms within the Services or through other communications. It\'s important that you review the Talent Terms whenever we update them or when you use the Services. If you continue to use the Services after we have posted updated Talent Terms, you are agreeing to be bound by the updated Talent Terms. If you don\'t agree to be bound by the updated Talent Terms, then you may not use the Services anymore and you are prohibited from doing so. We may, at our sole discretion, change or discontinue all or any part of the offerings we provide via our Services, at any time and without notice.'**
  String get changesContent;

  /// Title for session expired dialog
  ///
  /// In en, this message translates to:
  /// **'Session Expired'**
  String get session_expired;

  /// Message for session expired dialog
  ///
  /// In en, this message translates to:
  /// **'Your session has expired, please login again'**
  String get your_session_expired_login_again;

  /// OK button text
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// Title for network error dialog
  ///
  /// In en, this message translates to:
  /// **'No Internet Connection'**
  String get no_internet_connection;

  /// Message for network error dialog
  ///
  /// In en, this message translates to:
  /// **'Please check your internet connection and try again.'**
  String get check_internet_connection_try_again;

  /// Retry button text
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// Dismiss button text
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
