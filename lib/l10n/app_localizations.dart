import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_ja.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('es'),
    Locale('ja'),
  ];

  /// The title of the application
  ///
  /// In en, this message translates to:
  /// **'Sake Exam L3:Pro Certification'**
  String get appTitle;

  /// Title shown on the home screen
  ///
  /// In en, this message translates to:
  /// **'Sake Exam L3:Pro Certification'**
  String get homeTitle;

  /// Subtitle shown on the home screen
  ///
  /// In en, this message translates to:
  /// **'Master the art of Sake. Professional Certification.'**
  String get homeSubtitle;

  /// Title for Part 1
  ///
  /// In en, this message translates to:
  /// **'Ingredients & Raw Materials'**
  String get part1Title;

  /// Title for Part 2
  ///
  /// In en, this message translates to:
  /// **'Fermentation & Microbiology'**
  String get part2Title;

  /// Title for Part 3
  ///
  /// In en, this message translates to:
  /// **'Production Process & Maturation'**
  String get part3Title;

  /// Title for Part 4
  ///
  /// In en, this message translates to:
  /// **'Regulations, Service & Pairing'**
  String get part4Title;

  /// Title for Part 5
  ///
  /// In en, this message translates to:
  /// **'Advanced Science & History'**
  String get part5Title;

  /// Button text to review incorrect answers
  ///
  /// In en, this message translates to:
  /// **'Review Weakness'**
  String get reviewWeakness;

  /// Message shown when the answer is correct
  ///
  /// In en, this message translates to:
  /// **'Correct!'**
  String get correct;

  /// Message shown when the answer is incorrect
  ///
  /// In en, this message translates to:
  /// **'Incorrect...'**
  String get incorrect;

  /// Label for the question number
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get questionLabel;

  /// Title for the result screen
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get resultTitle;

  /// Button text to go back to home
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get backToHome;

  /// Loading text
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// Message shown when no data is found
  ///
  /// In en, this message translates to:
  /// **'No data available'**
  String get noData;

  /// Message shown when score is perfect
  ///
  /// In en, this message translates to:
  /// **'PERFECT! 🎉'**
  String get perfectMessage;

  /// Message shown when score is passing
  ///
  /// In en, this message translates to:
  /// **'Great job! You passed!'**
  String get passMessage;

  /// Message shown when score is failing
  ///
  /// In en, this message translates to:
  /// **'Almost! Let\'s review.'**
  String get failMessage;

  /// Label for image questions
  ///
  /// In en, this message translates to:
  /// **'Image Question'**
  String get imageQuestion;

  /// Button to review mistakes
  ///
  /// In en, this message translates to:
  /// **'Review Mistakes'**
  String get reviewMistakes;

  /// Button to retry the quiz
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// Label for the score
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get scoreLabel;

  /// Title for settings page
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Button to restore purchases
  ///
  /// In en, this message translates to:
  /// **'Restore Purchases'**
  String get restorePurchases;

  /// Button to open privacy policy
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// Button to contact support
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// Label for app version
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get appVersion;

  /// No description provided for @premiumUnlock.
  ///
  /// In en, this message translates to:
  /// **'Remove Ads'**
  String get premiumUnlock;

  /// No description provided for @premiumDesc.
  ///
  /// In en, this message translates to:
  /// **'Remove all advertisements from the app'**
  String get premiumDesc;

  /// Message for successful purchase
  ///
  /// In en, this message translates to:
  /// **'Purchase successful!'**
  String get purchaseSuccess;

  /// Message for successful restore
  ///
  /// In en, this message translates to:
  /// **'Purchases restored!'**
  String get restoreSuccess;

  /// Message for failed restore
  ///
  /// In en, this message translates to:
  /// **'Nothing to restore.'**
  String get restoreFail;

  /// Label for locked content
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get locked;

  /// Label for buy button
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get buy;

  /// No description provided for @otherApps.
  ///
  /// In en, this message translates to:
  /// **'Other Apps'**
  String get otherApps;

  /// No description provided for @sisterAppPromoTitle.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get sisterAppPromoTitle;

  /// No description provided for @sisterAppPromoDesc.
  ///
  /// In en, this message translates to:
  /// **'Master Sake Level 1 with our dedicated study and quiz app!'**
  String get sisterAppPromoDesc;

  /// No description provided for @gotoStore.
  ///
  /// In en, this message translates to:
  /// **'Go to Store'**
  String get gotoStore;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @shuffle.
  ///
  /// In en, this message translates to:
  /// **'Shuffle'**
  String get shuffle;

  /// No description provided for @sequential.
  ///
  /// In en, this message translates to:
  /// **'Sequential'**
  String get sequential;

  /// No description provided for @premiumUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Premium Upgrade'**
  String get premiumUpgrade;

  /// No description provided for @benefit1Title.
  ///
  /// In en, this message translates to:
  /// **'Unlock \'Sequential\' Mode'**
  String get benefit1Title;

  /// No description provided for @benefit1Desc.
  ///
  /// In en, this message translates to:
  /// **'Solve all questions in order from the first one.'**
  String get benefit1Desc;

  /// No description provided for @benefit2Title.
  ///
  /// In en, this message translates to:
  /// **'Remove All Ads'**
  String get benefit2Title;

  /// No description provided for @benefit2Desc.
  ///
  /// In en, this message translates to:
  /// **'Completely hide all banners and video ads.'**
  String get benefit2Desc;

  /// No description provided for @benefit3Title.
  ///
  /// In en, this message translates to:
  /// **'Category Review'**
  String get benefit3Title;

  /// No description provided for @benefit3Desc.
  ///
  /// In en, this message translates to:
  /// **'Efficiently review by narrowing down by part.'**
  String get benefit3Desc;

  /// No description provided for @upgradeNow.
  ///
  /// In en, this message translates to:
  /// **'Upgrade Now'**
  String get upgradeNow;

  /// No description provided for @selectCategory.
  ///
  /// In en, this message translates to:
  /// **'Select Category'**
  String get selectCategory;

  /// No description provided for @questionsLabelPlural.
  ///
  /// In en, this message translates to:
  /// **'{count} questions'**
  String questionsLabelPlural(int count);

  /// No description provided for @allCategories.
  ///
  /// In en, this message translates to:
  /// **'All Categories'**
  String get allCategories;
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
      <String>['en', 'es', 'ja'].contains(locale.languageCode);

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
    case 'ja':
      return AppLocalizationsJa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
