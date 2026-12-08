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
}
