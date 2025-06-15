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
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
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
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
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
    return Intl.message(
      'المعرض',
      name: 'gallery',
      desc: '',
      args: [],
    );
  }

  /// `الكاميرا`
  String get camera {
    return Intl.message(
      'الكاميرا',
      name: 'camera',
      desc: '',
      args: [],
    );
  }

  /// `إلغاء`
  String get cancel {
    return Intl.message(
      'إلغاء',
      name: 'cancel',
      desc: '',
      args: [],
    );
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
    return Intl.message(
      'إنشاء حساب',
      name: 'signUp',
      desc: '',
      args: [],
    );
  }

  /// `تسجيل الدخول`
  String get login {
    return Intl.message(
      'تسجيل الدخول',
      name: 'login',
      desc: '',
      args: [],
    );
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
