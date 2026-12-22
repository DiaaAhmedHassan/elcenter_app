// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'السنتر';

  @override
  String get onboarding1Title => 'أكتشف أفضل المعلمين في منطقتك';

  @override
  String get onboarding1subtitle => 'ابحث عن افضل معلمين المواد و قارن التقييم و الاسعار ثم اختر المناسب معك';

  @override
  String get onboarding2Title => 'احجز المواعيد المناسبة و ابتعد عن التعارض بين المواعيد';

  @override
  String get onboarding2subtitle => 'النظام يراجع جدولك الاسبوعي تلقائيًا و ينبهك إذا تعارضت المواعيد';

  @override
  String get onboarding3Title => 'نظم مجموعاتك و طلابك بسهولة';

  @override
  String get onboarding3subtitle => 'أنشئ مجموعات متعددةلكل صف دراسي, حدد السعة و المواعيد, و تابع الحضور من مكان واحد.';

  @override
  String get next => 'التالي';

  @override
  String get startNow => 'ابدأ الآن';

  @override
  String get welcomToElcenter => 'أهلا بك في السنتر';

  @override
  String get subWelcom => 'اختر نوع حسابك للبدء في تنظيم مجموعاتك الدراسية أو حجز أقرب مجموعة لك بدون أي تعارض في المواعيد.';

  @override
  String get student => 'طالب';

  @override
  String get studentSelectionSubTitle => 'ابحث عن المعلمين , قارن التقييمات و الاسعار و احجز مجموعتك.';

  @override
  String get teacher => 'معلم';

  @override
  String get teacherSelectionSubtitle => 'أنشئ مجموعاتك , نظم جدولك و تابع طلابك';

  @override
  String get contenueAs => 'المابعة ك';

  @override
  String get allLevels => 'جميع المراحل الدراسية: ابتدائي ● اعدادي ● ثانوي';

  @override
  String get groupsPlatform => 'منصة دروس و مجموعات';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get signup => 'إنشاء حساب';

  @override
  String createNewAccount(String accountType) {
    return 'إنشاء حساب $accountType جديد.';
  }

  @override
  String get joinElcenter => 'انضم إلى منصة السنتر في خطوات بسيطة';

  @override
  String get fullName => 'الاسم بالكامل';

  @override
  String get fullNameHint => 'يوسف أحمد علي';

  @override
  String get email => 'البريد الالكتروني';

  @override
  String get emailHint => 'example@gmail.com';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String get parentPhoneNumber => 'رقم هاتف ولي الأمر';

  @override
  String get phoneNumberHint => '01XXXXXXXX';

  @override
  String get city => 'المحافظة';

  @override
  String get cityHint => 'الأسكندرية';

  @override
  String get state => 'المنطقة';

  @override
  String get stateHint => 'سموحة';

  @override
  String get password => 'كلمة المرور';

  @override
  String get passwordHint => 'كلمة مرور مكونة من 8 أحرف على الأقل';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get confirmPasswordHint => 'أعد كتابة كلمة المرور';

  @override
  String get subject => 'المادة الدراسية';

  @override
  String get subjectHint => 'الفيزياء';

  @override
  String get educationalLevels => 'المراحل الدراسية';

  @override
  String get primary => 'ابتدائي';

  @override
  String get middle => 'اعدادي';

  @override
  String get secondary => 'ثانوي';

  @override
  String get expYears => 'عدد سنين الخبرة';

  @override
  String get expYearsHint => '10';

  @override
  String get alreadyHaveAccount => 'لدي حساب بالفعل';

  @override
  String get welcomBack => 'مرحبًا بعودتك';

  @override
  String get welcomBackTeacher => 'أهلا بك يا أستاذ';

  @override
  String get teacherRejoin => 'سجّل دخول لإدارة مجموعاتك، جدول حصصك، وقوائم طلابك';

  @override
  String get studentRjoin => 'سجل دخول لمتابعة مجموعاتك و جدولك الاسبوعي';

  @override
  String get forgotPassword => 'نسيت كلمة المرور ؟';

  @override
  String get dontHaveAccount => 'ليس لدي حساب';

  @override
  String get errorNetwork => 'لا يوجد اتصال بالإنترنت. تحقق من الشبكة وحاول مرة أخرى';

  @override
  String get errorAuth => 'تعذّر إتمام العملية. تحقق من بياناتك وحاول مرة أخرى';

  @override
  String get errorEmailExists => 'هذا البريد الإلكتروني مسجّل بالفعل';

  @override
  String get errorWrongAccountType => 'هذا الحساب غير مسجّل بهذه الصفة';

  @override
  String get errorGeneric => 'حدث خطأ ما. حاول مرة أخرى';

  @override
  String get errorEmailNotVerified => 'لم يتم تأكيد بريدك الإلكتروني بعد. افتح الرابط الذي أرسلناه لك ثم سجّل الدخول';

  @override
  String get verifyEmailSent => 'أرسلنا رابط تأكيد إلى بريدك الإلكتروني. افتحه لتفعيل حسابك ثم سجّل الدخول';

  @override
  String get signedInSuccessfully => 'تم تسجيل الدخول بنجاح';

  @override
  String get fieldRequired => 'هذا الحقل مطلوب';

  @override
  String get invalidEmail => 'أدخل بريدًا إلكترونيًا صحيحًا';

  @override
  String get passwordTooShort => 'كلمة المرور يجب ألا تقل عن 6 أحرف';

  @override
  String get passwordsDontMatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get invalidNumber => 'أدخل رقمًا صحيحًا';

  @override
  String get verifiyEmail => 'تحقق من بريدك الالكتروني';

  @override
  String get continueVerification => 'لمتابعة إعداد حسابك على السنتر, يرجى التحقق من بريدك الالكتروني';

  @override
  String verify(String emailAddress) {
    return 'تحقق من $emailAddress';
  }

  @override
  String get verificationWarning => 'تحذير قد تجد الرسالة في الرسائل غير المرغوب فيها';

  @override
  String get couldNotOpenMail => 'تعذّر فتح تطبيق البريد. يرجى فتح بريدك الإلكتروني يدويًا';
}
