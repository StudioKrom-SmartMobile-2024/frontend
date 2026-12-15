import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_nl.dart';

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
    Locale('nl')
  ];

  /// No description provided for @continueTxt.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueTxt;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get darkMode;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @toggleGestures.
  ///
  /// In en, this message translates to:
  /// **'Shake head to pause video'**
  String get toggleGestures;

  /// No description provided for @selectedLanguage.
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get selectedLanguage;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'FEELING OVERWHELMED?'**
  String get welcomeTitle;

  /// No description provided for @welcomeDescription.
  ///
  /// In en, this message translates to:
  /// **'Discover the world first-hand as it is for those suffering from sensory overload'**
  String get welcomeDescription;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started now'**
  String get getStarted;

  /// No description provided for @overstimulatingExperiencesTitle.
  ///
  /// In en, this message translates to:
  /// **'Overstimulating experiences'**
  String get overstimulatingExperiencesTitle;

  /// No description provided for @overstimulatingExperiencesDescription.
  ///
  /// In en, this message translates to:
  /// **'Experience the world as it is for those who struggle with sensory overload on a daily basis.'**
  String get overstimulatingExperiencesDescription;

  /// No description provided for @theMallTitle.
  ///
  /// In en, this message translates to:
  /// **'The mall'**
  String get theMallTitle;

  /// No description provided for @theMallDescriptionShort.
  ///
  /// In en, this message translates to:
  /// **'Bright lights and color'**
  String get theMallDescriptionShort;

  /// No description provided for @theStationTitle.
  ///
  /// In en, this message translates to:
  /// **'Train station'**
  String get theStationTitle;

  /// No description provided for @theStationDescriptionShort.
  ///
  /// In en, this message translates to:
  /// **'Transit rush'**
  String get theStationDescriptionShort;

  /// No description provided for @thePlaygroundTitle.
  ///
  /// In en, this message translates to:
  /// **'Playground'**
  String get thePlaygroundTitle;

  /// No description provided for @thePlaygroundDescriptionShort.
  ///
  /// In en, this message translates to:
  /// **'Kid\'s POV'**
  String get thePlaygroundDescriptionShort;

  /// No description provided for @theConcertTitle.
  ///
  /// In en, this message translates to:
  /// **'A concert'**
  String get theConcertTitle;

  /// No description provided for @theConcertDescriptionShort.
  ///
  /// In en, this message translates to:
  /// **'Live noise and crowds'**
  String get theConcertDescriptionShort;

  /// No description provided for @exitVRConfirm.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get exitVRConfirm;

  /// No description provided for @exitVRCancel.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get exitVRCancel;

  /// No description provided for @startVRConfirm.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get startVRConfirm;

  /// No description provided for @disclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'DISCLAIMER'**
  String get disclaimerTitle;

  /// No description provided for @disclaimerDescription.
  ///
  /// In en, this message translates to:
  /// **'This video contains intense sensory stimuli and may not be suitable for individuals with sensory overload. Viewer discretion is advised.'**
  String get disclaimerDescription;

  /// No description provided for @exitExperienceTitle.
  ///
  /// In en, this message translates to:
  /// **'EXIT EXPERIENCE'**
  String get exitExperienceTitle;

  /// No description provided for @exitExperienceDescription.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to exit the experience?'**
  String get exitExperienceDescription;

  /// No description provided for @theMallDescriptionLong.
  ///
  /// In en, this message translates to:
  /// **'Enter a lively shopping center filled with colorful advertisements, loud chatter, and diverse store sounds. Experience the sensory overload of a day spent at the mall.'**
  String get theMallDescriptionLong;

  /// No description provided for @theStationDescriptionLong.
  ///
  /// In en, this message translates to:
  /// **'Step into a bustling train station filled with the hustle and bustle of commuters rushing to catch their rides. The sound of trains arriving and departing, the PA system announcing arrivals and delays, and the chatter of passengers creates a symphony of noise. The smell of coffee, food vendors, and exhaust fumes fills the air as people weave in and out of the crowds.'**
  String get theStationDescriptionLong;

  /// No description provided for @thePlaygroundDescriptionLong.
  ///
  /// In en, this message translates to:
  /// **'Enter a lively playground filled with the laughter of children running and playing. The sounds of squeaking swings, clanging metal bars, and playful shouts create an atmosphere of joy and energy. The smell of freshly cut grass, sunscreen, and snacks drifts through the air as parents watch over their kids and the sound of giggles and slides fills the air.'**
  String get thePlaygroundDescriptionLong;

  /// No description provided for @theConcertDescriptionLong.
  ///
  /// In en, this message translates to:
  /// **'Feel the energy of a packed concert venue as the music fills the air and the crowd roars with excitement. The thumping bass, screaming fans, and vibrant lights create a sensory overload of sound and sight. The smell of sweat, beer, and popcorn mingles with the excitement as the performers take the stage and the music starts to play.'**
  String get theConcertDescriptionLong;

  /// No description provided for @strategyHeadphones.
  ///
  /// In en, this message translates to:
  /// **'Wear headphones'**
  String get strategyHeadphones;

  /// No description provided for @strategyFriends.
  ///
  /// In en, this message translates to:
  /// **'Go with friends'**
  String get strategyFriends;

  /// No description provided for @strategyFamily.
  ///
  /// In en, this message translates to:
  /// **'Go with family'**
  String get strategyFamily;

  /// No description provided for @strategyAvoidKids.
  ///
  /// In en, this message translates to:
  /// **'Avoid kids'**
  String get strategyAvoidKids;

  /// No description provided for @strategyEarplugs.
  ///
  /// In en, this message translates to:
  /// **'Wear earplugs'**
  String get strategyEarplugs;

  /// No description provided for @triggerCrowds.
  ///
  /// In en, this message translates to:
  /// **'Crowds'**
  String get triggerCrowds;

  /// No description provided for @triggerNoise.
  ///
  /// In en, this message translates to:
  /// **'Noise'**
  String get triggerNoise;

  /// No description provided for @triggerVehicles.
  ///
  /// In en, this message translates to:
  /// **'Vehicles'**
  String get triggerVehicles;

  /// No description provided for @triggerKids.
  ///
  /// In en, this message translates to:
  /// **'Kids'**
  String get triggerKids;

  /// No description provided for @triggerScreaming.
  ///
  /// In en, this message translates to:
  /// **'Screaming'**
  String get triggerScreaming;

  /// No description provided for @triggerLights.
  ///
  /// In en, this message translates to:
  /// **'Lights'**
  String get triggerLights;

  /// No description provided for @triggerLoud.
  ///
  /// In en, this message translates to:
  /// **'Loud'**
  String get triggerLoud;

  /// No description provided for @experienceWIP.
  ///
  /// In en, this message translates to:
  /// **'Sorry, we\'re still working hard on this experience. In the mean time, feel free to try one of our finished experiences.'**
  String get experienceWIP;

  /// No description provided for @strategiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Strategies'**
  String get strategiesTitle;

  /// No description provided for @strategiesDescription.
  ///
  /// In en, this message translates to:
  /// **'If you notice that you or a close one experiences sensory issues in such environment these are common helping tricks:'**
  String get strategiesDescription;

  /// No description provided for @confirmEnterVR.
  ///
  /// In en, this message translates to:
  /// **'Proceed'**
  String get confirmEnterVR;

  /// No description provided for @rateExperienceTitle.
  ///
  /// In en, this message translates to:
  /// **'Rate the experience'**
  String get rateExperienceTitle;

  /// No description provided for @rateExperienceDescription.
  ///
  /// In en, this message translates to:
  /// **'Your feedback is important for us in order to make these experiences as accurate as possible'**
  String get rateExperienceDescription;

  /// No description provided for @rateExperienceCommentTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave a comment'**
  String get rateExperienceCommentTitle;

  /// No description provided for @feelingQuestion.
  ///
  /// In en, this message translates to:
  /// **'How did you feel?'**
  String get feelingQuestion;

  /// No description provided for @feelingDisoriented.
  ///
  /// In en, this message translates to:
  /// **'Disoriented'**
  String get feelingDisoriented;

  /// No description provided for @feelingInformed.
  ///
  /// In en, this message translates to:
  /// **'Informed'**
  String get feelingInformed;

  /// No description provided for @feelingRelatable.
  ///
  /// In en, this message translates to:
  /// **'Relatable'**
  String get feelingRelatable;

  /// No description provided for @skipRatingButton.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skipRatingButton;

  /// No description provided for @confirmRatingButton.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get confirmRatingButton;

  /// No description provided for @confirmSkipTitle.
  ///
  /// In en, this message translates to:
  /// **'Are you sure?'**
  String get confirmSkipTitle;

  /// No description provided for @confirmSkipDescription.
  ///
  /// In en, this message translates to:
  /// **'Your opinion is very valuable to us'**
  String get confirmSkipDescription;

  /// No description provided for @skipFeedbackYes.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skipFeedbackYes;

  /// No description provided for @skipFeedbackNo.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get skipFeedbackNo;

  /// No description provided for @feedbackReceivedTitle.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your feedback!'**
  String get feedbackReceivedTitle;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @settingsLocaleEN.
  ///
  /// In en, this message translates to:
  /// **'English (EN)'**
  String get settingsLocaleEN;

  /// No description provided for @settingsLocaleNL.
  ///
  /// In en, this message translates to:
  /// **'Dutch (NL)'**
  String get settingsLocaleNL;

  /// No description provided for @seeIntroAgain.
  ///
  /// In en, this message translates to:
  /// **'I wish to see the introduction again.'**
  String get seeIntroAgain;

  /// No description provided for @selectDifficulty.
  ///
  /// In en, this message translates to:
  /// **'Select scene intensity'**
  String get selectDifficulty;

  /// No description provided for @enterExperience.
  ///
  /// In en, this message translates to:
  /// **'Enter experience'**
  String get enterExperience;

  /// No description provided for @difficultyHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get difficultyHard;

  /// No description provided for @difficultyNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get difficultyNormal;

  /// No description provided for @difficultyEasy.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get difficultyEasy;

  /// No description provided for @aftercareStart.
  ///
  /// In en, this message translates to:
  /// **'Visit '**
  String get aftercareStart;

  /// No description provided for @aftercareEnd.
  ///
  /// In en, this message translates to:
  /// **' for resources and support for yourself or a loved one experiencing overstimulation or other discomfort.'**
  String get aftercareEnd;

  /// No description provided for @aftercareTitle.
  ///
  /// In en, this message translates to:
  /// **'Feeling overwhelmed after using our app?'**
  String get aftercareTitle;

  /// No description provided for @aftercareAttemptSkip.
  ///
  /// In en, this message translates to:
  /// **'Please take the time to carefully read this.'**
  String get aftercareAttemptSkip;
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
      <String>['en', 'nl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'nl':
      return AppLocalizationsNl();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
