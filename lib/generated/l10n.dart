// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `اختر مصدر الصورة`
  String get choose_image_source {
    return Intl.message(
      'اختر مصدر الصورة',
      name: 'choose_image_source',
      desc: '',
      args: [],
    );
  }

  /// `المعرض`
  String get gallery {
    return Intl.message('المعرض', name: 'gallery', desc: '', args: []);
  }

  /// `الكاميرا`
  String get camera {
    return Intl.message('الكاميرا', name: 'camera', desc: '', args: []);
  }

  /// `إلغاء`
  String get cancel {
    return Intl.message('إلغاء', name: 'cancel', desc: '', args: []);
  }

  String get trustedBy {
    return Intl.message(
      "موثوق به",
      name: "trustedBy", // <-- عدّل هنا
      desc: '',
      args: [],
    );
  }

  String get ownRealEstateTitle {
    return Intl.message(
      'امتلك عقارات، حصة واحدة في كل مرة.',
      name: 'ownRealEstateTitle',
      desc: '',
      args: [],
    );
  }

  /// `فقط اضغط، اختر واستثمر.`
  String get justTapSubtitle {
    return Intl.message(
      'فقط اضغط، اختر واستثمر.',
      name: 'justTapSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `بدون بنوك. أوراق بسيطة.`
  String get noBanksTitle {
    return Intl.message(
      'بدون بنوك. أوراق بسيطة.',
      name: 'noBanksTitle',
      desc: '',
      args: [],
    );
  }

  /// `استثمر في العقارات بمبلغ دخول منخفض ويمكنك الخروج في أي وقت.`
  String get investLowEntrySubtitle {
    return Intl.message(
      'استثمر في العقارات بمبلغ دخول منخفض ويمكنك الخروج في أي وقت.',
      name: 'investLowEntrySubtitle',
      desc: '',
      args: [],
    );
  }

  /// `ابدأ بـ 25 ألف جنيه فقط`
  String get startWith25kTitle {
    return Intl.message(
      'ابدأ بـ 25 ألف جنيه فقط',
      name: 'startWith25kTitle',
      desc: '',
      args: [],
    );
  }

  /// `اكسب دخلًا من الإيجار وتزداد قيمة حصتك شهريًا.`
  String get earnRentalSubtitle {
    return Intl.message(
      'اكسب دخلًا من الإيجار وتزداد قيمة حصتك شهريًا.',
      name: 'earnRentalSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `تابع عوائدك الشهرية`
  String get trackReturnsTitle {
    return Intl.message(
      'تابع عوائدك الشهرية',
      name: 'trackReturnsTitle',
      desc: '',
      args: [],
    );
  }

  /// `موثوق من خبراء العقارات والمستثمرين لبناء الثروة.`
  String get trustedByExpertsSubtitle {
    return Intl.message(
      'موثوق من خبراء العقارات والمستثمرين لبناء الثروة.',
      name: 'trustedByExpertsSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `دعنا نبني الثروة معًا`
  String get buildWealthTitle {
    return Intl.message(
      'دعنا نبني الثروة معًا',
      name: 'buildWealthTitle',
      desc: '',
      args: [],
    );
  }

  /// `إنشاء حساب`
  String get signUp {
    return Intl.message('إنشاء حساب', name: 'signUp', desc: '', args: []);
  }

  /// `تسجيل الدخول`
  String get login {
    return Intl.message('تسجيل الدخول', name: 'login', desc: '', args: []);
  }

  /// `المتابعة كضيف`
  String get continueAsGuest {
    return Intl.message(
      'المتابعة كضيف',
      name: 'continueAsGuest',
      desc: '',
      args: [],
    );
  }

  String get welcomeBack {
    return Intl.message(
      'مرحبًا بعودتك!',
      name: 'welcomeBack',
      desc: '',
      args: [],
    );
  }

  String get phoneNumber {
    return Intl.message('رقم الهاتف', name: 'phoneNumber', desc: '', args: []);
  }

  String get password {
    return Intl.message('كلمة المرور', name: 'password', desc: '', args: []);
  }

  String get forgotPassword {
    return Intl.message(
      'هل نسيت كلمة المرور؟',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  String get dontHaveAccount {
    return Intl.message(
      'ليس لديك حساب؟',
      name: 'dontHaveAccount',
      desc: '',
      args: [],
    );
  }

  String get continueWithGoogle {
    return Intl.message(
      'المتابعة باستخدام جوجل',
      name: 'continueWithGoogle',
      desc: '',
      args: [],
    );
  }

  String get continueWithFacebook {
    return Intl.message(
      'المتابعة باستخدام فيسبوك',
      name: 'continueWithFacebook',
      desc: '',
      args: [],
    );
  }

  String get or {
    return Intl.message('أو', name: 'or', desc: '', args: []);
  }

  String get createAccount {
    return Intl.message(
      'إنشاء حساب',
      name: 'createAccount',
      desc: '',
      args: [],
    );
  }

  String get startOwningRealEstate {
    return Intl.message(
      'ابدأ امتلاك العقارات اليوم.',
      name: 'startOwningRealEstate',
      desc: '',
      args: [],
    );
  }

  String get fullName {
    return Intl.message('الاسم الكامل', name: 'fullName', desc: '', args: []);
  }

  String get email {
    return Intl.message('البريد الإلكتروني', name: 'email', desc: '', args: []);
  }

  String get thisFieldIsRequired {
    return Intl.message(
      'هذا الحقل مطلوب',
      name: 'thisFieldIsRequired',
      desc: '',
      args: [],
    );
  }

  String get eightCharacters {
    return Intl.message(
      '8 أحرف أو أكثر',
      name: 'eightCharacters',
      desc: '',
      args: [],
    );
  }

  String get oneUpperLower {
    return Intl.message(
      'حرف كبير وحرف صغير',
      name: 'oneUpperLower',
      desc: '',
      args: [],
    );
  }

  String get haveaccount {
    return Intl.message(
      "هل لديك حساب بالفعل؟",
      name: "alreadyhaveaccount",
      desc: '',
      args: [],
    );
  }

  String get oneNumberOrSymbol {
    return Intl.message(
      'رقم أو رمز واحد على الأقل',
      name: 'oneNumberOrSymbol',
      desc: '',
      args: [],
    );
  }

  String get enterPhoneNumberToReset {
    return Intl.message(
      'أدخل رقم هاتفك للحصول على رمز إعادة التعيين.',
      name: 'enterPhoneNumberToReset',
      desc: '',
      args: [],
    );
  }

  String get sendCode {
    return Intl.message('إرسال الرمز', name: 'sendCode', desc: '', args: []);
  }

  String get atLeast8Characters {
    return Intl.message(
      'على الأقل 8 أحرف',
      name: 'atLeast8Characters',
      desc: '',
      args: [],
    );
  }

  String get atLeastOneUpperCase {
    return Intl.message(
      'حرف كبير واحد على الأقل',
      name: 'atLeastOneUpperCase',
      desc: '',
      args: [],
    );
  }

  String get atLeastOneLowerCase {
    return Intl.message(
      'حرف صغير واحد على الأقل',
      name: 'atLeastOneLowerCase',
      desc: '',
      args: [],
    );
  }

  String get atLeastNumberOrSymbol {
    return Intl.message(
      'رقم أو رمز واحد على الأقل',
      name: 'atLeastNumberOrSymbol',
      desc:
          'A message indicating that at least one number or symbol is required',
      args: [],
    );
  }

  String get arabic {
    return Intl.message(
      'العربية',
      name: 'arabic',
      desc: 'Language label for Arabic',
      args: [],
    );
  }

  String get english {
    return Intl.message(
      'الإنجليزية',
      name: 'english',
      desc: 'Language label for English',
      args: [],
    );
  }

  String get codeVerification {
    return Intl.message(
      'التحقق من الرمز',
      name: 'codeVerification',
      desc: '',
      args: [],
    );
  }

  String get weSentCodeTo {
    return Intl.message(
      'لقد أرسلنا رمز التحقق إلى',
      name: 'weSentCodeTo',
      desc: '',
      args: [],
    );
  }

  String get resendCode {
    return Intl.message(
      'إعادة إرسال الرمز',
      name: 'resendCode',
      desc: '',
      args: [],
    );
  }

  String get createNewPassword {
    return Intl.message(
      'إنشاء كلمة مرور جديدة',
      name: 'createNewPassword',
      desc: '',
      args: [],
    );
  }

  String get enterStrongPassword {
    return Intl.message(
      'أدخل كلمة مرور قوية.',
      name: 'enterStrongPassword',
      desc: '',
      args: [],
    );
  }

  String get newPassword {
    return Intl.message(
      'كلمة المرور الجديدة',
      name: 'newPassword',
      desc: '',
      args: [],
    );
  }

  String get confirmNewPassword {
    return Intl.message(
      'تأكيد كلمة المرور الجديدة',
      name: 'confirmNewPassword',
      desc: '',
      args: [],
    );
  }

  String get confirm {
    return Intl.message('تأكيد', name: 'confirm', desc: '', args: []);
  }

  String get didntReceiveCode {
    return Intl.message(
      'لم يصلك الرمز؟',
      name: 'didntReceiveCode',
      desc: '',
      args: [],
    );
  }

  String get verify {
    return Intl.message('تحقق', name: 'verify', desc: '', args: []);
  }

  String get youCanResendIn {
    return Intl.message(
      'يمكنك إعادة إرسال الرمز خلال',
      name: 'youCanResendIn',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
