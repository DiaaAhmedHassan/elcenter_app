// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Elcenter';

  @override
  String get onboarding1Title => 'Discover the best teachers in your area';

  @override
  String get onboarding1subtitle => 'Search for the best subject teachers, compare ratings and prices, then choose the right one for you';

  @override
  String get onboarding2Title => 'Book appropriate appointments and avoid conflicts between appointments';

  @override
  String get onboarding2subtitle => 'The system automatically reviews your weekly schedule and alerts you immediately if appointments conflict';

  @override
  String get onboarding3Title => 'Organize your groups and students easily';

  @override
  String get onboarding3subtitle => 'Create multiple groups for each class, set capacity and timings, and track attendance from one place';

  @override
  String get next => 'Next';

  @override
  String get startNow => 'Start Now';

  @override
  String get welcomToElcenter => 'Welcom to Elcenter';

  @override
  String get subWelcom => 'Select your account type to start organizing your study groups or to book the group nearest to you, ensuring there are no scheduling conflicts.';

  @override
  String get student => 'Student';

  @override
  String get studentSelectionSubTitle => 'Find teachers, compare ratings and prices, and book your sessions.';

  @override
  String get teacher => 'Teacher';

  @override
  String get teacherSelectionSubtitle => 'Create your groups, organize your schedule, and track your students';

  @override
  String get contenueAs => 'Contenue as ';

  @override
  String get allLevels => 'All educational levels: primary ● middle ● secondary';

  @override
  String get groupsPlatform => 'Studing groups platform';

  @override
  String get login => 'Login';

  @override
  String get signup => 'Signup';

  @override
  String createNewAccount(String accountType) {
    return 'Create new $accountType account';
  }

  @override
  String get joinElcenter => 'Join Elcenter platform in few steps';

  @override
  String get fullName => 'Full name';

  @override
  String get fullNameHint => 'Youssef Ahmed Ali';

  @override
  String get email => 'Email';

  @override
  String get emailHint => 'example@gmail.com';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get parentPhoneNumber => 'Parent phone number';

  @override
  String get phoneNumberHint => '01XXXXXXXX';

  @override
  String get city => 'City';

  @override
  String get cityHint => 'Alexandria';

  @override
  String get state => 'State';

  @override
  String get stateHint => 'Smoha';

  @override
  String get password => 'Password';

  @override
  String get passwordHint => 'write a pssword that contains 8 characters at least';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get confirmPasswordHint => 'Retype password';

  @override
  String get subject => 'Subject';

  @override
  String get subjectHint => 'Physics';

  @override
  String get educationalLevels => 'Educational levels';

  @override
  String get primary => 'Primary';

  @override
  String get middle => 'Middle';

  @override
  String get secondary => 'secondary';

  @override
  String get expYears => 'Experaince years';

  @override
  String get expYearsHint => '10';

  @override
  String get alreadyHaveAccount => 'Already have an account';

  @override
  String get welcomBack => 'Welcom back';

  @override
  String get welcomBackTeacher => 'Welcom back teacher';

  @override
  String get teacherRejoin => 'Login to access your groups, class schedule and student lists';

  @override
  String get studentRjoin => 'Login to follow your groups and time table';

  @override
  String get forgotPassword => 'Forgot password ?';

  @override
  String get dontHaveAccount => 'Don\'t have an account yet';

  @override
  String get errorNetwork => 'No internet connection. Check your network and try again.';

  @override
  String get errorAuth => 'Couldn\'t complete the request. Check your details and try again.';

  @override
  String get errorEmailExists => 'This email is already registered';

  @override
  String get errorWrongAccountType => 'This account isn\'t registered for this role';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get errorEmailNotVerified => 'Your email isn\'t verified yet. Open the link we emailed you, then sign in.';

  @override
  String get verifyEmailSent => 'We sent a verification link to your email. Open it to activate your account, then sign in.';

  @override
  String get signedInSuccessfully => 'Signed in successfully';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get invalidEmail => 'Enter a valid email';

  @override
  String get passwordTooShort => 'Password must be at least 6 characters';

  @override
  String get passwordsDontMatch => 'Passwords don\'t match';

  @override
  String get invalidNumber => 'Enter a valid number';

  @override
  String get verifiyEmail => 'Verify your email address';

  @override
  String get continueVerification => 'To conteinue setting up your Elcenter account, please verify that this is your email address';

  @override
  String verify(String emailAddress) {
    return 'Verify $emailAddress';
  }

  @override
  String get verificationWarning => 'Warning you may find the email in the spam messages';

  @override
  String get couldNotOpenMail => 'Couldn\'t open your mail app. Please open your email manually.';
}
