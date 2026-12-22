import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Elcenter'**
  String get appName;

  /// No description provided for @onboarding1Title.
  ///
  /// In en, this message translates to:
  /// **'Discover the best teachers in your area'**
  String get onboarding1Title;

  /// No description provided for @onboarding1subtitle.
  ///
  /// In en, this message translates to:
  /// **'Search for the best subject teachers, compare ratings and prices, then choose the right one for you'**
  String get onboarding1subtitle;

  /// No description provided for @onboarding2Title.
  ///
  /// In en, this message translates to:
  /// **'Book appropriate appointments and avoid conflicts between appointments'**
  String get onboarding2Title;

  /// No description provided for @onboarding2subtitle.
  ///
  /// In en, this message translates to:
  /// **'The system automatically reviews your weekly schedule and alerts you immediately if appointments conflict'**
  String get onboarding2subtitle;

  /// No description provided for @onboarding3Title.
  ///
  /// In en, this message translates to:
  /// **'Organize your groups and students easily'**
  String get onboarding3Title;

  /// No description provided for @onboarding3subtitle.
  ///
  /// In en, this message translates to:
  /// **'Create multiple groups for each class, set capacity and timings, and track attendance from one place'**
  String get onboarding3subtitle;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @startNow.
  ///
  /// In en, this message translates to:
  /// **'Start Now'**
  String get startNow;

  /// No description provided for @welcomToElcenter.
  ///
  /// In en, this message translates to:
  /// **'Welcom to Elcenter'**
  String get welcomToElcenter;

  /// No description provided for @subWelcom.
  ///
  /// In en, this message translates to:
  /// **'Select your account type to start organizing your study groups or to book the group nearest to you, ensuring there are no scheduling conflicts.'**
  String get subWelcom;

  /// No description provided for @student.
  ///
  /// In en, this message translates to:
  /// **'Student'**
  String get student;

  /// No description provided for @studentSelectionSubTitle.
  ///
  /// In en, this message translates to:
  /// **'Find teachers, compare ratings and prices, and book your sessions.'**
  String get studentSelectionSubTitle;

  /// No description provided for @teacher.
  ///
  /// In en, this message translates to:
  /// **'Teacher'**
  String get teacher;

  /// No description provided for @teacherSelectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create your groups, organize your schedule, and track your students'**
  String get teacherSelectionSubtitle;

  /// No description provided for @contenueAs.
  ///
  /// In en, this message translates to:
  /// **'Contenue as '**
  String get contenueAs;

  /// No description provided for @allLevels.
  ///
  /// In en, this message translates to:
  /// **'All educational levels: primary ● middle ● secondary'**
  String get allLevels;

  /// No description provided for @groupsPlatform.
  ///
  /// In en, this message translates to:
  /// **'Studing groups platform'**
  String get groupsPlatform;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @signup.
  ///
  /// In en, this message translates to:
  /// **'Signup'**
  String get signup;

  /// No description provided for @createNewAccount.
  ///
  /// In en, this message translates to:
  /// **'Create new {accountType} account'**
  String createNewAccount(String accountType);

  /// No description provided for @joinElcenter.
  ///
  /// In en, this message translates to:
  /// **'Join Elcenter platform in few steps'**
  String get joinElcenter;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @fullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Youssef Ahmed Ali'**
  String get fullNameHint;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'example@gmail.com'**
  String get emailHint;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @parentPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Parent phone number'**
  String get parentPhoneNumber;

  /// No description provided for @phoneNumberHint.
  ///
  /// In en, this message translates to:
  /// **'01XXXXXXXX'**
  String get phoneNumberHint;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @cityHint.
  ///
  /// In en, this message translates to:
  /// **'Alexandria'**
  String get cityHint;

  /// No description provided for @state.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get state;

  /// No description provided for @stateHint.
  ///
  /// In en, this message translates to:
  /// **'Smoha'**
  String get stateHint;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'write a pssword that contains 8 characters at least'**
  String get passwordHint;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Retype password'**
  String get confirmPasswordHint;

  /// No description provided for @subject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get subject;

  /// No description provided for @subjectHint.
  ///
  /// In en, this message translates to:
  /// **'Physics'**
  String get subjectHint;

  /// No description provided for @educationalLevels.
  ///
  /// In en, this message translates to:
  /// **'Educational levels'**
  String get educationalLevels;

  /// No description provided for @primary.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get primary;

  /// No description provided for @middle.
  ///
  /// In en, this message translates to:
  /// **'Middle'**
  String get middle;

  /// No description provided for @secondary.
  ///
  /// In en, this message translates to:
  /// **'secondary'**
  String get secondary;

  /// No description provided for @expYears.
  ///
  /// In en, this message translates to:
  /// **'Experaince years'**
  String get expYears;

  /// No description provided for @expYearsHint.
  ///
  /// In en, this message translates to:
  /// **'10'**
  String get expYearsHint;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account'**
  String get alreadyHaveAccount;

  /// No description provided for @welcomBack.
  ///
  /// In en, this message translates to:
  /// **'Welcom back'**
  String get welcomBack;

  /// No description provided for @welcomBackTeacher.
  ///
  /// In en, this message translates to:
  /// **'Welcom back teacher'**
  String get welcomBackTeacher;

  /// No description provided for @teacherRejoin.
  ///
  /// In en, this message translates to:
  /// **'Login to access your groups, class schedule and student lists'**
  String get teacherRejoin;

  /// No description provided for @studentRjoin.
  ///
  /// In en, this message translates to:
  /// **'Login to follow your groups and time table'**
  String get studentRjoin;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password ?'**
  String get forgotPassword;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account yet'**
  String get dontHaveAccount;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Check your network and try again.'**
  String get errorNetwork;

  /// No description provided for @errorAuth.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t complete the request. Check your details and try again.'**
  String get errorAuth;

  /// No description provided for @errorEmailExists.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered'**
  String get errorEmailExists;

  /// No description provided for @errorWrongAccountType.
  ///
  /// In en, this message translates to:
  /// **'This account isn\'t registered for this role'**
  String get errorWrongAccountType;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;

  /// No description provided for @errorEmailNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Your email isn\'t verified yet. Open the link we emailed you, then sign in.'**
  String get errorEmailNotVerified;

  /// No description provided for @verifyEmailSent.
  ///
  /// In en, this message translates to:
  /// **'We sent a verification link to your email. Open it to activate your account, then sign in.'**
  String get verifyEmailSent;

  /// No description provided for @signedInSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Signed in successfully'**
  String get signedInSuccessfully;

  /// No description provided for @fieldRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get fieldRequired;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get invalidEmail;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get passwordTooShort;

  /// No description provided for @passwordsDontMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords don\'t match'**
  String get passwordsDontMatch;

  /// No description provided for @invalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number'**
  String get invalidNumber;

  /// No description provided for @verifiyEmail.
  ///
  /// In en, this message translates to:
  /// **'Verify your email address'**
  String get verifiyEmail;

  /// No description provided for @continueVerification.
  ///
  /// In en, this message translates to:
  /// **'To conteinue setting up your Elcenter account, please verify that this is your email address'**
  String get continueVerification;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify {emailAddress}'**
  String verify(String emailAddress);

  /// No description provided for @verificationWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning you may find the email in the spam messages'**
  String get verificationWarning;

  /// No description provided for @couldNotOpenMail.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open your mail app. Please open your email manually.'**
  String get couldNotOpenMail;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return AppLocalizationsAr();
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
