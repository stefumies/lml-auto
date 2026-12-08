import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_sv.dart';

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
    Locale('fi'),
    Locale('sv')
  ];

  /// No description provided for @lumoralInspiringOralHealth.
  ///
  /// In en, this message translates to:
  /// **'Lumoral – Inspiring Oral Health'**
  String get lumoralInspiringOralHealth;

  /// No description provided for @welcomeToUseLumoral.
  ///
  /// In en, this message translates to:
  /// **'Welcome to use Lumoral.'**
  String get welcomeToUseLumoral;

  /// No description provided for @insideTheBox.
  ///
  /// In en, this message translates to:
  /// **'Inside the box, you’ll find everything you need for better oral health.'**
  String get insideTheBox;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @firstTheresALumoralDevice.
  ///
  /// In en, this message translates to:
  /// **'First, there’s a Lumoral device.'**
  String get firstTheresALumoralDevice;

  /// No description provided for @youllAlsoFindAPowerSource.
  ///
  /// In en, this message translates to:
  /// **'You’ll also find a power source...'**
  String get youllAlsoFindAPowerSource;

  /// No description provided for @someLumorinseTabletsToStartWith.
  ///
  /// In en, this message translates to:
  /// **'some Lumorinse tablets to start with...'**
  String get someLumorinseTabletsToStartWith;

  /// No description provided for @andAMeasurementCup.
  ///
  /// In en, this message translates to:
  /// **'and a measurement cup for Lumorinse liquid.'**
  String get andAMeasurementCup;

  /// No description provided for @lastlyWePackedAManual.
  ///
  /// In en, this message translates to:
  /// **'Lastly, we packed a manual for you. It’s worth reading, we promise.'**
  String get lastlyWePackedAManual;

  /// No description provided for @nextPleaseLogInOrCreateAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Next, please log in or create an account.'**
  String get nextPleaseLogInOrCreateAnAccount;

  /// No description provided for @logInOrCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Log in or create account'**
  String get logInOrCreateAccount;

  /// No description provided for @logInWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Log in with Google'**
  String get logInWithGoogle;

  /// No description provided for @logInWithApple.
  ///
  /// In en, this message translates to:
  /// **'Log in with Apple'**
  String get logInWithApple;

  /// No description provided for @eMail.
  ///
  /// In en, this message translates to:
  /// **'E-mail'**
  String get eMail;

  /// No description provided for @exampleDomainCom.
  ///
  /// In en, this message translates to:
  /// **'example@domain.com'**
  String get exampleDomainCom;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @typeAtLeast6Characters.
  ///
  /// In en, this message translates to:
  /// **'Type at least 6 characters'**
  String get typeAtLeast6Characters;

  /// No description provided for @forgotYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password?'**
  String get forgotYourPassword;

  /// No description provided for @logInWithEMail.
  ///
  /// In en, this message translates to:
  /// **'Log in with e-mail'**
  String get logInWithEMail;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @buyLumoralDevice.
  ///
  /// In en, this message translates to:
  /// **'Buy Lumoral device'**
  String get buyLumoralDevice;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @nameExample.
  ///
  /// In en, this message translates to:
  /// **'Ann Smith'**
  String get nameExample;

  /// No description provided for @deviceSerialNumber.
  ///
  /// In en, this message translates to:
  /// **'Device serial number'**
  String get deviceSerialNumber;

  /// No description provided for @reasonOfPurchase.
  ///
  /// In en, this message translates to:
  /// **'Reason of purchase'**
  String get reasonOfPurchase;

  /// No description provided for @dentistOrDentalHygienistRecommended.
  ///
  /// In en, this message translates to:
  /// **'Dentist or dental hygienist recommended'**
  String get dentistOrDentalHygienistRecommended;

  /// No description provided for @friendRecommended.
  ///
  /// In en, this message translates to:
  /// **'Friend recommended'**
  String get friendRecommended;

  /// No description provided for @dueToAdvertisement.
  ///
  /// In en, this message translates to:
  /// **'Due to advertisement'**
  String get dueToAdvertisement;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @iAgreeToThe.
  ///
  /// In en, this message translates to:
  /// **'I agree to the'**
  String get iAgreeToThe;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'terms and conditions'**
  String get termsAndConditions;

  /// No description provided for @iAgreeToReceiveEmails.
  ///
  /// In en, this message translates to:
  /// **'I agree to receive emails regarding exclusive offers and helpful information about Lumoral products.'**
  String get iAgreeToReceiveEmails;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @youAreLoggedInOnYourGoogleAccountEMail.
  ///
  /// In en, this message translates to:
  /// **'You are logged in on your Google account <email>.'**
  String get youAreLoggedInOnYourGoogleAccountEMail;

  /// No description provided for @whereCanIFindMyDeviceSerialNumber.
  ///
  /// In en, this message translates to:
  /// **'Where can I find my device serial number?'**
  String get whereCanIFindMyDeviceSerialNumber;

  /// No description provided for @yourSerialNumberIsWrittenOnTheCableOnTheOtherSideOfThePowerSwitch.
  ///
  /// In en, this message translates to:
  /// **'Your serial number is written on the cable, on the other side of the power switch.'**
  String get yourSerialNumberIsWrittenOnTheCableOnTheOtherSideOfThePowerSwitch;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetPassword;

  /// No description provided for @enterYourEMailAndWellSendYouALinkToRenewYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your e-mail, and we’ll send you a link to renew your password.'**
  String get enterYourEMailAndWellSendYouALinkToRenewYourPassword;

  /// No description provided for @yourEMail.
  ///
  /// In en, this message translates to:
  /// **'Your e-mail'**
  String get yourEMail;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @guidePageAllpages.
  ///
  /// In en, this message translates to:
  /// **'Guide'**
  String get guidePageAllpages;

  /// No description provided for @welcomeNowWellShowYouAround.
  ///
  /// In en, this message translates to:
  /// **'Welcome! Now, we\'ll show you around. You can tap anywhere to move to the next page.'**
  String get welcomeNowWellShowYouAround;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @fromTheBottomNavigationBar.
  ///
  /// In en, this message translates to:
  /// **'From the bottom navigation bar, you can access Home, Statistics, Profile, and Store for ordering Lumoral products.'**
  String get fromTheBottomNavigationBar;

  /// No description provided for @theTimerIconIsYourBestAlly.
  ///
  /// In en, this message translates to:
  /// **'The timer icon is your best ally. Tap the timer when you start a new Lumoral treatment. This is how you leave a mark in the calendar and increase your Streak!'**
  String get theTimerIconIsYourBestAlly;

  /// No description provided for @calendarOffersYouAQuickView.
  ///
  /// In en, this message translates to:
  /// **'Calendar offers you a quick view of your Lumoral treatments, both past and future.'**
  String get calendarOffersYouAQuickView;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @dentistsAndDentalHygienistsRecommend.
  ///
  /// In en, this message translates to:
  /// **'Dentists and dental hygienists recommend using the Lumoral device at least twice a week. Would you like to set up this generally recommended schedule? You can change it anytime.'**
  String get dentistsAndDentalHygienistsRecommend;

  /// No description provided for @setUpSchedule.
  ///
  /// In en, this message translates to:
  /// **'Set up schedule'**
  String get setUpSchedule;

  /// No description provided for @editSchedule.
  ///
  /// In en, this message translates to:
  /// **'Edit schedule'**
  String get editSchedule;

  /// No description provided for @dontWantToMissASessionEnableNotifications.
  ///
  /// In en, this message translates to:
  /// **'Don’t want to miss a session? Enable notifications.'**
  String get dontWantToMissASessionEnableNotifications;

  /// No description provided for @allowNotificationsBelow.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications below, and we’ll ping you when it’s time for a treatment. You can change the settings anytime.'**
  String get allowNotificationsBelow;

  /// No description provided for @enableNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable notifications'**
  String get enableNotifications;

  /// No description provided for @mySchedule.
  ///
  /// In en, this message translates to:
  /// **'My schedule'**
  String get mySchedule;

  /// No description provided for @daily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get daily;

  /// No description provided for @twoTimesAWeek.
  ///
  /// In en, this message translates to:
  /// **'Two times a week'**
  String get twoTimesAWeek;

  /// No description provided for @onceAWeek.
  ///
  /// In en, this message translates to:
  /// **'Once a week'**
  String get onceAWeek;

  /// No description provided for @mon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get mon;

  /// No description provided for @tue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get tue;

  /// No description provided for @wed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get wed;

  /// No description provided for @thu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get thu;

  /// No description provided for @fri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get fri;

  /// No description provided for @sat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get sat;

  /// No description provided for @sun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get sun;

  /// No description provided for @monday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get monday;

  /// No description provided for @tuesday.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get tuesday;

  /// No description provided for @wednesday.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get wednesday;

  /// No description provided for @thursday.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get thursday;

  /// No description provided for @friday.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get friday;

  /// No description provided for @saturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get saturday;

  /// No description provided for @sunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get sunday;

  /// No description provided for @howOftenShouldIUseLumoral.
  ///
  /// In en, this message translates to:
  /// **'How often should I use Lumoral?\n\nIf you don’t have any particular symptoms, twice a week will do. If you suffer from gingivitis or tartar, try using Lumoral daily for two weeks.'**
  String get howOftenShouldIUseLumoral;

  /// No description provided for @hiFirstname.
  ///
  /// In en, this message translates to:
  /// **'Hi, {name}!'**
  String hiFirstname(Object name);

  /// No description provided for @january.
  ///
  /// In en, this message translates to:
  /// **'January'**
  String get january;

  /// No description provided for @february.
  ///
  /// In en, this message translates to:
  /// **'February'**
  String get february;

  /// No description provided for @march.
  ///
  /// In en, this message translates to:
  /// **'March'**
  String get march;

  /// No description provided for @april.
  ///
  /// In en, this message translates to:
  /// **'April'**
  String get april;

  /// No description provided for @may.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get may;

  /// No description provided for @june.
  ///
  /// In en, this message translates to:
  /// **'June'**
  String get june;

  /// No description provided for @july.
  ///
  /// In en, this message translates to:
  /// **'July'**
  String get july;

  /// No description provided for @august.
  ///
  /// In en, this message translates to:
  /// **'August'**
  String get august;

  /// No description provided for @september.
  ///
  /// In en, this message translates to:
  /// **'September'**
  String get september;

  /// No description provided for @october.
  ///
  /// In en, this message translates to:
  /// **'October'**
  String get october;

  /// No description provided for @november.
  ///
  /// In en, this message translates to:
  /// **'November'**
  String get november;

  /// No description provided for @december.
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get december;

  /// No description provided for @showStatistics.
  ///
  /// In en, this message translates to:
  /// **'Show statistics'**
  String get showStatistics;

  /// No description provided for @areYourLumorinseTabletsRunningOut.
  ///
  /// In en, this message translates to:
  /// **'Are your Lumorinse tablets running out?'**
  String get areYourLumorinseTabletsRunningOut;

  /// No description provided for @goToStore.
  ///
  /// In en, this message translates to:
  /// **'Go to store'**
  String get goToStore;

  /// No description provided for @pcs10.
  ///
  /// In en, this message translates to:
  /// **'10 pcs'**
  String get pcs10;

  /// No description provided for @yourNextOrderWillBeShippedBetweenDateNumberDateNumberMonthName.
  ///
  /// In en, this message translates to:
  /// **'Your next order will be shipped between <Date number> – <Date number> <Month name>.'**
  String get yourNextOrderWillBeShippedBetweenDateNumberDateNumberMonthName;

  /// No description provided for @showSubscription.
  ///
  /// In en, this message translates to:
  /// **'Show subscription'**
  String get showSubscription;

  /// No description provided for @pcs30.
  ///
  /// In en, this message translates to:
  /// **'30 pcs'**
  String get pcs30;

  /// No description provided for @instructions.
  ///
  /// In en, this message translates to:
  /// **'Instructions'**
  String get instructions;

  /// No description provided for @dissolveALumorinseTablet.
  ///
  /// In en, this message translates to:
  /// **'Dissolve a Lumorinse tablet in a measuring cup filled with water.'**
  String get dissolveALumorinseTablet;

  /// No description provided for @putTheLumoralDeviceComfortablyInPlace.
  ///
  /// In en, this message translates to:
  /// **'Put the Lumoral device comfortably in place.'**
  String get putTheLumoralDeviceComfortablyInPlace;

  /// No description provided for @pressTheButtonOnTheCableAndStartTheTimer.
  ///
  /// In en, this message translates to:
  /// **'Press the button on the cable and start the timer.'**
  String get pressTheButtonOnTheCableAndStartTheTimer;

  /// No description provided for @keepTheDeviceInYourMouth.
  ///
  /// In en, this message translates to:
  /// **'Keep the device in your mouth for 10 minutes. In the end, it shuts off automatically.'**
  String get keepTheDeviceInYourMouth;

  /// No description provided for @washYourTeethThoroughly.
  ///
  /// In en, this message translates to:
  /// **'Wash your teeth thoroughly.'**
  String get washYourTeethThoroughly;

  /// No description provided for @rinseTheDeviceWithWater.
  ///
  /// In en, this message translates to:
  /// **'Rinse the device with water. You can use dishwashing liquid, too.'**
  String get rinseTheDeviceWithWater;

  /// No description provided for @howDoIUseTheLumorinseTablets.
  ///
  /// In en, this message translates to:
  /// **'How do I use the Lumorinse tablets?'**
  String get howDoIUseTheLumorinseTablets;

  /// No description provided for @firstDissolveOneLumorinseTablet.
  ///
  /// In en, this message translates to:
  /// **'First, dissolve one Lumorinse tablet in a measuring cup filled with water. Rinse your mouth with the liquid for 60 seconds. Finally, spit the liquid out.\n\nNext, let the Lumoral do the trick. After 10 minutes of Lumoral treatment, brush your teeth – and you’re all done.'**
  String get firstDissolveOneLumorinseTablet;

  /// No description provided for @canIRinseMyMouth.
  ///
  /// In en, this message translates to:
  /// **'Can I rinse my mouth with water after using Lumorinse liquid?'**
  String get canIRinseMyMouth;

  /// No description provided for @doNotRinseYourMouth.
  ///
  /// In en, this message translates to:
  /// **'Do not rinse your mouth immediately after swishing with Lumorinse. Otherwise, the treatment won’t succeed.'**
  String get doNotRinseYourMouth;

  /// No description provided for @howDoIUseTheLumoralDevice.
  ///
  /// In en, this message translates to:
  /// **'How do I use the Lumoral device?'**
  String get howDoIUseTheLumoralDevice;

  /// No description provided for @firstAttachTheMouthpiecesCable.
  ///
  /// In en, this message translates to:
  /// **'First, attach the mouthpiece’s cable to the power supply. Ensure that the power supply is switched off.\n\nThen, put the device comfortably in your mouth. Do not bite or press the mouthpiece with your teeth, as this can damage the surface, interfering with the LED lights and shortening the device\'s lifespan.\n\nWhen you’re ready, press the button on the cable and start the timer in the app.'**
  String get firstAttachTheMouthpiecesCable;

  /// No description provided for @noteDoNotPressTheButtonOnThePowerSupply.
  ///
  /// In en, this message translates to:
  /// **'Note: Do not press the button on the power supply before use. Otherwise, the power supply will measure its charge for 30 seconds instead of transferring power to the mouthpiece. In such a case, wait for the power supply to turn off and reattach the cable. Finally, turn the mouthpiece on by using the button on the cable.'**
  String get noteDoNotPressTheButtonOnThePowerSupply;

  /// No description provided for @keepTheDeviceInYourMouthFor10Minutes.
  ///
  /// In en, this message translates to:
  /// **'Keep the device in your mouth for 10 minutes. In the end, it shuts off automatically. After the treatment, wash your teeth thoroughly.\n\nLastly, rinse the device with water. You can use dishwashing liquid, too.'**
  String get keepTheDeviceInYourMouthFor10Minutes;

  /// No description provided for @noteDoNotPlugTheMouthpieceIntoThePowerSupplyWhileNotInUse.
  ///
  /// In en, this message translates to:
  /// **'Note: Do not plug the mouthpiece into the power supply while not in use.'**
  String get noteDoNotPlugTheMouthpieceIntoThePowerSupplyWhileNotInUse;

  /// No description provided for @whatShouldIDoAfterUsingTheDevice.
  ///
  /// In en, this message translates to:
  /// **'What should I do after using the device?'**
  String get whatShouldIDoAfterUsingTheDevice;

  /// No description provided for @afterTheTreatmentBrushYourTeethThoroughly.
  ///
  /// In en, this message translates to:
  /// **'After the treatment, brush your teeth thoroughly with toothpaste and clean the spaces between your teeth.\n\nClean your tongue with a brush or tongue scraper and rinse any residual dye with water. If you have green residue stuck to your gums, don\'t worry – the color is water-soluble and will dissolve soon.\n\nFinally, rinse the mouthpiece with water. You can use dishwashing liquid, too. However, do not wash or dip the cable button in the water. Splashing water is not a problem.\n\nLeave the mouthpiece to air dry.'**
  String get afterTheTreatmentBrushYourTeethThoroughly;

  /// No description provided for @canIWashTheDevice.
  ///
  /// In en, this message translates to:
  /// **'Can I wash the device?'**
  String get canIWashTheDevice;

  /// No description provided for @yesYouCanRinseTheMouthpieceWithWater.
  ///
  /// In en, this message translates to:
  /// **'Yes, you can rinse the mouthpiece with water and  use dishwashing liquid, too. However, do not wash or dip the cable button in the water. Splashing water is not a problem.'**
  String get yesYouCanRinseTheMouthpieceWithWater;

  /// No description provided for @frequentlyAskedQuestions.
  ///
  /// In en, this message translates to:
  /// **'Frequently asked questions'**
  String get frequentlyAskedQuestions;

  /// No description provided for @rescheduleATreatment.
  ///
  /// In en, this message translates to:
  /// **'Reschedule a treatment'**
  String get rescheduleATreatment;

  /// No description provided for @changeOfPlans.
  ///
  /// In en, this message translates to:
  /// **'Change of plans? Select another day for a session.'**
  String get changeOfPlans;

  /// No description provided for @timeOfDay.
  ///
  /// In en, this message translates to:
  /// **'Time of day'**
  String get timeOfDay;

  /// No description provided for @confirmRescheduling.
  ///
  /// In en, this message translates to:
  /// **'Reschedule'**
  String get confirmRescheduling;

  /// No description provided for @useTime.
  ///
  /// In en, this message translates to:
  /// **'Use time'**
  String get useTime;

  /// No description provided for @startTime.
  ///
  /// In en, this message translates to:
  /// **'Start time'**
  String get startTime;

  /// No description provided for @treatmentDone.
  ///
  /// In en, this message translates to:
  /// **'Treatment done'**
  String get treatmentDone;

  /// No description provided for @markAsDone.
  ///
  /// In en, this message translates to:
  /// **'Mark as done'**
  String get markAsDone;

  /// No description provided for @howCleanAreYourTeeth.
  ///
  /// In en, this message translates to:
  /// **'How clean are your teeth?'**
  String get howCleanAreYourTeeth;

  /// No description provided for @howFreshIsYourMouth.
  ///
  /// In en, this message translates to:
  /// **'How fresh is your mouth?'**
  String get howFreshIsYourMouth;

  /// No description provided for @howGoodDoYouFeelInGeneral.
  ///
  /// In en, this message translates to:
  /// **'How good do you feel in general?'**
  String get howGoodDoYouFeelInGeneral;

  /// No description provided for @iHaveGumBleeding.
  ///
  /// In en, this message translates to:
  /// **'I have gum bleeding'**
  String get iHaveGumBleeding;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @youHaveALumoralDeviceWithBluetooth.
  ///
  /// In en, this message translates to:
  /// **'You have a Lumoral device with Bluetooth? Connect it now.'**
  String get youHaveALumoralDeviceWithBluetooth;

  /// No description provided for @withABluetoothConnectionYouCanSync.
  ///
  /// In en, this message translates to:
  /// **'With a Bluetooth connection, you can sync your treatment activities with the app. It’s simple – check that the Bluetooth connection is on in your phone’s Settings and allow connecting. You can change the settings later if needed.'**
  String get withABluetoothConnectionYouCanSync;

  /// No description provided for @connected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connected;

  /// No description provided for @nowTheAppStaysInSyncWithYourDevice.
  ///
  /// In en, this message translates to:
  /// **'Now, the app stays in sync with your device.'**
  String get nowTheAppStaysInSyncWithYourDevice;

  /// No description provided for @beginYourJourneyToABetterOralHealth.
  ///
  /// In en, this message translates to:
  /// **'Begin your journey to a better oral health!'**
  String get beginYourJourneyToABetterOralHealth;

  /// No description provided for @wellHelpYouToStartYourFirstTreatment.
  ///
  /// In en, this message translates to:
  /// **'We’ll help you to start your first treatment. First, dissolve the Lumorinse tablet into the water.'**
  String get wellHelpYouToStartYourFirstTreatment;

  /// No description provided for @rinseYourMouth.
  ///
  /// In en, this message translates to:
  /// **'Rinse your mouth for 60 seconds with the liquid. Then, spit it out.'**
  String get rinseYourMouth;

  /// No description provided for @why.
  ///
  /// In en, this message translates to:
  /// **'Why?'**
  String get why;

  /// No description provided for @startTimer.
  ///
  /// In en, this message translates to:
  /// **'Start timer'**
  String get startTimer;

  /// No description provided for @theLightSensitiveLiquidSticksToThePlaque.
  ///
  /// In en, this message translates to:
  /// **'The light-sensitive liquid sticks to the plaque, targeting the antibacterial effect correctly and leaving the rest of the oral flora unharmed.'**
  String get theLightSensitiveLiquidSticksToThePlaque;

  /// No description provided for @goodYoureGettingThereJustKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Good, you’re getting there!\nJust keep going.'**
  String get goodYoureGettingThereJustKeepGoing;

  /// No description provided for @greatJob.
  ///
  /// In en, this message translates to:
  /// **'Great job!'**
  String get greatJob;

  /// No description provided for @youCanNowSpitTheLiquidOut.
  ///
  /// In en, this message translates to:
  /// **'You can now spit the liquid out.\nDo not rinse your mouth with water.'**
  String get youCanNowSpitTheLiquidOut;

  /// No description provided for @nowLetTheLumoralDoTheTrick.
  ///
  /// In en, this message translates to:
  /// **'Now, let the Lumoral do the trick. Put the mouthpiece comfortably in place.\n\nPlease note that the device will get warm, possibly even hot, during the first use. It\'s completely normal. The warmth enhances cleansing, so it\'s nothing to worry about.'**
  String get nowLetTheLumoralDoTheTrick;

  /// No description provided for @readyPressThePowerButtonOnTheCable.
  ///
  /// In en, this message translates to:
  /// **'Ready? Press the power button on the cable. Then, start the timer.\n\nMeanwhile, you can move normally, carry out your daily chores, or do absolutely nothing!'**
  String get readyPressThePowerButtonOnTheCable;

  /// No description provided for @theDeviceHeatsUpDuringTheUse.
  ///
  /// In en, this message translates to:
  /// **'The device heats up during the use?\nNo worries, it’s normal. If you like, you can rinse it with cool water and then continue.'**
  String get theDeviceHeatsUpDuringTheUse;

  /// No description provided for @typicallyTheDevicesTemperatureDecreasesAfterTheFirstUse.
  ///
  /// In en, this message translates to:
  /// **'When using the device regularly, the warm feeling decreases, as the bacteria in your teeth diminishes. If you find the device uncomfortably hot, it\'s perfectly fine to take a 30-second break and then continue. Alternatively, you can finish the session after 5 minutes and gradually extend it to the full 10 minutes in subsequent sessions. What is essential is tocontinue regular use!'**
  String get typicallyTheDevicesTemperatureDecreasesAfterTheFirstUse;

  /// No description provided for @endTreatmentNow.
  ///
  /// In en, this message translates to:
  /// **'End treatment now'**
  String get endTreatmentNow;

  /// No description provided for @tapAgainToEndTreatmentNow.
  ///
  /// In en, this message translates to:
  /// **'Tap again to end treatment now'**
  String get tapAgainToEndTreatmentNow;

  /// No description provided for @isYourMouthProducingALotOfSaliva.
  ///
  /// In en, this message translates to:
  /// **'Is your mouth producing a lot of saliva? It’s nothing to worry about. If you like, you can spit it out and then continue.'**
  String get isYourMouthProducingALotOfSaliva;

  /// No description provided for @creatingANewRoutineTakesSomeTime.
  ///
  /// In en, this message translates to:
  /// **'Creating a new routine takes some time. When you stick to using Lumoral for at least a few weeks, you’ll end up with a lasting habit.'**
  String get creatingANewRoutineTakesSomeTime;

  /// No description provided for @dontWantToMissASession.
  ///
  /// In en, this message translates to:
  /// **'Don’t want to miss a session? Set up a schedule for regular use.'**
  String get dontWantToMissASession;

  /// No description provided for @wellDoneNowBrushYourTeeth.
  ///
  /// In en, this message translates to:
  /// **'Well done! Now, brush your teeth thoroughly, and you’re all set.'**
  String get wellDoneNowBrushYourTeeth;

  /// No description provided for @excellentIfYouLikeYouCanCheckYourOralHealthActivitiesOnTheStatisticsPage.
  ///
  /// In en, this message translates to:
  /// **'Excellent! If you like, you can check your oral health activities on the'**
  String
      get excellentIfYouLikeYouCanCheckYourOralHealthActivitiesOnTheStatisticsPage;

  /// No description provided for @statisticsPage.
  ///
  /// In en, this message translates to:
  /// **'Statistics page'**
  String get statisticsPage;

  /// No description provided for @treatmentsThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Treatments this month'**
  String get treatmentsThisMonth;

  /// No description provided for @treatmentsThisYear.
  ///
  /// In en, this message translates to:
  /// **'Treatments this year'**
  String get treatmentsThisYear;

  /// No description provided for @whatAPity.
  ///
  /// In en, this message translates to:
  /// **'What a pity! The 10-minute treatment wasn’t completed. Try a longer session next time!'**
  String get whatAPity;

  /// No description provided for @wayToGoSoonYoullBeReadyToUseLumoralDevice.
  ///
  /// In en, this message translates to:
  /// **'Way to go! Soon, you’ll be ready to use Lumoral device.'**
  String get wayToGoSoonYoullBeReadyToUseLumoralDevice;

  /// No description provided for @towardsZeroPlaque.
  ///
  /// In en, this message translates to:
  /// **'Towards zero plaque! Oral health affects your overall health.'**
  String get towardsZeroPlaque;

  /// No description provided for @almostThere.
  ///
  /// In en, this message translates to:
  /// **'Almost there! The feeling in your mouth will be great after the treatment.'**
  String get almostThere;

  /// No description provided for @youreHalfwayAlready.
  ///
  /// In en, this message translates to:
  /// **'You’re halfway already, keep going!'**
  String get youreHalfwayAlready;

  /// No description provided for @creatingANewRoutineTypicallyTakesAFewWeeks.
  ///
  /// In en, this message translates to:
  /// **'Creating a new routine typically takes a few weeks. You’re on the right path!'**
  String get creatingANewRoutineTypicallyTakesAFewWeeks;

  /// No description provided for @myStatistics.
  ///
  /// In en, this message translates to:
  /// **'My statistics'**
  String get myStatistics;

  /// No description provided for @myOralHealthEvolution.
  ///
  /// In en, this message translates to:
  /// **'My oral health evolution'**
  String get myOralHealthEvolution;

  /// No description provided for @myLumoralUseInTheLast8Weeks.
  ///
  /// In en, this message translates to:
  /// **'My Lumoral use in the last 8 weeks'**
  String get myLumoralUseInTheLast8Weeks;

  /// No description provided for @wk.
  ///
  /// In en, this message translates to:
  /// **'wk'**
  String get wk;

  /// No description provided for @streak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get streak;

  /// No description provided for @weeks.
  ///
  /// In en, this message translates to:
  /// **'Weeks'**
  String get weeks;

  /// No description provided for @atLeast2TreatmentsAWeek.
  ///
  /// In en, this message translates to:
  /// **'At least 2 treatments a week'**
  String get atLeast2TreatmentsAWeek;

  /// No description provided for @statistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statistics;

  /// No description provided for @last12Months.
  ///
  /// In en, this message translates to:
  /// **'Last 12 months'**
  String get last12Months;

  /// No description provided for @last30Days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get last30Days;

  /// No description provided for @inTotal.
  ///
  /// In en, this message translates to:
  /// **'In total'**
  String get inTotal;

  /// No description provided for @areYouIntoNumbersAndCharts.
  ///
  /// In en, this message translates to:
  /// **'Are you into numbers and charts? After a few treatment sessions, you can dive into your Lumoral statistics.\n\nThe more you use Lumoral, the more detailed statistics you get!'**
  String get areYouIntoNumbersAndCharts;

  /// No description provided for @changeStore.
  ///
  /// In en, this message translates to:
  /// **'Change store'**
  String get changeStore;

  /// No description provided for @sorryOurInAppStoreIsNotYetAvailableInYourRegion.
  ///
  /// In en, this message translates to:
  /// **'Sorry! Our in-app store is not yet available in your region.'**
  String get sorryOurInAppStoreIsNotYetAvailableInYourRegion;

  /// No description provided for @thisStoreIsCurrentlyOpenIn.
  ///
  /// In en, this message translates to:
  /// **'This store is currently open in Finland and Sweden. You can order Lumoral products to other countries from our website.'**
  String get thisStoreIsCurrentlyOpenIn;

  /// No description provided for @goToLumoralcom.
  ///
  /// In en, this message translates to:
  /// **'Go to Lumoral.com'**
  String get goToLumoralcom;

  /// No description provided for @yourSubscription.
  ///
  /// In en, this message translates to:
  /// **'Your subscription'**
  String get yourSubscription;

  /// No description provided for @tabletsDeliveredEveryMonth30.
  ///
  /// In en, this message translates to:
  /// **'30 tablets, delivered every month'**
  String get tabletsDeliveredEveryMonth30;

  /// No description provided for @tabletsDeliveredEvery3Months30.
  ///
  /// In en, this message translates to:
  /// **'30 tablets, delivered every 3 months'**
  String get tabletsDeliveredEvery3Months30;

  /// No description provided for @tabletsDeliveredEvery6Months30.
  ///
  /// In en, this message translates to:
  /// **'30 tablets, delivered every 6 months'**
  String get tabletsDeliveredEvery6Months30;

  /// No description provided for @lumorinseSubscription.
  ///
  /// In en, this message translates to:
  /// **'Lumorinse subscription'**
  String get lumorinseSubscription;

  /// No description provided for @lumoralProducts.
  ///
  /// In en, this message translates to:
  /// **'Lumoral products'**
  String get lumoralProducts;

  /// No description provided for @finland.
  ///
  /// In en, this message translates to:
  /// **'Finland'**
  String get finland;

  /// No description provided for @sweden.
  ///
  /// In en, this message translates to:
  /// **'Sweden'**
  String get sweden;

  /// No description provided for @otherCountry.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get otherCountry;

  /// No description provided for @chooseYourDeliveryFrequency.
  ///
  /// In en, this message translates to:
  /// **'Choose your delivery frequency'**
  String get chooseYourDeliveryFrequency;

  /// No description provided for @deliveryEveryMonth.
  ///
  /// In en, this message translates to:
  /// **'Delivery every month'**
  String get deliveryEveryMonth;

  /// No description provided for @iUseLumoralDaily.
  ///
  /// In en, this message translates to:
  /// **'I use Lumoral daily'**
  String get iUseLumoralDaily;

  /// No description provided for @deliveryEvery3Months.
  ///
  /// In en, this message translates to:
  /// **'Delivery every 3 months'**
  String get deliveryEvery3Months;

  /// No description provided for @iUseLumoralTwiceAWeek.
  ///
  /// In en, this message translates to:
  /// **'I use Lumoral twice a week'**
  String get iUseLumoralTwiceAWeek;

  /// No description provided for @deliveryEvery6Months.
  ///
  /// In en, this message translates to:
  /// **'Delivery every 6 months'**
  String get deliveryEvery6Months;

  /// No description provided for @iUseLumoralOnceAWeek.
  ///
  /// In en, this message translates to:
  /// **'I use Lumoral once a week'**
  String get iUseLumoralOnceAWeek;

  /// No description provided for @subscribe.
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get subscribe;

  /// No description provided for @youAlreadyHaveASubscription.
  ///
  /// In en, this message translates to:
  /// **'You already have a subscription'**
  String get youAlreadyHaveASubscription;

  /// No description provided for @areYouSureYouWantToMakeAnotherSubscription.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to make another subscription? If so, you’ll have multiple subscriptions that you can control individually.'**
  String get areYouSureYouWantToMakeAnotherSubscription;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @actionContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get actionContinue;

  /// No description provided for @myCart.
  ///
  /// In en, this message translates to:
  /// **'My cart'**
  String get myCart;

  /// No description provided for @yourCartIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty.'**
  String get yourCartIsEmpty;

  /// No description provided for @ourRecommendations.
  ///
  /// In en, this message translates to:
  /// **'Our recommendations'**
  String get ourRecommendations;

  /// No description provided for @deliveryAndPaymentInfo.
  ///
  /// In en, this message translates to:
  /// **'Delivery and payment info'**
  String get deliveryAndPaymentInfo;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @goToCheckout.
  ///
  /// In en, this message translates to:
  /// **'Go to checkout'**
  String get goToCheckout;

  /// No description provided for @discountCode.
  ///
  /// In en, this message translates to:
  /// **'Discount code'**
  String get discountCode;

  /// No description provided for @confirmOrder.
  ///
  /// In en, this message translates to:
  /// **'Confirm order'**
  String get confirmOrder;

  /// No description provided for @goodChoiceYourOrderIsNowConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Good choice! Your order is now confirmed.'**
  String get goodChoiceYourOrderIsNowConfirmed;

  /// No description provided for @somethingWentWrongPleaseCheck.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please check your payment details and try again.'**
  String get somethingWentWrongPleaseCheck;

  /// No description provided for @deliveryInfo.
  ///
  /// In en, this message translates to:
  /// **'Delivery info'**
  String get deliveryInfo;

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get myProfile;

  /// No description provided for @mySubscription.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No subscriptions} =1{My subscription} other{My subscriptions}}'**
  String mySubscription(num count);

  /// No description provided for @getSubscriptionNow.
  ///
  /// In en, this message translates to:
  /// **'Get subscription now'**
  String get getSubscriptionNow;

  /// No description provided for @personalInfo.
  ///
  /// In en, this message translates to:
  /// **'Personal info'**
  String get personalInfo;

  /// No description provided for @lumoralScore.
  ///
  /// In en, this message translates to:
  /// **'Lumoral score'**
  String get lumoralScore;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @myDevice.
  ///
  /// In en, this message translates to:
  /// **'My device'**
  String get myDevice;

  /// No description provided for @companyName.
  ///
  /// In en, this message translates to:
  /// **'Koite Health Oy'**
  String get companyName;

  /// No description provided for @companyAddress.
  ///
  /// In en, this message translates to:
  /// **'Karaportti 5'**
  String get companyAddress;

  /// No description provided for @companyPostalCode.
  ///
  /// In en, this message translates to:
  /// **'02610 Espoo'**
  String get companyPostalCode;

  /// No description provided for @customerService.
  ///
  /// In en, this message translates to:
  /// **'Customer service'**
  String get customerService;

  /// No description provided for @customerServicePhone.
  ///
  /// In en, this message translates to:
  /// **'+358 50 306 5452'**
  String get customerServicePhone;

  /// No description provided for @customerServiceEmail.
  ///
  /// In en, this message translates to:
  /// **'info@koitehealth.com'**
  String get customerServiceEmail;

  /// No description provided for @forProfessionals.
  ///
  /// In en, this message translates to:
  /// **'For professionals'**
  String get forProfessionals;

  /// No description provided for @areYouSureYouWantToLogOut.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get areYouSureYouWantToLogOut;

  /// No description provided for @stayLoggedIn.
  ///
  /// In en, this message translates to:
  /// **'Stay logged in'**
  String get stayLoggedIn;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @nextDeliveryWillBeShipped.
  ///
  /// In en, this message translates to:
  /// **'Next delivery will be shipped to'**
  String get nextDeliveryWillBeShipped;

  /// No description provided for @toChangeTheDeliveryAddress.
  ///
  /// In en, this message translates to:
  /// **'To change the delivery address, cancel your current subscription and make a new one in the store.'**
  String get toChangeTheDeliveryAddress;

  /// No description provided for @yourPlan.
  ///
  /// In en, this message translates to:
  /// **'Your plan'**
  String get yourPlan;

  /// No description provided for @changeYourDeliveryFrequency.
  ///
  /// In en, this message translates to:
  /// **'Change your delivery frequency'**
  String get changeYourDeliveryFrequency;

  /// No description provided for @pauseSubscription.
  ///
  /// In en, this message translates to:
  /// **'Pause subscription'**
  String get pauseSubscription;

  /// No description provided for @cancelSubscription.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No subscription to cancel} =1{Cancel subscription} other{Cancel all subscriptions}}'**
  String cancelSubscription(num count);

  /// No description provided for @youAreAboutToChangeYourLumorinseDeliveryFrequency.
  ///
  /// In en, this message translates to:
  /// **'You are about to change your Lumorinse delivery frequency'**
  String get youAreAboutToChangeYourLumorinseDeliveryFrequency;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @areYouSureYouWantToCancelYourSubscription.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel your subscription?'**
  String get areYouSureYouWantToCancelYourSubscription;

  /// No description provided for @byCancellingYourSubscription.
  ///
  /// In en, this message translates to:
  /// **'By cancelling your subscription you will no longer receive Lumorinse tablets regularly. If you like, you can just Pause subscription or Change delivery frequency.'**
  String get byCancellingYourSubscription;

  /// No description provided for @keepSubscription.
  ///
  /// In en, this message translates to:
  /// **'Keep subscription'**
  String get keepSubscription;

  /// No description provided for @subscriptionPausedYouCanRestartItAnytime.
  ///
  /// In en, this message translates to:
  /// **'Subscription paused. You can restart it anytime.'**
  String get subscriptionPausedYouCanRestartItAnytime;

  /// No description provided for @subscriptionIs.
  ///
  /// In en, this message translates to:
  /// **'Subscription is'**
  String get subscriptionIs;

  /// No description provided for @paused.
  ///
  /// In en, this message translates to:
  /// **'paused'**
  String get paused;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'active'**
  String get active;

  /// No description provided for @restartSubscription.
  ///
  /// In en, this message translates to:
  /// **'Restart subscription'**
  String get restartSubscription;

  /// No description provided for @personalDetails.
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get personalDetails;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePassword;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @personalDetailsHaveBeenSaved.
  ///
  /// In en, this message translates to:
  /// **'Personal details have been saved'**
  String get personalDetailsHaveBeenSaved;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get changeLanguage;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @finnish.
  ///
  /// In en, this message translates to:
  /// **'Finnish'**
  String get finnish;

  /// No description provided for @swedish.
  ///
  /// In en, this message translates to:
  /// **'Swedish'**
  String get swedish;

  /// No description provided for @termsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get termsOfUse;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get deleteAccount;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @turnOffAllNotificationsFromYourPhoneSettings.
  ///
  /// In en, this message translates to:
  /// **'You can switch Lumoral notifications on and off from your phone\'s notifications'**
  String get turnOffAllNotificationsFromYourPhoneSettings;

  /// No description provided for @goToSettings.
  ///
  /// In en, this message translates to:
  /// **'Go to settings'**
  String get goToSettings;

  /// No description provided for @deviceInfo.
  ///
  /// In en, this message translates to:
  /// **'Device info'**
  String get deviceInfo;

  /// No description provided for @connectToDevice.
  ///
  /// In en, this message translates to:
  /// **'Connect to device'**
  String get connectToDevice;

  /// No description provided for @lastUsed.
  ///
  /// In en, this message translates to:
  /// **'Last used'**
  String get lastUsed;

  /// No description provided for @timeUsed.
  ///
  /// In en, this message translates to:
  /// **'Time used'**
  String get timeUsed;

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get minutes;

  /// No description provided for @buyANewDevice.
  ///
  /// In en, this message translates to:
  /// **'Buy a new device'**
  String get buyANewDevice;

  /// No description provided for @deletingYourAccountWillDoTheFollowing.
  ///
  /// In en, this message translates to:
  /// **'Deleting your account will do the following'**
  String get deletingYourAccountWillDoTheFollowing;

  /// No description provided for @whyAreYouDeletingYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Why are you deleting your account?'**
  String get whyAreYouDeletingYourAccount;

  /// No description provided for @myScheduleDidNotSupportTheUse.
  ///
  /// In en, this message translates to:
  /// **'My schedule did not support the use and I did therefore not use it regularly.'**
  String get myScheduleDidNotSupportTheUse;

  /// No description provided for @iFoundTheDeviceUncomfortable.
  ///
  /// In en, this message translates to:
  /// **'I found the device uncomfortable due to size or heat.'**
  String get iFoundTheDeviceUncomfortable;

  /// No description provided for @iFoundAnotherSolution.
  ///
  /// In en, this message translates to:
  /// **'I found another solution.'**
  String get iFoundAnotherSolution;

  /// No description provided for @tellUsMore.
  ///
  /// In en, this message translates to:
  /// **'Tell us more'**
  String get tellUsMore;

  /// No description provided for @otherReasons.
  ///
  /// In en, this message translates to:
  /// **'Other reasons'**
  String get otherReasons;

  /// No description provided for @errorCreatingSchedule.
  ///
  /// In en, this message translates to:
  /// **'Error creating schedule'**
  String get errorCreatingSchedule;

  /// No description provided for @errorLoadingTreatments.
  ///
  /// In en, this message translates to:
  /// **'Error loading treatments'**
  String get errorLoadingTreatments;

  /// No description provided for @errorReschedulingTreatment.
  ///
  /// In en, this message translates to:
  /// **'Error rescheduling treatment'**
  String get errorReschedulingTreatment;

  /// No description provided for @errorSettingUpSchedule.
  ///
  /// In en, this message translates to:
  /// **'Error setting up the schedule'**
  String get errorSettingUpSchedule;

  /// No description provided for @errorInputtingTreatment.
  ///
  /// In en, this message translates to:
  /// **'Error inputting treatment'**
  String get errorInputtingTreatment;

  /// No description provided for @errorCreatingAccount.
  ///
  /// In en, this message translates to:
  /// **'Error creating account'**
  String get errorCreatingAccount;

  /// No description provided for @errorAccountDisabled.
  ///
  /// In en, this message translates to:
  /// **'This account has been disabled'**
  String get errorAccountDisabled;

  /// No description provided for @errorInvalidPassword.
  ///
  /// In en, this message translates to:
  /// **'The password is invalid'**
  String get errorInvalidPassword;

  /// No description provided for @errorNoAccountForEmail.
  ///
  /// In en, this message translates to:
  /// **'There is no user record corresponding to this email address, create an account before logging in'**
  String get errorNoAccountForEmail;

  /// No description provided for @errorLoggingIn.
  ///
  /// In en, this message translates to:
  /// **'Error logging in'**
  String get errorLoggingIn;

  /// No description provided for @errorDeletingAccount.
  ///
  /// In en, this message translates to:
  /// **'Error deleting account'**
  String get errorDeletingAccount;

  /// No description provided for @errorPausingSubscription.
  ///
  /// In en, this message translates to:
  /// **'Error pausing subscription'**
  String get errorPausingSubscription;

  /// No description provided for @errorCancellingSubscription.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No subscription to cancel} =1{Error cancelling subscription} other{Error cancelling subscriptions}}'**
  String errorCancellingSubscription(num count);

  /// No description provided for @errorResumingSubscription.
  ///
  /// In en, this message translates to:
  /// **'Error resuming subscription'**
  String get errorResumingSubscription;

  /// No description provided for @errorChangingRenewalDate.
  ///
  /// In en, this message translates to:
  /// **'Error changing renewal date'**
  String get errorChangingRenewalDate;

  /// No description provided for @errorGettingAccount.
  ///
  /// In en, this message translates to:
  /// **'Error getting account'**
  String get errorGettingAccount;

  /// No description provided for @errorChangingPassword.
  ///
  /// In en, this message translates to:
  /// **'Error changing password'**
  String get errorChangingPassword;

  /// No description provided for @errorLoadingStatistics.
  ///
  /// In en, this message translates to:
  /// **'Error loading statistics'**
  String get errorLoadingStatistics;

  /// No description provided for @errorChangingItemQuantity.
  ///
  /// In en, this message translates to:
  /// **'Error changing item quantity'**
  String get errorChangingItemQuantity;

  /// No description provided for @errorRemovingItemFromCart.
  ///
  /// In en, this message translates to:
  /// **'Error removing item from cart'**
  String get errorRemovingItemFromCart;

  /// No description provided for @errorAddingItemToCart.
  ///
  /// In en, this message translates to:
  /// **'Error adding item to cart'**
  String get errorAddingItemToCart;

  /// No description provided for @errorFetchingSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Error fetching subscriptions'**
  String get errorFetchingSubscriptions;

  /// No description provided for @fieldRequired.
  ///
  /// In en, this message translates to:
  /// **'{fieldName} is a required field'**
  String fieldRequired(Object fieldName);

  /// No description provided for @fieldTooShort.
  ///
  /// In en, this message translates to:
  /// **'{fieldName} is too short (min {minLength} characters)'**
  String fieldTooShort(Object fieldName, Object minLength);

  /// No description provided for @fieldBadlyFormatted.
  ///
  /// In en, this message translates to:
  /// **'{fieldName} is badly formatted'**
  String fieldBadlyFormatted(Object fieldName);

  /// No description provided for @mustAgreeTaC.
  ///
  /// In en, this message translates to:
  /// **'You have to agree to the terms and conditions to use the app'**
  String get mustAgreeTaC;

  /// No description provided for @deliveryInfoUpdate.
  ///
  /// In en, this message translates to:
  /// **'Tracking information will be updated when the delivery is ready for shipping.'**
  String get deliveryInfoUpdate;

  /// No description provided for @trackShipment.
  ///
  /// In en, this message translates to:
  /// **'Track shipment'**
  String get trackShipment;

  /// No description provided for @changeTheRenewalDate.
  ///
  /// In en, this message translates to:
  /// **'I want to change the renewal date'**
  String get changeTheRenewalDate;

  /// No description provided for @noProductFound.
  ///
  /// In en, this message translates to:
  /// **'No product found'**
  String get noProductFound;

  /// No description provided for @seeAllSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'See all subscriptions'**
  String get seeAllSubscriptions;

  /// No description provided for @subscribeNow.
  ///
  /// In en, this message translates to:
  /// **'Subscribe now'**
  String get subscribeNow;

  /// No description provided for @createSchedule.
  ///
  /// In en, this message translates to:
  /// **'Create schedule'**
  String get createSchedule;

  /// No description provided for @myStats.
  ///
  /// In en, this message translates to:
  /// **'My stats'**
  String get myStats;

  /// No description provided for @reschedule.
  ///
  /// In en, this message translates to:
  /// **'Reschedule'**
  String get reschedule;

  /// No description provided for @oralHealthEvolution.
  ///
  /// In en, this message translates to:
  /// **'View your oral health evolution'**
  String get oralHealthEvolution;

  /// No description provided for @scheduleForDailyUse.
  ///
  /// In en, this message translates to:
  /// **'Setup a schedule for daily use'**
  String get scheduleForDailyUse;

  /// No description provided for @nextTreatmentInDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{You have a treatment today} =1{You have a treatment tomorrow} other{Your next treatment is in {days} days}}'**
  String nextTreatmentInDays(num days);

  /// No description provided for @manageYourSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Manage your subscriptions at any time.'**
  String get manageYourSubscriptions;

  /// No description provided for @yourPackageIsArrivingSoon.
  ///
  /// In en, this message translates to:
  /// **'Your package is arriving soon.'**
  String get yourPackageIsArrivingSoon;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @stats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get stats;

  /// No description provided for @timer.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get timer;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @store.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get store;

  /// No description provided for @manualSelection.
  ///
  /// In en, this message translates to:
  /// **'Manual selection'**
  String get manualSelection;

  /// No description provided for @yourAccountWillBeDeleted.
  ///
  /// In en, this message translates to:
  /// **'Your account and all associated data will be deleted and you will no longer be able to access any of your data.'**
  String get yourAccountWillBeDeleted;

  /// No description provided for @addToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to cart'**
  String get addToCart;

  /// No description provided for @subscriptionCancelled.
  ///
  /// In en, this message translates to:
  /// **'Subscription cancelled'**
  String get subscriptionCancelled;

  /// No description provided for @resumeSubscription.
  ///
  /// In en, this message translates to:
  /// **'Resume subscription'**
  String get resumeSubscription;

  /// No description provided for @subscriptionResumed.
  ///
  /// In en, this message translates to:
  /// **'Subscription resumed'**
  String get subscriptionResumed;

  /// No description provided for @renewalDate.
  ///
  /// In en, this message translates to:
  /// **'Renewal Date'**
  String get renewalDate;

  /// No description provided for @subscriptionRenewalDateSuccessfullyChanged.
  ///
  /// In en, this message translates to:
  /// **'Changed the subscription renewal date successfully'**
  String get subscriptionRenewalDateSuccessfullyChanged;

  /// No description provided for @adjustRenewalDateInfo.
  ///
  /// In en, this message translates to:
  /// **'If you need your Lumorinse tablets sooner or later than scheduled, you can adjust the date here. The following deliveries will be scheduled based on the renewal date.'**
  String get adjustRenewalDateInfo;

  /// No description provided for @youWillReceiveLumorinseTablets.
  ///
  /// In en, this message translates to:
  /// **'You will receive Lumorinse tablets with the following plan'**
  String get youWillReceiveLumorinseTablets;

  /// No description provided for @subscriptionFrequencyChanged.
  ///
  /// In en, this message translates to:
  /// **'Subscription frequency changed'**
  String get subscriptionFrequencyChanged;

  /// No description provided for @errorChangingSubscriptionFrequency.
  ///
  /// In en, this message translates to:
  /// **'Error changing subscription frequency'**
  String get errorChangingSubscriptionFrequency;

  /// No description provided for @shipmentDetails.
  ///
  /// In en, this message translates to:
  /// **'Shipment details'**
  String get shipmentDetails;

  /// No description provided for @accountCreatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Account created successfully'**
  String get accountCreatedSuccessfully;

  /// No description provided for @linkSent.
  ///
  /// In en, this message translates to:
  /// **'The link has been sent!'**
  String get linkSent;

  /// No description provided for @couldNotSendEmail.
  ///
  /// In en, this message translates to:
  /// **'Could not send the email'**
  String get couldNotSendEmail;

  /// No description provided for @keepSubscriptionActive.
  ///
  /// In en, this message translates to:
  /// **'Keep my subscription active'**
  String get keepSubscriptionActive;

  /// No description provided for @subscriptionWillBeKeptActive.
  ///
  /// In en, this message translates to:
  /// **'Your subscription will be kept active'**
  String get subscriptionWillBeKeptActive;

  /// No description provided for @updatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Updated successfully'**
  String get updatedSuccessfully;

  /// No description provided for @errorLoadingLanguage.
  ///
  /// In en, this message translates to:
  /// **'Error loading language'**
  String get errorLoadingLanguage;

  /// No description provided for @continueShopping.
  ///
  /// In en, this message translates to:
  /// **'Continue shopping'**
  String get continueShopping;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @choosePlan.
  ///
  /// In en, this message translates to:
  /// **'Choose plan'**
  String get choosePlan;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @blog.
  ///
  /// In en, this message translates to:
  /// **'Blog'**
  String get blog;

  /// No description provided for @treatmentTimeNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'It\'s time for a Lumoral treatment'**
  String get treatmentTimeNotificationTitle;

  /// No description provided for @treatmentTimeNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Open the app to start the treatment'**
  String get treatmentTimeNotificationBody;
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
      <String>['en', 'fi', 'sv'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fi':
      return AppLocalizationsFi();
    case 'sv':
      return AppLocalizationsSv();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
