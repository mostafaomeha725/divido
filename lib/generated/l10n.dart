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

  String get startWith25kTitle {
    return Intl.message(
      'ابدأ بـ 25 ألف جنيه فقط',
      name: 'startWith25kTitle',
      desc: '',
      args: [],
    );
  }

  String get earnRentalSubtitle {
    return Intl.message(
      'اكسب دخلًا من الإيجار وتزداد قيمة حصتك شهريًا.',
      name: 'earnRentalSubtitle',
      desc: '',
      args: [],
    );
  }

  String get ready {
    return Intl.message(
      'جاهز',
      name: 'ready',
      desc: 'زر أو حالة تشير إلى أن العنصر جاهز للاستخدام أو التفاعل',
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

  String get setupProfileTitle {
    return Intl.message(
      'إعداد ملفك الشخصي',
      name: 'setupProfileTitle',
      desc: '',
      args: [],
    );
  }

  String get regulationMessage {
    return Intl.message(
      'تتطلب اللوائح التحقق من معلوماتك',
      name: 'regulationMessage',
      desc: '',
      args: [],
    );
  }

  String get info {
    return Intl.message('معلومات', name: 'info', desc: '', args: []);
  }

  String get verification {
    return Intl.message('التحقق', name: 'verification', desc: '', args: []);
  }

  String get agreement {
    return Intl.message('الاتفاق', name: 'agreement', desc: '', args: []);
  }

  String get dob {
    return Intl.message('تاريخ الميلاد', name: 'dob', desc: '', args: []);
  }

  String get continueLater {
    return Intl.message(
      'هل ترغب في المتابعة لاحقًا؟',
      name: 'continueLater',
      desc: '',
      args: [],
    );
  }

  String get skip {
    return Intl.message('تخطي الآن', name: 'skip', desc: '', args: []);
  }

  String get secure {
    return Intl.message('آمن', name: 'secure', desc: '', args: []);
  }

  String get next {
    return Intl.message('التالي', name: 'next', desc: '', args: []);
  }

  String get jobStatusTitle {
    return Intl.message(
      'الحالة الوظيفية',
      name: 'jobStatusTitle',
      desc: '',
      args: [],
    );
  }

  String get employed {
    return Intl.message('موظف', name: 'employed', desc: '', args: []);
  }

  String get retired {
    return Intl.message('متقاعد', name: 'retired', desc: '', args: []);
  }

  String get student {
    return Intl.message('طالب', name: 'student', desc: '', args: []);
  }

  String get selfEmployed {
    return Intl.message('عامل حر', name: 'selfEmployed', desc: '', args: []);
  }

  String get securityNote {
    return Intl.message(
      'بياناتك مشفرة وآمنة',
      name: 'securityNote',
      desc: '',
      args: [],
    );
  }

  String get encryptionInfo {
    return Intl.message(
      'نستخدم تشفيرًا بمعايير صناعية لحماية معلوماتك الشخصية والمالية.',
      name: 'encryptionInfo',
      desc: '',
      args: [],
    );
  }

  String get chooseVerificationTitle {
    return Intl.message(
      'اختر طريقة التحقق',
      name: 'chooseVerificationTitle',
      desc: '',
      args: [],
    );
  }

  String get chooseVerificationDescription {
    return Intl.message(
      'اختر طريقة واحدة من أدناه للتحقق من حسابك',
      name: 'chooseVerificationDescription',
      desc: '',
      args: [],
    );
  }

  String get nationalId {
    return Intl.message(
      'بطاقة الهوية الوطنية',
      name: 'nationalId',
      desc: '',
      args: [],
    );
  }

  String get passport {
    return Intl.message('جواز سفرك', name: 'passport', desc: '', args: []);
  }

  String get identityVerification {
    return Intl.message(
      'التحقق من الهوية',
      name: 'identityVerification',
      desc: '',
      args: [],
    );
  }

  String get idInstruction {
    return Intl.message(
      'أمسك بطاقة هويتك الوطنية بوضوح بجانب وجهك.',
      name: 'idInstruction',
      desc: '',
      args: [],
    );
  }

  String get tipsTitle {
    return Intl.message(
      'اتبع النصائح التالية:',
      name: 'tipsTitle',
      desc: '',
      args: [],
    );
  }

  String get notCropped {
    return Intl.message('غير مقصوصة', name: 'notCropped', desc: '', args: []);
  }

  String get notBlurry {
    return Intl.message('غير ضبابية', name: 'notBlurry', desc: '', args: []);
  }

  String get noReflections {
    return Intl.message(
      'بدون انعكاسات',
      name: 'noReflections',
      desc: '',
      args: [],
    );
  }

  String get capture {
    return Intl.message('التقاط', name: 'capture', desc: '', args: []);
  }

  String get frontId {
    return Intl.message(
      'الوجه الأمامي لبطاقة الهوية الوطنية',
      name: 'frontId',
      desc: '',
      args: [],
    );
  }

  String get gotIt {
    return Intl.message(
      'تم',
      name: 'gotIt',
      desc: 'Text for a dismiss button or confirmation',
      args: [],
    );
  }

  String get flipYourNationalId {
    return Intl.message(
      'الآن قم بقلب بطاقة الرقم القومي الخاصة بك',
      name: 'flipYourNationalId',
      desc: 'Prompt to flip the ID card to the back side',
      args: [],
    );
  }

  String get turnIdBackInstruction {
    return Intl.message(
      'يرجى قلب بطاقتك إلى الجهة الخلفية والتأكد من وضوح جميع التفاصيل',
      name: 'turnIdBackInstruction',
      desc: 'Instruction to ensure back of ID is visible and clear',
      args: [],
    );
  }

  String get legalRequirementNotice {
    return Intl.message(
      'نحن مطالبون بموجب القانون بطلب ذلك',
      name: 'legalRequirementNotice',
      desc: 'Notice about legal requirement for ID verification',
      args: [],
    );
  }

  String get backNationalIdCard {
    return Intl.message(
      'الجهة الخلفية لبطاقة الرقم القومي',
      name: 'backNationalIdCard',
      desc: 'Label for back side of national ID card',
      args: [],
    );
  }

  String get captureBackId {
    return Intl.message(
      'قم بالتقاط صورة للجهة الخلفية من بطاقة الرقم القومي المصرية الخاصة بك',
      name: 'captureBackId',
      desc: 'Instruction to capture back of Egyptian ID',
      args: [],
    );
  }

  String get uploadYourPassport {
    return Intl.message(
      'قم بتحميل جواز السفر الخاص بك',
      name: 'uploadYourPassport',
      desc: 'Prompt to upload passport document',
      args: [],
    );
  }

  String get youreAlmostDone {
    return Intl.message(
      'لقد أوشكت على الانتهاء!',
      name: 'youreAlmostDone',
      desc: 'Message informing user they are near completion',
      args: [],
    );
  }

  String get legalCheckNotice {
    return Intl.message(
      'هناك بعض الأمور التي نحتاج إلى التحقق منها بموجب القانون:',
      name: 'legalCheckNotice',
      desc: 'Message listing legal verification steps',
      args: [],
    );
  }

  String get profileSubmitted {
    return Intl.message(
      'تم إرسال الملف الشخصي بنجاح!',
      name: 'profileSubmitted',
      desc: 'Confirmation message after profile is submitted',
      args: [],
    );
  }

  String get help {
    return Intl.message(
      'مساعدة',
      name: 'help',
      desc: 'Label or button for help section',
      args: [],
    );
  }

  String get done {
    return Intl.message(
      'تم',
      name: 'done',
      desc: 'Label or button for done action',
      args: [],
    );
  }

  String get newUser {
    return Intl.message(
      'أنا مستخدم جديد',
      name: 'newUser',
      desc: 'Label for new user option',
      args: [],
    );
  }

  String get existingUser {
    return Intl.message(
      'أنا مستمر على المنصة',
      name: 'existingUser',
      desc: 'Label for existing user option',
      args: [],
    );
  }

  String get chatWithUs {
    return Intl.message(
      'تحدث معنا',
      name: 'chatWithUs',
      desc: 'Label or button for chat support',
      args: [],
    );
  }

  String get agreeTo {
    return Intl.message(
      'أوافق على',
      name: 'agreeTo',
      desc: 'مقدمة الموافقة على الشروط والأحكام',
      args: [],
    );
  }

  String get termsAndConditions {
    return Intl.message(
      'الشروط والأحكام',
      name: 'termsAndConditions',
      desc: 'نص قابل للنقر لعرض الشروط والأحكام',
      args: [],
    );
  }

  String get termsUsageNotice {
    return Intl.message(
      'التي تحكم استخدام هذا التطبيق وخدماته.',
      name: 'termsUsageNotice',
      desc: 'تكملة نص الموافقة على الشروط',
      args: [],
    );
  }

  String get dataPolicyPrefix {
    return Intl.message(
      'أفهم كيف يتم جمع بياناتي وتخزينها واستخدامها كما هو موضح في',
      name: 'dataPolicyPrefix',
      desc: 'نص يسبق سياسة الخصوصية',
      args: [],
    );
  }

  String get privacyPolicy {
    return Intl.message(
      'سياسة الخصوصية.',
      name: 'privacyPolicy',
      desc: 'رابط لسياسة الخصوصية',
      args: [],
    );
  }

  String get agreementUpdates {
    return Intl.message(
      'أوافق على تلقي التحديثات، ورموز التحقق، والرسائل المتعلقة بالخدمة عبر البريد الإلكتروني أو الهاتف',
      name: 'agreementUpdates',
      desc: 'الموافقة على استقبال التحديثات',
      args: [],
    );
  }

  String get shareholderStatement {
    return Intl.message(
      'لست مالكًا بنسبة 5٪ أو مديرًا تنفيذيًا في شركة متداولة علنًا',
      name: 'shareholderStatement',
      desc: 'تصريح المستخدم بعدم كونه مساهمًا كبيرًا',
      args: [],
    );
  }

  String get underReview {
    return Intl.message(
      'يتم الآن مراجعة حسابك للموافقة عليه. تستغرق العملية عادةً حتى 24 ساعة. سنقوم بإعلامك بمجرد أن يصبح جاهزًا.',
      name: 'underReview',
      desc: 'Message saying account is under review',
      args: [],
    );
  }

  String get startNow {
    return Intl.message('ابدأ الآن', name: 'startNow', desc: 'زر البدء الآن');
  }

  String get agreeAndSubmit {
    return Intl.message(
      'أوافق وأرسل',
      name: 'agreeAndSubmit',
      desc: 'زر أوافق وأرسل',
    );
  }

  String get iAmInvestor {
    return Intl.message(
      'أنا مستثمر على المنصة',
      name: 'iAmInvestor',
      desc: 'خيار أنا مستثمر',
    );
  }

  String get iAmNewUser {
    return Intl.message(
      'أنا مستخدم جديد',
      name: 'iAmNewUser',
      desc: 'خيار المستخدم الجديد',
    );
  }

  String get enterYourMessage {
    return Intl.message(
      'أدخل رسالتك',
      name: 'enterYourMessage',
      desc: 'نص افتراضي لحقل إدخال الرسالة',
    );
  }

  String get startWith25k {
    return Intl.message(
      'ابدأ بـ 25 ألف جنيه',
      name: 'startWith25k',
      desc: 'عنوان مختصر لبدء الاستثمار',
    );
  }

  String get realEstateJourney {
    return Intl.message(
      'ابدأ رحلتك العقارية اليوم مع عقارات عالية العائد تبدأ من 25 ألف جنيه فقط. الأماكن محدودة!',
      name: 'realEstateJourney',
      desc: 'وصف ترويجي لرحلة الاستثمار العقاري',
    );
  }

  String get learnMore {
    return Intl.message(
      'اعرف المزيد',
      name: 'learnMore',
      desc: 'زر اعرف المزيد',
    );
  }

  String get complete {
    return Intl.message('اكتمال', name: 'complete', desc: 'نص لكلمة اكتمال');
  }

  String get almostThere {
    return Intl.message(
      'اقتربت!',
      name: 'almostThere',
      desc: 'عنوان عند اقتراب اكتمال الملف',
    );
  }

  String get completeProfile {
    return Intl.message(
      'أكمل ملفك الشخصي للوصول الكامل.',
      name: 'completeProfile',
      desc: 'وصف لحث المستخدم على إكمال الملف',
    );
  }

  String get investmentTerm {
    return Intl.message(
      'مدة الاستثمار',
      name: 'investmentTerm',
      desc: 'عنوان لعنصر مدة الاستثمار',
    );
  }

  String get totalReturn {
    return Intl.message(
      'العائد الإجمالي',
      name: 'totalReturn',
      desc: 'عنوان لعنصر العائد الإجمالي',
    );
  }

  String get netYield {
    return Intl.message(
      'العائد الصافي',
      name: 'netYield',
      desc: 'عنوان لعنصر العائد الصافي',
    );
  }

  String get annualizedReturn {
    return Intl.message(
      'العائد السنوي',
      name: 'annualizedReturn',
      desc: 'عنوان لعنصر العائد السنوي',
    );
  }

  String get investor {
    return Intl.message('مستثمر', name: 'investor', desc: 'كلمة مستثمر');
  }

  String get daysLeft {
    return Intl.message(
      'أيام متبقية',
      name: 'daysLeft',
      desc: 'نص يظهر عدد الأيام المتبقية',
    );
  }

  String get investNow {
    return Intl.message(
      'استثمر الآن',
      name: 'investNow',
      desc: 'زر استثمر الآن',
    );
  }

  String get available {
    return Intl.message('متاح', name: 'available', desc: 'حالة العقار: متاح');
  }

  String get funded {
    return Intl.message('ممول', name: 'funded', desc: 'حالة العقار: ممول');
  }

  String get exited {
    return Intl.message('منتهٍ', name: 'exited', desc: 'حالة العقار: منتهٍ');
  }

  String get continueText {
    return Intl.message('متابعة', name: 'continueText', desc: 'زر المتابعة');
  }

  String get home {
    return Intl.message(
      'الرئيسية',
      name: 'home',
      desc: 'زر الصفحة الرئيسية في أسفل التطبيق',
    );
  }

  String get wallet {
    return Intl.message(
      'المحفظة',
      name: 'wallet',
      desc: 'زر المحفظة في شريط التنقل',
    );
  }

  String get investments {
    return Intl.message(
      'الاستثمارات',
      name: 'investments',
      desc: 'زر الاستثمارات',
    );
  }

  String get rewards {
    return Intl.message('المكافآت', name: 'rewards', desc: 'زر المكافآت');
  }

  String get profile {
    return Intl.message(
      'الملف الشخصي',
      name: 'profile',
      desc: 'زر الملف الشخصي',
    );
  }

  String get properties {
    return Intl.message(
      'العقارات',
      name: 'properties',
      desc: 'عنصر يشير إلى قائمة العقارات أو المشاريع الاستثمارية',
    );
  }

  String get turnOnNotifications {
    return Intl.message(
      'تفعيل الإشعارات',
      name: 'turnOnNotifications',
      desc: 'عنوان يطلب من المستخدم تفعيل الإشعارات',
    );
  }

  String get turnOnNotificationsDescription {
    return Intl.message(
      'قم بتفعيل الإشعارات للحصول على تحديثات الاستثمار في الوقت الفعلي.',
      name: 'turnOnNotificationsDescription',
      desc: 'وصف يحفز المستخدم لتفعيل الإشعارات لتحديثات الاستثمار',
    );
  }

  String get notNow {
    return Intl.message(
      'ليس الآن',
      name: 'notNow',
      desc: 'زر يتيح للمستخدم تجاهل أو تأجيل الإجراء',
    );
  }

  String get notifications {
    return Intl.message(
      'الإشعارات',
      name: 'notifications',
      desc: 'عنوان صفحة الإشعارات',
    );
  }

  String get noNewNotifications {
    return Intl.message(
      'لا توجد إشعارات جديدة',
      name: 'noNewNotifications',
      desc: 'عند عدم وجود إشعارات جديدة',
    );
  }

  String get caughtUp {
    return Intl.message(
      'لقد اطلعت على كل شيء!',
      name: 'caughtUp',
      desc: 'إعلام المستخدم بأنه انتهى من جميع الإشعارات',
    );
  }

  String get letYouKnow {
    return Intl.message(
      'سنعلمك فور وجود أي جديد.',
      name: 'letYouKnow',
      desc: 'وصف يفيد بإعلام المستخدم في حال وجود جديد',
    );
  }

  String get personalInformation {
    return Intl.message(
      'المعلومات الشخصية',
      name: 'personalInformation',
      desc: 'عنوان قسم إدخال المعلومات الشخصية',
    );
  }

  String get seePreviousNotifications {
    return Intl.message(
      'عرض الإشعارات السابقة',
      name: 'seePreviousNotifications',
      desc: 'زر لعرض الإشعارات القديمة',
    );
  }

  String get today {
    return Intl.message(
      'اليوم',
      name: 'today',
      desc: 'عنوان تصنيف الإشعارات لليوم',
    );
  }

  String get yesterday {
    return Intl.message(
      'أمس',
      name: 'yesterday',
      desc: 'عنوان تصنيف الإشعارات ليوم الأمس',
    );
  }

  String get earliest {
    return Intl.message(
      'الأقدم',
      name: 'earliest',
      desc: 'عنوان تصنيف الإشعارات الأقدم',
    );
  }

  String get completeAccountSetup {
    return Intl.message(
      'أكمل إعداد الحساب',
      name: 'completeAccountSetup',
      desc: 'دعوة المستخدم لإكمال إعداد الحساب',
    );
  }

  String get regulationsInfo {
    return Intl.message(
      'تتطلب القوانين منا التحقق من معلوماتك قبل أن تتمكن من الاستثمار',
      name: 'regulationsInfo',
      desc: 'وصف توضيحي متعلق بالتشريعات',
    );
  }

  String get step1 {
    return Intl.message('الخطوة 1', name: 'step1', desc: 'عنوان الخطوة الأولى');
  }

  String get step2 {
    return Intl.message(
      'الخطوة 2',
      name: 'step2',
      desc: 'عنوان الخطوة الثانية',
    );
  }

  String get step3 {
    return Intl.message(
      'الخطوة 3',
      name: 'step3',
      desc: 'عنوان الخطوة الثالثة',
    );
  }

  String get step4 {
    return Intl.message(
      'الخطوة 4',
      name: 'step4',
      desc: 'عنوان الخطوة الرابعة',
    );
  }

  String get accountCreation {
    return Intl.message(
      'إنشاء الحساب',
      name: 'accountCreation',
      desc: 'عنوان لإنشاء الحساب',
    );
  }

  String get doThisLater {
    return Intl.message(
      'تنفيذ ذلك لاحقًا',
      name: 'doThisLater',
      desc: 'زر لتأجيل الإجراء',
    );
  }

  String get myWallet {
    return Intl.message('محفظتي', name: 'myWallet', desc: 'عنوان صفحة المحفظة');
  }

  String get totalBalance {
    return Intl.message(
      'إجمالي الرصيد',
      name: 'totalBalance',
      desc: 'عرض الرصيد الإجمالي في المحفظة',
    );
  }

  String get rewardsBalance {
    return Intl.message(
      'رصيد المكافآت',
      name: 'rewardsBalance',
      desc: 'رصيد المكافآت المتاح',
    );
  }

  String get deposit {
    return Intl.message('إيداع', name: 'deposit', desc: 'زر الإيداع');
  }

  String get withdraw {
    return Intl.message('سحب', name: 'withdraw', desc: 'زر السحب');
  }

  String get protectingFuture {
    return Intl.message(
      'نحمي مستقبلك المالي',
      name: 'protectingFuture',
      desc: 'عنوان حماية المستقبل المالي',
    );
  }

  String get securityInfo {
    return Intl.message(
      'نستخدم بروتوكولات أمان متقدمة للحفاظ على أموالك آمنة في جميع الأوقات.',
      name: 'securityInfo',
      desc: 'وصف حول الأمان المالي',
    );
  }

  String get completed {
    return Intl.message(
      'مكتمل',
      name: 'completed',
      desc: 'حالة العملية مكتملة',
    );
  }

  String get withdrawal {
    return Intl.message(
      'سحب',
      name: 'withdrawal',
      desc: 'عنوان السحب أو العملية',
    );
  }

  String get viewAllTransactions {
    return Intl.message(
      'عرض جميع المعاملات',
      name: 'viewAllTransactions',
      desc: 'زر لعرض كل المعاملات',
    );
  }

  String get myCards {
    return Intl.message('بطاقاتي', name: 'myCards', desc: 'عنوان قسم البطاقات');
  }

  String get addCardInfo {
    return Intl.message(
      'أضف بطاقة لتفعيل الإيداع الفوري من أي مكان في العالم.',
      name: 'addCardInfo',
      desc: 'وصف قسم إضافة بطاقة',
    );
  }

  String get addNewCard {
    return Intl.message(
      'أضف بطاقة جديدة',
      name: 'addNewCard',
      desc: 'زر لإضافة بطاقة جديدة',
    );
  }

  String get myBankAccounts {
    return Intl.message(
      'حساباتي البنكية',
      name: 'myBankAccounts',
      desc: 'عنوان قسم الحسابات البنكية',
    );
  }

  String get addBankInfo {
    return Intl.message(
      'اربط حساباً بنكياً لتمويل محفظتك أو سحب الأرباح بأمان.',
      name: 'addBankInfo',
      desc: 'وصف قسم ربط الحساب البنكي',
    );
  }

  String get addNewBankAccount {
    return Intl.message(
      'أضف حساباً بنكياً جديداً',
      name: 'addNewBankAccount',
      desc: 'زر لإضافة حساب بنكي جديد',
    );
  }

  String get yourBalance {
    return Intl.message('رصيدك', name: 'yourBalance', desc: 'عنوان عرض الرصيد');
  }

  String get withdrawalAmount {
    return Intl.message(
      'مبلغ السحب',
      name: 'withdrawalAmount',
      desc: 'حقل إدخال مبلغ السحب',
    );
  }

  String get minimumAmount {
    return Intl.message(
      'الحد الأدنى 100.00 جنيه',
      name: 'minimumAmount',
      desc: 'وصف الحد الأدنى للسحب',
    );
  }

  String get chooseCard {
    return Intl.message(
      'اختر بطاقة',
      name: 'chooseCard',
      desc: 'عنوان اختيار البطاقة',
    );
  }

  String get banqueMisr {
    return Intl.message('بنك مصر', name: 'banqueMisr', desc: 'اسم بنك مصر');
  }

  String get bankCIB {
    return Intl.message('بنك CIB', name: 'bankCIB', desc: 'اسم بنك CIB');
  }

  String get addNewBank {
    return Intl.message(
      'أضف بنك جديد',
      name: 'addNewBank',
      desc: 'زر لإضافة بنك جديد',
    );
  }

  String get latestActivity {
    return Intl.message(
      'آخر النشاطات',
      name: 'latestActivity',
      desc: 'عنوان يعرض أحدث النشاطات في الحساب',
    );
  }

  String get all {
    return Intl.message(
      'الكل',
      name: 'all',
      desc: 'زر يعرض كل العناصر أو النشاطات',
    );
  }

  String get viewAssets {
    return Intl.message(
      'اعرض أصولك بعملتك المفضلة',
      name: 'viewAssets',
      desc: '',
      args: [],
    );
  }

  String get propertyPricesEg {
    return Intl.message(
      'جميع أسعار العقارات بالجنيه المصري.',
      name: 'propertyPricesEg',
      desc: '',
      args: [],
    );
  }

  String get propertyPricesNote {
    return Intl.message(
      'المبالغ المعروضة بعملات أخرى تقديرية للمرجعية فقط.',
      name: 'propertyPricesNote',
      desc: '',
      args: [],
    );
  }

  String get transactionsEg {
    return Intl.message(
      'جميع المعاملات تتم بالجنيه المصري',
      name: 'transactionsEg',
      desc: '',
      args: [],
    );
  }

  String get transactionsNote {
    return Intl.message(
      'يتم حفظ أموالك وتسويتها بأمان بالجنيه المصري.',
      name: 'transactionsNote',
      desc: '',
      args: [],
    );
  }

  String get displayCurrencyNote {
    return Intl.message(
      'عرض العملة هو للمرجعية فقط',
      name: 'displayCurrencyNote',
      desc: '',
      args: [],
    );
  }

  String get convertedValuesNote {
    return Intl.message(
      'القيم المحوّلة بعملتك المفضلة هي تقديرات.',
      name: 'convertedValuesNote',
      desc: '',
      args: [],
    );
  }

  String get cardNumber {
    return Intl.message('رقم البطاقة', name: 'cardNumber', desc: '', args: []);
  }

  String get cardholderName {
    return Intl.message(
      'اسم حامل البطاقة',
      name: 'cardholderName',
      desc: '',
      args: [],
    );
  }

  String get placeholderName {
    return Intl.message(
      'الاسم الظاهر',
      name: 'placeholderName',
      desc: '',
      args: [],
    );
  }

  String get cvv {
    return Intl.message('الرمز CVV', name: 'cvv', desc: '', args: []);
  }

  String get expirationDate {
    return Intl.message(
      'تاريخ الانتهاء',
      name: 'expirationDate',
      desc: '',
      args: [],
    );
  }

  String get addCard {
    return Intl.message('إضافة بطاقة', name: 'addCard', desc: '', args: []);
  }

  String get country {
    return Intl.message('الدولة', name: 'country', desc: '', args: []);
  }

  String get cib {
    return Intl.message(
      'البنك التجاري الدولي',
      name: 'cib',
      desc: '',
      args: [],
    );
  }

  String get accountHolderName {
    return Intl.message(
      'اسم صاحب الحساب',
      name: 'accountHolderName',
      desc: '',
      args: [],
    );
  }

  String get enterAccountHolder {
    return Intl.message(
      'ادخل الاسم الكامل لصاحب الحساب',
      name: 'enterAccountHolder',
      desc: '',
      args: [],
    );
  }

  String get iban {
    return Intl.message(
      'رقم الحساب المصرفي الدولي (IBAN)',
      name: 'iban',
      desc: '',
      args: [],
    );
  }

  String get enterIban {
    return Intl.message(
      'ادخل رقم IBAN الخاص بك',
      name: 'enterIban',
      desc: '',
      args: [],
    );
  }

  String get saveCard {
    return Intl.message('حفظ البطاقة', name: 'saveCard', desc: '', args: []);
  }

  String get paymentMethod {
    return Intl.message(
      'طريقة الدفع',
      name: 'paymentMethod',
      desc: '',
      args: [],
    );
  }

  String get card {
    return Intl.message('بطاقة', name: 'card', desc: '', args: []);
  }

  String get bank {
    return Intl.message('حساب بنكي', name: 'bank', desc: '', args: []);
  }

  String get applePay {
    return Intl.message("ابل باي", name: 'applePay', desc: '', args: []);
  }

  String get addNewApplePay {
    return Intl.message(
      'أضف Apple Pay جديد',
      name: 'addNewApplePay',
      desc: '',
      args: [],
    );
  }

  String get fundsAdded {
    return Intl.message(
      'تمت إضافة الأموال بنجاح',
      name: 'fundsAdded',
      desc: '',
      args: [],
    );
  }

  String get fundsAddedNote {
    return Intl.message(
      'تمت إضافته إلى محفظتك.',
      name: 'fundsAddedNote',
      desc: '',
      args: [],
    );
  }

  String get makeAnotherDeposit {
    return Intl.message(
      'قم بإيداع آخر',
      name: 'makeAnotherDeposit',
      desc: '',
      args: [],
    );
  }

  String get cardNumber16Digits {
    return Intl.message(
      'يجب أن يحتوي رقم البطاقة على 16 رقمًا',
      name: 'cardNumber16Digits',
      desc: '',
      args: [],
    );
  }

  String get cvv3Digits {
    return Intl.message(
      'يجب أن يتكون رمز CVV من 3 أرقام',
      name: 'cvv3Digits',
      desc: '',
      args: [],
    );
  }

  String get invalidExpirationDate {
    return Intl.message(
      'تاريخ انتهاء غير صالح',
      name: 'invalidExpirationDate',
      desc: '',
      args: [],
    );
  }

  String get cardExpired {
    return Intl.message(
      'انتهت صلاحية البطاقة',
      name: 'cardExpired',
      desc: '',
      args: [],
    );
  }

  String get selectCountry {
    return Intl.message(
      'اختر الدولة',
      name: 'selectCountry',
      desc: '',
      args: [],
    );
  }

  String get viewWallet {
    return Intl.message('عرض المحفظة', name: 'viewWallet', desc: '', args: []);
  }

  String get purchasePrice {
    return Intl.message(
      'سعر الشراء',
      name: 'purchasePrice',
      desc: '',
      args: [],
    );
  }

  String get perSqft {
    return Intl.message('/قدم²', name: 'perSqft', desc: '', args: []);
  }

  String get peopleInvested {
    return Intl.message(
      'استثمر 53 شخصًا خلال اليوم الماضي!',
      name: 'peopleInvested',
      desc: '',
      args: [],
    );
  }

  String get howItWorks {
    return Intl.message('كيف تعمل', name: 'howItWorks', desc: '', args: []);
  }

  String get investShare {
    return Intl.message(
      'استثمر في حصة من هذا العقار',
      name: 'investShare',
      desc: '',
      args: [],
    );
  }

  String get viewDocuments {
    return Intl.message(
      'عرض مستندات الملكية',
      name: 'viewDocuments',
      desc: '',
      args: [],
    );
  }

  String get monthlyIncome {
    return Intl.message(
      'احصل على دخل إيجار شهري',
      name: 'monthlyIncome',
      desc: '',
      args: [],
    );
  }

  String get managedForYou {
    return Intl.message(
      'نحن ندير كل شيء من أجلك',
      name: 'managedForYou',
      desc: '',
      args: [],
    );
  }

  String get investmentGrowth {
    return Intl.message(
      'شاهد استثمارك ينمو',
      name: 'investmentGrowth',
      desc: '',
      args: [],
    );
  }

  String get valueAppreciation {
    return Intl.message(
      'استفد من ارتفاع قيمة العقار',
      name: 'valueAppreciation',
      desc: '',
      args: [],
    );
  }

  String get investmentStrategy {
    return Intl.message(
      'استراتيجية الاستثمار',
      name: 'investmentStrategy',
      desc: '',
      args: [],
    );
  }

  String get capitalGrowth {
    return Intl.message(
      'نمو رأس المال',
      name: 'capitalGrowth',
      desc: '',
      args: [],
    );
  }

  String get capitalGrowthDesc {
    return Intl.message(
      'إمكانات عالية للنمو بسبب اتجاهات السوق والبنية التحتية المستقبلية أو المواقع المميزة.',
      name: 'capitalGrowthDesc',
      desc: '',
      args: [],
    );
  }

  String get highOccupancy {
    return Intl.message(
      'نسبة إشغال مرتفعة',
      name: 'highOccupancy',
      desc: '',
      args: [],
    );
  }

  String get occupancyDesc {
    return Intl.message(
      'نسبة الإشغال المعتادة في هذا المبنى تتجاوز 95٪.',
      name: 'occupancyDesc',
      desc: '',
      args: [],
    );
  }

  String get highEndAmenities {
    return Intl.message(
      'وسائل راحة فاخرة',
      name: 'highEndAmenities',
      desc: '',
      args: [],
    );
  }

  String get amenitiesDesc {
    return Intl.message(
      'تجذب وسائل الراحة المميزة المستأجرين لفترات طويلة وتزيد من عوائد الإيجار.',
      name: 'amenitiesDesc',
      desc: '',
      args: [],
    );
  }

  String get learnInvestmentStrategy {
    return Intl.message(
      'تعرف على المزيد حول استراتيجية الاستثمار',
      name: 'learnInvestmentStrategy',
      desc: '',
      args: [],
    );
  }

  String get investmentCalculator {
    return Intl.message(
      'حاسبة الاستثمار',
      name: 'investmentCalculator',
      desc: '',
      args: [],
    );
  }

  String get projectedValue {
    return Intl.message(
      'القيمة المتوقعة خلال 5 سنوات',
      name: 'projectedValue',
      desc: '',
      args: [],
    );
  }

  String get annualIncome {
    return Intl.message(
      'الدخل السنوي',
      name: 'annualIncome',
      desc: '',
      args: [],
    );
  }

  String get mostPopular {
    return Intl.message(
      'الأكثر شيوعًا',
      name: 'mostPopular',
      desc: '',
      args: [],
    );
  }

  String get whyInvestInEgypt {
    return Intl.message(
      'لماذا تستثمر في مصر؟',
      name: 'whyInvestInEgypt',
      desc: '',
      args: [],
    );
  }

  String get egyptOutperforming {
    return Intl.message(
      'قطاع العقارات في مصر يتفوق على الاتجاهات العالمية',
      name: 'egyptOutperforming',
      desc: '',
      args: [],
    );
  }

  String get globalAverage {
    return Intl.message(
      'المتوسط العالمي',
      name: 'globalAverage',
      desc: '',
      args: [],
    );
  }

  String get egyptAverage {
    return Intl.message('متوسط مصر', name: 'egyptAverage', desc: '', args: []);
  }

  String get viewGlobalBreakdown {
    return Intl.message(
      'عرض التفاصيل العالمية',
      name: 'viewGlobalBreakdown',
      desc: '',
      args: [],
    );
  }

  String get leasingStrategy {
    return Intl.message(
      'استراتيجية التأجير',
      name: 'leasingStrategy',
      desc: '',
      args: [],
    );
  }

  String get leasingStrategyDesc {
    return Intl.message(
      'تركز هذه الاستراتيجية على تحقيق دخل إيجاري ثابت من خلال عقود إيجار طويلة الأجل مع المستأجرين.',
      name: 'leasingStrategyDesc',
      desc: '',
      args: [],
    );
  }

  String get propertyManager {
    return Intl.message(
      'سيتم تعيين مدير للعقار',
      name: 'propertyManager',
      desc: '',
      args: [],
    );
  }

  String get propertyStatus {
    return Intl.message(
      'حالة العقار',
      name: 'propertyStatus',
      desc: '',
      args: [],
    );
  }

  String get readyForRent {
    return Intl.message(
      'جاهز للإيجار',
      name: 'readyForRent',
      desc: '',
      args: [],
    );
  }

  String get currentlyVacant {
    return Intl.message(
      'هذا العقار شاغر حاليًا.',
      name: 'currentlyVacant',
      desc: '',
      args: [],
    );
  }

  String get expectedGrossRent {
    return Intl.message(
      'الإيجار السنوي الإجمالي المتوقع',
      name: 'expectedGrossRent',
      desc: '',
      args: [],
    );
  }

  String get rentPaid {
    return Intl.message(
      'دفعت DIVIDO أكثر من 33 مليونًا في الإيجارات',
      name: 'rentPaid',
      desc: '',
      args: [],
    );
  }

  String get rentGuarantee {
    return Intl.message(
      'ضمان إيجار من DIVIDO',
      name: 'rentGuarantee',
      desc: '',
      args: [],
    );
  }

  String get firstRentPayout {
    return Intl.message(
      'أول دفعة إيجار: مضمونة بحلول 31 يوليو 2025',
      name: 'firstRentPayout',
      desc: '',
      args: [],
    );
  }

  String get firstRentEstimate {
    return Intl.message(
      'نتوقع أول دفعة إيجار بحلول 30 يونيو 2025، مع ضمان السداد في موعد أقصاه 31 يوليو 2025.',
      name: 'firstRentEstimate',
      desc: '',
      args: [],
    );
  }

  String get financialBreakdown {
    return Intl.message(
      'التفاصيل المالية',
      name: 'financialBreakdown',
      desc: '',
      args: [],
    );
  }

  String get acquisitionPrice {
    return Intl.message(
      'سعر الشراء',
      name: 'acquisitionPrice',
      desc: '',
      args: [],
    );
  }

  String get showBreakdown {
    return Intl.message(
      'عرض التفاصيل',
      name: 'showBreakdown',
      desc: '',
      args: [],
    );
  }

  String get annualRentalIncome {
    return Intl.message(
      'الدخل السنوي من الإيجار',
      name: 'annualRentalIncome',
      desc: '',
      args: [],
    );
  }

  String get fundingTimeline {
    return Intl.message(
      'الجدول الزمني للتمويل',
      name: 'fundingTimeline',
      desc: '',
      args: [],
    );
  }

  String get fundingDeadline {
    return Intl.message(
      'الموعد النهائي للتمويل',
      name: 'fundingDeadline',
      desc: '',
      args: [],
    );
  }

  String get conservativeEstimate {
    return Intl.message(
      'هذا تقدير تحفظي لتاريخ إغلاق تمويل العقار.',
      name: 'conservativeEstimate',
      desc: '',
      args: [],
    );
  }

  String get shareCertificates {
    return Intl.message(
      'شهادات الملكية المصدرة',
      name: 'shareCertificates',
      desc: '',
      args: [],
    );
  }

  String get certificatesIssuedTime {
    return Intl.message(
      'سيتم إصدار شهادات حصتك في العقار بعد أسبوعين من تمويل العقار.',
      name: 'certificatesIssuedTime',
      desc: '',
      args: [],
    );
  }

  String get exitOptions {
    return Intl.message(
      'خيارات الخروج',
      name: 'exitOptions',
      desc: '',
      args: [],
    );
  }

  String get exitWindow {
    return Intl.message('نافذة الخروج', name: 'exitWindow', desc: '', args: []);
  }

  String get exitWindowDesc {
    return Intl.message(
      'قم ببيع حصصك بعد عام واحد من خلال برنامج الخروج نصف السنوي.',
      name: 'exitWindowDesc',
      desc: '',
      args: [],
    );
  }

  String get fullPropertySale {
    return Intl.message(
      'بيع العقار بالكامل',
      name: 'fullPropertySale',
      desc: '',
      args: [],
    );
  }

  String get fullSaleDesc {
    return Intl.message(
      'ستتلقى دفعتك بعد بيع العقار.',
      name: 'fullSaleDesc',
      desc: '',
      args: [],
    );
  }

  String get developer {
    return Intl.message(
      'المطور العقاري',
      name: 'developer',
      desc: '',
      args: [],
    );
  }

  String get developerDesc {
    return Intl.message(
      'يركز على إنشاء مشاريع سكنية حديثة وعالية الجودة في مناطق دبي الناشئة، مع التركيز على التميز في التصميم.',
      name: 'developerDesc',
      desc: '',
      args: [],
    );
  }

  String get documents {
    return Intl.message('الوثائق (4)', name: 'documents', desc: '', args: []);
  }

  String get haveQuestions {
    return Intl.message(
      'هل لديك أي أسئلة؟',
      name: 'haveQuestions',
      desc: '',
      args: [],
    );
  }

  String get speakExpert {
    return Intl.message(
      'تحدث إلى خبير عقاري',
      name: 'speakExpert',
      desc: '',
      args: [],
    );
  }

  String get contactUs {
    return Intl.message('اتصل بنا', name: 'contactUs', desc: '', args: []);
  }

  String get similarProperties {
    return Intl.message(
      'عقارات مشابهة',
      name: 'similarProperties',
      desc: '',
      args: [],
    );
  }

  String get startInvesting {
    return Intl.message(
      'ابدأ الاستثمار',
      name: 'startInvesting',
      desc: '',
      args: [],
    );
  }

  String get virtualTour {
    return Intl.message(
      'جولة افتراضية',
      name: 'virtualTour',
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
